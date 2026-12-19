# iDemandFitness — App Overview

*A detailed, up-to-date snapshot of the app, compiled from the current codebase and this session's work.*

## What it is

A **Flutter-based personal fitness coaching app** (package `idemandfitness_app`, v1.0.0). Cross-platform: iOS, Android, macOS, Windows, web. Positioned as a general performance coach — sitting between WHOOP, Nike Training Club, Barry's, Orangetheory, and Strava — rather than a bare gym-tracker. Website link (www.idemandfitness.com) is on the Profile screen.

Core premise: structured workout **programs**, an **active workout tracker** with sets/reps/RPE/rest timers and optional end-of-workout **finisher circuits**, **history & streaks**, **challenges**, a **daily tracker** (water/protein/calories/recovery), **favorite activities** for one-tap logging, **recommended cardio**, a **share-to-anywhere workout card**, a large **mobility/movement-prep library**, and an optional **cloud account** so a profile can follow the user across devices.

---

## Architecture

- **State management:** `provider`, 5 top-level `ChangeNotifier`s: `WorkoutProvider`, `ThemeProvider`, `DailyTrackerProvider`, `ProfileProvider`, `ChallengeProvider`.
- **Local persistence — unified:** all local storage now goes through `DatabaseService`, the single audited gateway.
  - SQLite (schema **version 3**) on mobile/desktop for sessions, set/rest logs, rest recommendations, weight entries/goal, cardio/sauna entries, custom programs, exercise overrides.
  - A generic **key/value helper layer** (`kvGetString`/`kvSetString`/`kvGetInt`/etc., backed by SharedPreferences) that `ProfileProvider`, `ChallengeProvider`, and `DailyTrackerProvider` now all route through — centralizing null-handling in one place instead of three separate ad-hoc implementations (this is what used to cause bugs like stale values not clearing).
- **Cloud persistence — optional, additive:** **Supabase** (auth + `profiles` table only). The app is fully functional offline/local with no account; signing in just lets a profile follow the user to a new device. See "Cloud account" below.
- **Theming:** `AppColors` (`ThemeExtension`), two palettes (`cream` light / `royal` dark) via `ThemeProvider`.

## Data model

| Model | Purpose |
|---|---|
| `Program` | id, name, `UserLevel`, `FitnessGoal`, `WorkoutCategory`, subcategory, `List<WorkoutDay>` |
| `WorkoutDay` | exercises, warm-up/cool-down stretches, optional cardio/recovery `activities`, optional `finisher` (end-of-workout circuit) |
| `Finisher` | name, list of `Exercise`, rounds, work/rest seconds — an optional short high-intensity circuit run **after the last exercise but before cool-down** |
| `Exercise` | **~161** in the library (see below) — muscles, equipment, difficulty, goals, `instructions`, and demo media (falls back to a YouTube search when no curated video exists) |
| `PlannedExercise` | sets/reps/target-weight/rest/tempo prescription within a day |
| `PlannedActivity` | a cardio/recovery block (type + minutes); `customLabel` now overrides the display name for **any** activity type, not just "Other" ones — fixed this session |
| `WorkoutSession` / `SetLog` / `RestLog` | a logged workout: sets (weight, reps, RPE, timestamp), rests, plus **`durationSeconds`** and an optional **`note`** (both added this session, persisted to SQLite) |
| `Challenge` / `ChallengeDayLog` | time-boxed challenge, daily checklist, streak, reflections |
| `UserProfile` | name/age/height/weight, goal/training-for/experience/equipment, target weight/date, schedule preferences (`preferredMinMinutes`/`preferredMaxMinutes`/`preferredDaysPerWeek`) |
| `FitnessGoal` / `WorkoutCategory` | shared taxonomies for filtering programs/exercises |

## Exercise library — ~161 exercises

Grew substantially this session. Covers: full strength catalog (chest/back/shoulders/arms/legs/core), Athletic & Conditioning (sleds, carries, jumps, med balls), and a new **Mobility & Movement Prep** section (~55 exercises) spanning ankles/feet, knees, hips, hamstrings, glutes, spine, shoulders, chest, wrists, neck, full-body flows, and core activation — pulled from a broader "Athlete OS" mobility system the user is scoping (see Roadmap below).

## Built-in programs (12 total)

iDF Foundation, Full Body, Advanced, Gym Strength, Gym Hypertrophy, Gym Fat Loss, Athletic Performance, Recovery & Mobility, Lifestyle, **iDF Weekly Split**, **10-Minute Daily Reset**, **30-Minute Recovery Session**.

- **iDF Weekly Split** — the user's actual personal training plan, built in as a real selectable program: Monday Upper Strength, Tuesday Lower Strength, Wednesday Recovery, Thursday Upper Hypertrophy, Friday Lower Power (with a real Sled Push/Farmer Carry finisher), Saturday Functional Conditioning, Sunday Rest.
- **Daily Reset programs** — short, repeatable mobility/recovery protocols pulled straight from the mobility library, meant to be done any day regardless of what else is scheduled. First slice of the "Athlete OS" roadmap item.

**Rotation:** each program cycles its fixed days based on the **last completed session**, not the calendar — skipping days doesn't break it. There is currently **no periodization** (no automatic progressive overload/deload weeks), though a `utils/progression.dart` advisory exists (see below).

## Screens

- **HomeScreen** — today's workout, weekly stats, streak, readiness/recovery banner, daily tracker, Recommended Cardio, Favorite Activities, and a **"Set up your profile" banner** (new — shown only until the profile name is filled in, so a brand-new install doesn't silently get assigned a random program)
- **ProgramsScreen** — browse/filter programs, "Fits My Schedule" toggle, create/edit/delete custom programs
- **ProgramEditorScreen** / **DayEditorScreen** — build/edit custom programs and days, including Finishers
- **ActiveWorkoutScreen** — warm-up → sets → rest timer → Finisher (if any) → cool-down → summary. Rest timer now **re-anchors to wall-clock time on app resume** (fixed this session — backgrounding mid-rest no longer leaves it frozen/wrong), and correctly prioritizes the program's **prescribed** rest time over a "learned" average (fixed a bug where a single rushed session could silently override an explicit rest prescription).
- **ShareWorkoutScreen** (new) — reachable from workout History *or* right after finishing a workout; renders a branded share card (name, date, exercises with sets/reps/weight, total time, optional personal note) and hands off to the native share sheet. Works on any past workout, not just the one just finished.
- **WorkoutDetailScreen** — day preview in run order, reorder/swap exercises
- **ExerciseDetailScreen** — exercise info, demo card, advisory progression card
- **HistoryScreen** ("Progress") — completed sessions (now with a **Share** button on each), Consistency card, Milestones card, personal records
- **ChallengesScreen** — start/track a challenge, animated progress ring, celebration animation
- **ProfileScreen** — profile fields, unit preferences, schedule preferences, **website link**, and an **account icon** linking to the new Account screen
- **AccountScreen** (new) — optional sign-up/sign-in/sign-out; on sign-in, pulls an existing remote profile down or pushes the local one up as the account's starting profile

## Daily tracker / home screen features

- Water, protein, calories — each a simple tracker with a goal (calories deliberately not factored into the recovery score yet)
- Recovery check-in → 0–100 readiness score → recommended actions
- Favorite Activities: long-press to star, one-tap quick-log
- Recommended Cardio: goal- and readiness-aware suggestion, one-tap "Log It" — also surfaced on the post-workout summary screen

## Cloud account (new — Supabase)

Scoped deliberately narrow: **auth + profile sync only**. Workout sessions, challenges, and daily tracker stay 100% local.

- `lib/config/supabase_config.dart` holds the project URL + public key; everything no-ops if unset, so the app behaves identically without it.
- Email/password sign-up and sign-in, with a `profiles` table protected by row-level security (each user can only read/write their own row).
- On sign-in: pulls a remote profile if one exists (returning on a new device), otherwise pushes the local one up (bootstrapping the account).
- **Known gap:** profile edits made *after* the initial sign-in don't auto-sync — there's a manual "Sync Profile Now" button as a stopgap. Auto-push-on-save was proposed as the real fix, not yet built.

## Notable fixes this session

- **Rest timer now correct after backgrounding** — re-anchored to wall-clock time instead of a naive per-second counter that silently stops (or drifts) while the app is backgrounded.
- **Prescribed rest time no longer silently overridden** by a "learned" average from a single rushed session (root cause of a reported bug where an exercise showed a 4-second rest instead of its prescribed 90 seconds).
- **`PlannedActivity.customLabel`** now applies to any activity type, not just "Other" ones — mobility-library activities were all showing as generic "Mobility" instead of e.g. "Hip Mobility."
- **Workout duration now actually persisted** — previously computed only in memory and lost on app restart.
- Provider/database unification (see Architecture) — removes a whole class of "stale value never cleared" bugs going forward.
- Supabase sign-up flow now clearly tells the user to check their email and sign in again when email confirmation is pending, instead of silently doing nothing.
- A missing `restSeconds` on one exercise in the new weekly program, caught during a post-build audit.

## Roadmap / open items

- **Athlete OS** (the mobility library is the first slice): Assessments, tiered Movement Standards, the 11-part Bulletproof Series, and a scored Body Health Dashboard are scoped but not built — deliberately treated as a separate, larger design conversation, not something to build reflexively from a pasted spec.
- Auto-push profile changes to Supabase on every save when signed in (currently manual).
- Calorie goal isn't in the recovery score yet (needs goal-aware logic first).
- No cloud sync for workout history/challenges/daily tracker yet — local-only by design for now.
- App Store submission is blocked on the user's own paid Apple Developer Program enrollment; the current build is sideloaded via a free-signing certificate that needs redeploying roughly every 7 days.
- Broader ecosystem vision (Shopify store, community/social features, AI coach, wearable integrations) — noted as a long-term direction, not scoped for building yet.
