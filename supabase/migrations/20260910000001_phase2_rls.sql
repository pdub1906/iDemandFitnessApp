-- Phase 2: Row Level Security for the Phase 1 tables.
--
-- General rule (spec section 18): users may only access rows where
-- user_id = auth.uid(). Tables without a direct user_id column are scoped
-- via a join back to their owning row. provider_tokens gets RLS enabled
-- with NO policies at all, so every role except service_role (which
-- bypasses RLS entirely) is denied by default — Edge Functions using the
-- service-role key are the only way to read/write it.
--
-- System-generated tables (ai_context, ai_reviews, subscriptions,
-- sync_logs) are read-only for the owning user: they're written by Edge
-- Functions running as service_role, which bypasses RLS, so no
-- insert/update/delete policy is needed for the client to ever write them.

-- ==================================================
-- connected_apps — full CRUD for the owning user
-- ==================================================
alter table connected_apps enable row level security;

create policy "connected_apps_select_own" on connected_apps
  for select using (auth.uid() = user_id);
create policy "connected_apps_insert_own" on connected_apps
  for insert with check (auth.uid() = user_id);
create policy "connected_apps_update_own" on connected_apps
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "connected_apps_delete_own" on connected_apps
  for delete using (auth.uid() = user_id);

-- ==================================================
-- provider_tokens — RLS enabled, deliberately NO policies (service-role only)
-- ==================================================
alter table provider_tokens enable row level security;

-- ==================================================
-- activities — full CRUD for the owning user
-- ==================================================
alter table activities enable row level security;

create policy "activities_select_own" on activities
  for select using (auth.uid() = user_id);
create policy "activities_insert_own" on activities
  for insert with check (auth.uid() = user_id);
create policy "activities_update_own" on activities
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "activities_delete_own" on activities
  for delete using (auth.uid() = user_id);

-- ==================================================
-- activity_sources — scoped via activities.user_id
-- ==================================================
alter table activity_sources enable row level security;

create policy "activity_sources_select_own" on activity_sources
  for select using (
    exists (select 1 from activities a where a.id = activity_id and a.user_id = auth.uid())
  );
create policy "activity_sources_insert_own" on activity_sources
  for insert with check (
    exists (select 1 from activities a where a.id = activity_id and a.user_id = auth.uid())
  );
create policy "activity_sources_delete_own" on activity_sources
  for delete using (
    exists (select 1 from activities a where a.id = activity_id and a.user_id = auth.uid())
  );

-- ==================================================
-- daily_metrics — full CRUD for the owning user
-- ==================================================
alter table daily_metrics enable row level security;

create policy "daily_metrics_select_own" on daily_metrics
  for select using (auth.uid() = user_id);
create policy "daily_metrics_insert_own" on daily_metrics
  for insert with check (auth.uid() = user_id);
create policy "daily_metrics_update_own" on daily_metrics
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "daily_metrics_delete_own" on daily_metrics
  for delete using (auth.uid() = user_id);

-- ==================================================
-- recovery_metrics — full CRUD for the owning user
-- ==================================================
alter table recovery_metrics enable row level security;

create policy "recovery_metrics_select_own" on recovery_metrics
  for select using (auth.uid() = user_id);
create policy "recovery_metrics_insert_own" on recovery_metrics
  for insert with check (auth.uid() = user_id);
create policy "recovery_metrics_update_own" on recovery_metrics
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "recovery_metrics_delete_own" on recovery_metrics
  for delete using (auth.uid() = user_id);

-- ==================================================
-- workouts — full CRUD for the owning user (approve/dismiss/schedule)
-- ==================================================
alter table workouts enable row level security;

create policy "workouts_select_own" on workouts
  for select using (auth.uid() = user_id);
create policy "workouts_insert_own" on workouts
  for insert with check (auth.uid() = user_id);
create policy "workouts_update_own" on workouts
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "workouts_delete_own" on workouts
  for delete using (auth.uid() = user_id);

-- ==================================================
-- workout_exercises — scoped via workouts.user_id
-- ==================================================
alter table workout_exercises enable row level security;

create policy "workout_exercises_select_own" on workout_exercises
  for select using (
    exists (select 1 from workouts w where w.id = workout_id and w.user_id = auth.uid())
  );
create policy "workout_exercises_insert_own" on workout_exercises
  for insert with check (
    exists (select 1 from workouts w where w.id = workout_id and w.user_id = auth.uid())
  );
create policy "workout_exercises_update_own" on workout_exercises
  for update using (
    exists (select 1 from workouts w where w.id = workout_id and w.user_id = auth.uid())
  ) with check (
    exists (select 1 from workouts w where w.id = workout_id and w.user_id = auth.uid())
  );
create policy "workout_exercises_delete_own" on workout_exercises
  for delete using (
    exists (select 1 from workouts w where w.id = workout_id and w.user_id = auth.uid())
  );

-- ==================================================
-- training_plans — full CRUD for the owning user
-- ==================================================
alter table training_plans enable row level security;

create policy "training_plans_select_own" on training_plans
  for select using (auth.uid() = user_id);
create policy "training_plans_insert_own" on training_plans
  for insert with check (auth.uid() = user_id);
create policy "training_plans_update_own" on training_plans
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "training_plans_delete_own" on training_plans
  for delete using (auth.uid() = user_id);

-- ==================================================
-- training_plan_workouts — scoped via training_plans.user_id
-- ==================================================
alter table training_plan_workouts enable row level security;

create policy "training_plan_workouts_select_own" on training_plan_workouts
  for select using (
    exists (select 1 from training_plans p where p.id = training_plan_id and p.user_id = auth.uid())
  );
create policy "training_plan_workouts_insert_own" on training_plan_workouts
  for insert with check (
    exists (select 1 from training_plans p where p.id = training_plan_id and p.user_id = auth.uid())
  );
create policy "training_plan_workouts_update_own" on training_plan_workouts
  for update using (
    exists (select 1 from training_plans p where p.id = training_plan_id and p.user_id = auth.uid())
  ) with check (
    exists (select 1 from training_plans p where p.id = training_plan_id and p.user_id = auth.uid())
  );
create policy "training_plan_workouts_delete_own" on training_plan_workouts
  for delete using (
    exists (select 1 from training_plans p where p.id = training_plan_id and p.user_id = auth.uid())
  );

-- ==================================================
-- exercise_library — public read for any signed-in user, no client writes
-- (this mirror table is maintained by a sync script/Edge Function only)
-- ==================================================
alter table exercise_library enable row level security;

create policy "exercise_library_select_all" on exercise_library
  for select using (auth.role() = 'authenticated');

-- ==================================================
-- ai_context — read-only for the owning user (rebuilt by Edge Function)
-- ==================================================
alter table ai_context enable row level security;

create policy "ai_context_select_own" on ai_context
  for select using (auth.uid() = user_id);

-- ==================================================
-- ai_conversations — full CRUD for the owning user
-- ==================================================
alter table ai_conversations enable row level security;

create policy "ai_conversations_select_own" on ai_conversations
  for select using (auth.uid() = user_id);
create policy "ai_conversations_insert_own" on ai_conversations
  for insert with check (auth.uid() = user_id);
create policy "ai_conversations_update_own" on ai_conversations
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "ai_conversations_delete_own" on ai_conversations
  for delete using (auth.uid() = user_id);

-- ==================================================
-- ai_messages — select + insert only (chat history is append-only);
-- scoped via ai_conversations.user_id
-- ==================================================
alter table ai_messages enable row level security;

create policy "ai_messages_select_own" on ai_messages
  for select using (
    exists (select 1 from ai_conversations c where c.id = conversation_id and c.user_id = auth.uid())
  );
create policy "ai_messages_insert_own" on ai_messages
  for insert with check (
    exists (select 1 from ai_conversations c where c.id = conversation_id and c.user_id = auth.uid())
  );

-- ==================================================
-- ai_reviews — read-only for the owning user (system-generated)
-- ==================================================
alter table ai_reviews enable row level security;

create policy "ai_reviews_select_own" on ai_reviews
  for select using (auth.uid() = user_id);

-- ==================================================
-- subscriptions — read-only for the owning user (billing writes only)
-- ==================================================
alter table subscriptions enable row level security;

create policy "subscriptions_select_own" on subscriptions
  for select using (auth.uid() = user_id);

-- ==================================================
-- feature_flags — global, readable by any signed-in user, no client writes
-- ==================================================
alter table feature_flags enable row level security;

create policy "feature_flags_select_all" on feature_flags
  for select using (auth.role() = 'authenticated');

-- ==================================================
-- sync_logs — read-only for the owning user (system-generated)
-- ==================================================
alter table sync_logs enable row level security;

create policy "sync_logs_select_own" on sync_logs
  for select using (auth.uid() = user_id);
