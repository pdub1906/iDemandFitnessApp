-- Phase 1: Supabase database structure for Connected Fitness Apps + AI Coach.
--
-- Scope note: this migration ONLY creates new tables. It does not touch the
-- existing `profiles` or `movement_patterns` tables (already live and in
-- use by the Flutter app), and it does not touch local-only data (workout
-- session history stays in on-device SQLite — see lib/services/database_service.dart).
-- Native workout history is intentionally NOT duplicated here; the
-- `activities` table below is for EXTERNAL provider data (Strava, Garmin,
-- etc.), a distinct concept from locally-logged strength sessions.
--
-- RLS policies are Phase 2, deliberately not included here.

-- ==================================================
-- Shared helper: keep `updated_at` current on UPDATE
-- ==================================================
create or replace function set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- ==================================================
-- 6. CONNECTED APPS
-- ==================================================
create table connected_apps (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  provider text not null check (provider in (
    'apple_health', 'apple_watch', 'strava', 'garmin', 'whoop', 'oura',
    'fitbit', 'health_connect'
  )),
  external_user_id text,
  connected boolean not null default false,
  connected_at timestamptz,
  last_sync_at timestamptz,
  sync_status text not null default 'idle' check (sync_status in (
    'idle', 'syncing', 'success', 'error', 'needs_reauth'
  )),
  permissions jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, provider)
);

create trigger connected_apps_set_updated_at
  before update on connected_apps
  for each row execute function set_updated_at();

create index connected_apps_user_id_idx on connected_apps(user_id);

-- ==================================================
-- 7. PROVIDER TOKENS — service-role only, never exposed to the client.
--    No client SELECT/INSERT/UPDATE policy will be added in Phase 2; only
--    Edge Functions running with the service-role key may touch this table.
-- ==================================================
create table provider_tokens (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  provider text not null check (provider in (
    'apple_health', 'apple_watch', 'strava', 'garmin', 'whoop', 'oura',
    'fitbit', 'health_connect'
  )),
  access_token_encrypted text,
  refresh_token_encrypted text,
  expires_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, provider)
);

create trigger provider_tokens_set_updated_at
  before update on provider_tokens
  for each row execute function set_updated_at();

-- ==================================================
-- 8. ACTIVITIES — external provider workouts/runs/rides, deduplicated
--    across sources. NOT the same as local strength-session history.
-- ==================================================
create table activities (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  activity_type text not null check (activity_type in (
    'strength', 'run', 'walk', 'cycle', 'row', 'ski', 'swim', 'hyrox',
    'mobility', 'yoga', 'functional_fitness', 'other'
  )),
  activity_name text,
  start_time timestamptz not null,
  end_time timestamptz,
  duration_seconds integer,
  distance_meters numeric,
  calories numeric,
  average_heart_rate integer,
  max_heart_rate integer,
  average_pace numeric,
  elevation_gain_meters numeric,
  perceived_effort integer,
  training_load numeric,
  primary_source text check (primary_source in (
    'apple_health', 'apple_watch', 'strava', 'garmin', 'whoop', 'oura',
    'fitbit', 'health_connect'
  )),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger activities_set_updated_at
  before update on activities
  for each row execute function set_updated_at();

create index activities_user_id_start_time_idx on activities(user_id, start_time desc);

-- ==================================================
-- 9. ACTIVITY SOURCES — one activity can be reported by several providers.
-- ==================================================
create table activity_sources (
  id uuid primary key default gen_random_uuid(),
  activity_id uuid not null references activities(id) on delete cascade,
  provider text not null check (provider in (
    'apple_health', 'apple_watch', 'strava', 'garmin', 'whoop', 'oura',
    'fitbit', 'health_connect'
  )),
  external_activity_id text,
  raw_reference jsonb,
  created_at timestamptz not null default now(),
  unique (provider, external_activity_id)
);

create index activity_sources_activity_id_idx on activity_sources(activity_id);

-- ==================================================
-- 11. DAILY METRICS
-- ==================================================
create table daily_metrics (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  date date not null,
  steps integer,
  sleep_minutes integer,
  deep_sleep_minutes integer,
  rem_sleep_minutes integer,
  sleep_score integer,
  resting_heart_rate integer,
  average_heart_rate integer,
  hrv numeric,
  vo2_max numeric,
  active_calories numeric,
  distance_meters numeric,
  workout_minutes integer,
  weight_kg numeric,
  body_fat_percentage numeric,
  -- Which provider each metric came from, so a later sync doesn't blindly
  -- overwrite a better-quality reading (spec section 11).
  metric_sources jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, date)
);

create trigger daily_metrics_set_updated_at
  before update on daily_metrics
  for each row execute function set_updated_at();

create index daily_metrics_user_id_date_idx on daily_metrics(user_id, date desc);

-- ==================================================
-- 12. RECOVERY METRICS
-- ==================================================
create table recovery_metrics (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  date date not null,
  recovery_score integer,
  readiness_score integer,
  strain_score numeric,
  stress_score numeric,
  training_load numeric,
  recovery_status text check (recovery_status in ('READY', 'MODERATE', 'RECOVERY')),
  -- Inputs the score was derived from (sleep, HRV, RHR, recent training,
  -- soreness, user feedback) — kept for explainability, not just the output.
  source_data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, date)
);

create trigger recovery_metrics_set_updated_at
  before update on recovery_metrics
  for each row execute function set_updated_at();

create index recovery_metrics_user_id_date_idx on recovery_metrics(user_id, date desc);

-- ==================================================
-- 21/24. WORKOUTS — AI-generated (or AI-modified) workout objects, distinct
--    from locally-logged session history. Mirrors the structured JSON
--    schema in spec section 24.
-- ==================================================
create table workouts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  training_plan_id uuid, -- FK added below, after training_plans exists
  workout_name text not null,
  workout_type text,
  estimated_duration_minutes integer,
  rationale text,
  readiness text check (readiness in ('READY', 'MODERATE', 'RECOVERY')),
  warmup jsonb not null default '[]'::jsonb,
  conditioning jsonb not null default '[]'::jsonb,
  cooldown jsonb not null default '[]'::jsonb,
  coaching_notes jsonb not null default '[]'::jsonb,
  status text not null default 'draft' check (status in (
    'draft', 'approved', 'scheduled', 'completed', 'dismissed'
  )),
  scheduled_date date,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger workouts_set_updated_at
  before update on workouts
  for each row execute function set_updated_at();

create index workouts_user_id_idx on workouts(user_id);

create table workout_exercises (
  id uuid primary key default gen_random_uuid(),
  workout_id uuid not null references workouts(id) on delete cascade,
  exercise_id text not null, -- references exercise_library.id (see below)
  position integer not null default 0,
  sets integer,
  reps text,
  rest_seconds integer,
  intensity text,
  weight_recommendation text,
  notes text,
  alternative_exercise_ids text[] not null default '{}',
  created_at timestamptz not null default now()
);

create index workout_exercises_workout_id_idx on workout_exercises(workout_id);

-- ==================================================
-- 33. TRAINING PLANS
-- ==================================================
create table training_plans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  plan_name text not null,
  plan_type text,
  goal text,
  duration_weeks integer,
  status text not null default 'draft' check (status in (
    'draft', 'approved', 'active', 'completed', 'abandoned'
  )),
  rationale text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger training_plans_set_updated_at
  before update on training_plans
  for each row execute function set_updated_at();

create index training_plans_user_id_idx on training_plans(user_id);

alter table workouts
  add constraint workouts_training_plan_id_fkey
  foreign key (training_plan_id) references training_plans(id) on delete set null;

create table training_plan_workouts (
  id uuid primary key default gen_random_uuid(),
  training_plan_id uuid not null references training_plans(id) on delete cascade,
  workout_id uuid references workouts(id) on delete set null,
  week_number integer not null,
  day_number integer not null,
  planned_date date,
  created_at timestamptz not null default now()
);

create index training_plan_workouts_plan_id_idx on training_plan_workouts(training_plan_id);

-- ==================================================
-- 25. EXERCISE LIBRARY — server-side mirror of lib/data/exercise_library.dart
--    so Edge Functions can validate AI-generated exercise IDs without
--    bundling/parsing Dart source. The Dart file remains the source of
--    truth the app ships with; this table is kept in sync from it (see
--    Phase 3 — a sync script/Edge Function, not yet built).
-- ==================================================
create table exercise_library (
  id text primary key, -- matches Exercise.id from the Dart model
  name text not null,
  primary_muscles text[] not null default '{}',
  secondary_muscles text[] not null default '{}',
  stabilizer_muscles text[] not null default '{}',
  equipment text not null,
  difficulty text,
  goals text[] not null default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger exercise_library_set_updated_at
  before update on exercise_library
  for each row execute function set_updated_at();

alter table workout_exercises
  add constraint workout_exercises_exercise_id_fkey
  foreign key (exercise_id) references exercise_library(id);

-- ==================================================
-- 23. AI CONTEXT — one summarized row per user, rebuilt (not appended) each
--    time context changes. Never the full health history (spec section 23).
-- ==================================================
create table ai_context (
  user_id uuid primary key references auth.users(id) on delete cascade,
  goal_summary text,
  experience_level text,
  recent_training_summary jsonb not null default '{}'::jsonb,
  recovery_summary jsonb not null default '{}'::jsonb,
  equipment_summary text[] not null default '{}',
  injury_restrictions text[] not null default '{}',
  workout_preferences jsonb not null default '{}'::jsonb,
  current_plan_summary jsonb not null default '{}'::jsonb,
  last_updated_at timestamptz not null default now()
);

-- ==================================================
-- 21/28. AI CONVERSATIONS + MESSAGES — AI Coach chat history.
-- ==================================================
create table ai_conversations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger ai_conversations_set_updated_at
  before update on ai_conversations
  for each row execute function set_updated_at();

create index ai_conversations_user_id_idx on ai_conversations(user_id);

create table ai_messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references ai_conversations(id) on delete cascade,
  role text not null check (role in ('user', 'assistant', 'system')),
  content text not null,
  -- structured payload when this message carries a generated workout/plan,
  -- rather than plain chat text.
  structured_result jsonb,
  created_at timestamptz not null default now()
);

create index ai_messages_conversation_id_idx on ai_messages(conversation_id);

-- ==================================================
-- 31. AI REVIEWS — Claude-as-reviewer audit trail.
-- ==================================================
create table ai_reviews (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  request_type text not null check (request_type in (
    'workout', 'workout_modification', 'training_plan', 'recovery_recommendation'
  )),
  original_model text not null,
  review_model text not null,
  original_result_id uuid,
  review_status text not null check (review_status in ('APPROVED', 'MODIFY', 'REJECT')),
  issues jsonb not null default '[]'::jsonb,
  recommended_changes jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);

create index ai_reviews_user_id_idx on ai_reviews(user_id);

-- ==================================================
-- 37. SUBSCRIPTIONS — server-side entitlement source. Enforcement happens
--    in Edge Functions, never trusted from client-only UI state.
-- ==================================================
create table subscriptions (
  user_id uuid primary key references auth.users(id) on delete cascade,
  tier text not null default 'FREE' check (tier in (
    'FREE', 'IDEMAND_PLUS', 'IDEMAND_PLUS_AI'
  )),
  status text not null default 'active' check (status in (
    'active', 'canceled', 'past_due', 'trialing'
  )),
  current_period_end timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create trigger subscriptions_set_updated_at
  before update on subscriptions
  for each row execute function set_updated_at();

-- ==================================================
-- 38. FEATURE FLAGS — global (not per-user) toggles for staged rollout.
-- ==================================================
create table feature_flags (
  key text primary key check (key in (
    'apple_health_enabled', 'strava_enabled', 'health_connect_enabled',
    'garmin_enabled', 'whoop_enabled', 'oura_enabled', 'fitbit_enabled',
    'ai_coach_enabled', 'claude_review_enabled', 'apple_watch_workouts_enabled'
  )),
  enabled boolean not null default false,
  updated_at timestamptz not null default now()
);

create trigger feature_flags_set_updated_at
  before update on feature_flags
  for each row execute function set_updated_at();

insert into feature_flags (key, enabled) values
  ('apple_health_enabled', false),
  ('strava_enabled', false),
  ('health_connect_enabled', false),
  ('garmin_enabled', false),
  ('whoop_enabled', false),
  ('oura_enabled', false),
  ('fitbit_enabled', false),
  ('ai_coach_enabled', false),
  ('claude_review_enabled', false),
  ('apple_watch_workouts_enabled', false);

-- ==================================================
-- 41. SYNC LOGS
-- ==================================================
create table sync_logs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  provider text not null check (provider in (
    'apple_health', 'apple_watch', 'strava', 'garmin', 'whoop', 'oura',
    'fitbit', 'health_connect'
  )),
  event text not null check (event in (
    'connected', 'sync_started', 'sync_succeeded', 'sync_failed',
    'token_refreshed', 'activity_processed', 'duplicate_detected',
    'disconnected'
  )),
  detail jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now()
);

create index sync_logs_user_id_created_at_idx on sync_logs(user_id, created_at desc);
