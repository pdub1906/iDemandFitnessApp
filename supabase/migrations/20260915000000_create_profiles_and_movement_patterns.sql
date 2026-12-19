-- lib/services/supabase_profile_sync.dart and movement_pattern_sync.dart
-- have targeted `profiles` and `movement_patterns` since early August, but
-- neither table actually exists in this project — both features have been
-- silently falling back to local-only behavior. Creating both now (their
-- shape matches exactly what the existing Dart code already reads/writes),
-- plus the new injury_areas/injury_notes columns for the profiles table.

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  name text,
  age integer,
  height_inches numeric,
  weight_lbs numeric,
  goal text,
  training_for text,
  experience_level text,
  equipment text,
  custom_goal_name text,
  custom_equipment_name text,
  target_date timestamptz,
  reason_for_training text,
  target_weight_lbs numeric,
  preferred_min_minutes integer,
  preferred_max_minutes integer,
  preferred_days_per_week integer,
  injury_areas text[] not null default '{}',
  injury_notes text,
  updated_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

create policy "profiles_select_own" on public.profiles
  for select using (auth.uid() = id);
create policy "profiles_insert_own" on public.profiles
  for insert with check (auth.uid() = id);
create policy "profiles_update_own" on public.profiles
  for update using (auth.uid() = id) with check (auth.uid() = id);
create policy "profiles_delete_own" on public.profiles
  for delete using (auth.uid() = id);

-- movement_pattern_sync.dart: shared, non-user-owned override data —
-- public read for any signed-in-or-not client (it already falls back to
-- the local hardcoded definitions on any failure, including no rows).
create table if not exists public.movement_patterns (
  pattern text primary key,
  start_torso_lean numeric not null,
  start_arm_angle numeric not null,
  start_elbow_bend numeric not null,
  start_hip_angle numeric not null,
  start_knee_bend numeric not null,
  end_torso_lean numeric not null,
  end_arm_angle numeric not null,
  end_elbow_bend numeric not null,
  end_hip_angle numeric not null,
  end_knee_bend numeric not null,
  cue text
);

alter table public.movement_patterns enable row level security;

create policy "movement_patterns_select_all" on public.movement_patterns
  for select using (true);
