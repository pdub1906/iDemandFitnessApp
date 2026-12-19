import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/sample_programs.dart';
import '../models/program.dart';
import '../providers/challenge_provider.dart';
import '../providers/daily_tracker_provider.dart';
import '../providers/profile_provider.dart';
import '../providers/theme_provider.dart';
import '../services/database_service.dart';
import '../data/exercise_library.dart';
import '../theme/app_colors.dart';
import '../utils/minutes_input.dart';
import '../widgets/cardio_card.dart';
import '../widgets/weight_progress_card.dart';
import 'active_workout_screen.dart';
import 'challenges_screen.dart';
import 'history_screen.dart';
import 'profile_screen.dart';
import 'programs_screen.dart';
import 'workout_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: switch (_selectedTab) {
        0 => _DashboardTab(
          onViewChallenges: () => setState(() => _selectedTab = 2),
          onViewProfile: () => setState(() => _selectedTab = 4),
        ),
        1 => const ProgramsScreen(),
        2 => const ChallengesScreen(),
        3 => const HistoryScreen(),
        _ => const ProfileScreen(),
      },
      bottomNavigationBar: NavigationBar(
        backgroundColor: context.colors.card,
        elevation: 0,
        selectedIndex: _selectedTab,
        onDestinationSelected: (i) => setState(() => _selectedTab = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center),
            label: 'Workouts',
          ),
          NavigationDestination(
            icon: Icon(Icons.flag_outlined),
            selectedIcon: Icon(Icons.flag),
            label: 'Challenges',
          ),
          NavigationDestination(
            icon: Icon(Icons.trending_up_outlined),
            selectedIcon: Icon(Icons.trending_up),
            label: 'Progress',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _DashboardTab extends StatefulWidget {
  final VoidCallback onViewChallenges;
  final VoidCallback onViewProfile;

  const _DashboardTab({required this.onViewChallenges, required this.onViewProfile});

  @override
  State<_DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<_DashboardTab> {
  int _completedThisWeek = 0;
  int _streak = 0;
  bool _isFirstWeek = true;
  Map<String, int> _restRecommendations = {};
  String? _lastCompletedDayId;
  String? _overrideDayId; // user tapped a pill; null = follow rotation

  Program? _program;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final db = DatabaseService.instance;

    // Resolve the active program: built-in or custom, falling back to the
    // first built-in if the selection is missing (e.g. deleted program).
    final selectedIdFuture = db.getSelectedProgramId();
    final customFuture = db.getCustomPrograms();
    final selectedId = await selectedIdFuture;
    final custom = await customFuture;
    final all = [...samplePrograms, ...custom];
    final program = all.firstWhere(
      (p) => p.id == selectedId,
      orElse: () => samplePrograms.first,
    );

    // One shared session fetch backs all of the derived stats below,
    // instead of each hitting the database again independently.
    final overridesFuture = _applyExerciseOverrides(db, program);
    final sessions = await db.getCompletedSessions();
    final count = db.sessionsThisWeekFrom(sessions);
    final streak = db.workoutStreakFrom(sessions);
    final hasHistory =
        db.hasCompletedSessionForProgramFrom(sessions, program.id);
    final lastDayId = db.lastCompletedDayIdFrom(sessions, program.id);
    final recs = hasHistory
        ? await db.getRestRecommendations(program.id)
        : <String, int>{};
    await overridesFuture;
    if (mounted) {
      setState(() {
        _program = program;
        _completedThisWeek = count;
        _streak = streak;
        _isFirstWeek = !hasHistory;
        _restRecommendations = recs;
        _lastCompletedDayId = lastDayId;
        _overrideDayId = null; // a finished workout resets any manual pick
      });
    }
  }

  /// Re-apply any exercise swaps and custom exercise ordering the user
  /// saved in previous sessions.
  Future<void> _applyExerciseOverrides(
    DatabaseService db,
    Program program,
  ) async {
    final overridesFuture = db.getExerciseOverrides();
    final orderOverridesFuture = db.getExerciseOrderOverrides();
    final overrides = await overridesFuture;
    final orderOverrides = await orderOverridesFuture;
    for (final day in program.days) {
      for (final pe in day.exercises) {
        final overrideId = overrides[pe.id];
        if (overrideId != null && overrideId != pe.exercise.id) {
          final replacement = exerciseLibrary
              .where((e) => e.id == overrideId)
              .firstOrNull;
          if (replacement != null) pe.exercise = replacement;
        }
      }
      final order = orderOverrides[day.id];
      if (order != null) {
        // Saved ids first (in saved order); anything new keeps its place after.
        final index = {for (var i = 0; i < order.length; i++) order[i]: i};
        day.exercises.sort(
          (a, b) => (index[a.id] ?? 1000 + a.order).compareTo(
            index[b.id] ?? 1000 + b.order,
          ),
        );
        for (var i = 0; i < day.exercises.length; i++) {
          day.exercises[i].order = i;
        }
      }
    }
  }

  /// Rotation: the day after the last completed one, wrapping (A→B→C→A).
  WorkoutDay get _suggestedDay {
    final days = _program!.days;
    final lastIndex = days.indexWhere((d) => d.id == _lastCompletedDayId);
    if (lastIndex == -1) return days.first;
    return days[(lastIndex + 1) % days.length];
  }

  WorkoutDay get _nextDay {
    if (_overrideDayId != null) {
      return _program!.days.firstWhere(
        (d) => d.id == _overrideDayId,
        orElse: () => _suggestedDay,
      );
    }
    return _suggestedDay;
  }

  Future<void> _pickTheme(BuildContext context) async {
    final provider = context.read<ThemeProvider>();
    final choice = await showDialog<AppThemeChoice>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text('Theme', style: Theme.of(context).textTheme.titleLarge),
        children: [
          _ThemeOption(
            label: 'Cream',
            subtitle: 'Light neutral · orange',
            palette: AppColors.cream,
            selected: provider.choice == AppThemeChoice.cream,
            onTap: () => Navigator.pop(context, AppThemeChoice.cream),
          ),
          _ThemeOption(
            label: 'Royal',
            subtitle: 'Black · royal blue · white',
            palette: AppColors.royal,
            selected: provider.choice == AppThemeChoice.royal,
            onTap: () => Navigator.pop(context, AppThemeChoice.royal),
          ),
        ],
      ),
    );
    if (choice != null) await provider.setChoice(choice);
  }

  @override
  Widget build(BuildContext context) {
    final program = _program;
    if (program == null || program.days.isEmpty) {
      // Still loading, or the selected custom program has no days yet.
      return const SizedBox.shrink();
    }
    final nextDay = _nextDay;
    final profileProvider = context.watch<ProfileProvider>();
    final userName = profileProvider.profile.name;
    final greeting = userName.isEmpty
        ? 'Good morning'
        : 'Good morning, $userName';

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        greeting,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'iDemandFitness',
                        style: Theme.of(context).textTheme.displaySmall,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Train. Recover. Perform. Repeat.',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: context.colors.accent,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _pickTheme(context),
                  icon: Icon(
                    Icons.palette_outlined,
                    size: 22,
                    color: context.colors.muted,
                  ),
                  tooltip: 'Theme',
                ),
              ],
            ),
            const SizedBox(height: 32),

            if (profileProvider.loaded && userName.isEmpty) ...[
              _SetUpProfileBanner(onTap: widget.onViewProfile),
              const SizedBox(height: 16),
            ],

            Row(
              children: [
                Expanded(child: _StreakCard(streak: _streak)),
                const SizedBox(width: 12),
                Expanded(
                  child: _ChallengePreviewCard(onTap: widget.onViewChallenges),
                ),
              ],
            ),
            const SizedBox(height: 16),

            const _NutritionCard(),
            const SizedBox(height: 16),

            const _RecoveryCard(),
            const SizedBox(height: 16),

            _ThisWeekCard(completedCount: _completedThisWeek),
            const SizedBox(height: 16),

            const WeightProgressCard(),
            const SizedBox(height: 16),

            const CardioCard(),
            const SizedBox(height: 16),

            _ReadinessBanner(
              plannedDay: nextDay,
              onStartRecoveryInstead: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ActiveWorkoutScreen(
                      program: idfRecoveryMobilityProgram,
                      day: idfRecoveryMobilityProgram.days.first,
                      isFirstWeek: false,
                    ),
                  ),
                );
                _loadStats();
              },
            ),

            _DaySelector(
              days: program.days,
              selectedDayId: nextDay.id,
              suggestedDayId: _suggestedDay.id,
              onSelect: (id) => setState(() {
                _overrideDayId = id == _suggestedDay.id ? null : id;
              }),
            ),
            const SizedBox(height: 12),

            _NextDayCard(
              day: nextDay,
              isSuggested: nextDay.id == _suggestedDay.id,
              onViewFull: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WorkoutDetailScreen(day: nextDay),
                  ),
                );
                setState(() {}); // reflect any exercise swaps
              },
              onStart: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ActiveWorkoutScreen(
                      program: program,
                      day: nextDay,
                      isFirstWeek: _isFirstWeek,
                      previousRestAverages: _restRecommendations,
                    ),
                  ),
                );
                _loadStats(); // refresh after returning
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// One-time nudge shown until the user fills in their name on Profile —
/// so a brand-new install isn't silently assigned a program without ever
/// being asked about goal, experience, equipment, or schedule.
class _SetUpProfileBanner extends StatelessWidget {
  final VoidCallback onTap;
  const _SetUpProfileBanner({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Card(
      color: c.accent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Icon(Icons.person_outline, color: c.onAccent, size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Set up your profile',
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: c.onAccent)),
                    const SizedBox(height: 2),
                    Text(
                      'Tell us your goal, experience, and equipment so we can recommend the right program.',
                      style: Theme.of(context).textTheme.bodyMedium
                          ?.copyWith(color: c.onAccent.withValues(alpha: 0.85)),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: c.onAccent),
            ],
          ),
        ),
      ),
    );
  }
}

class _StreakCard extends StatelessWidget {
  final int streak;
  const _StreakCard({required this.streak});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.local_fire_department, size: 18, color: c.accent),
                const SizedBox(width: 6),
                Text(
                  'STREAK',
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$streak ${streak == 1 ? 'day' : 'days'}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}

class _ChallengePreviewCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ChallengePreviewCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final challenge = context.watch<ChallengeProvider>().active;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(Icons.flag_outlined, size: 18, color: c.accent),
                  const SizedBox(width: 6),
                  Text(
                    'CHALLENGE',
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                challenge == null
                    ? 'None active'
                    : '${(challenge.progressPercent * 100).round()}% · ${challenge.totalDays - challenge.daysElapsed}d left',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              if (challenge != null) ...[
                const SizedBox(height: 2),
                Text(
                  challenge.name,
                  style: Theme.of(context).textTheme.bodyMedium,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _NutritionCard extends StatelessWidget {
  const _NutritionCard();

  @override
  Widget build(BuildContext context) {
    final tracker = context.watch<DailyTrackerProvider>();
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TrackerRow(
              icon: Icons.water_drop_outlined,
              label: 'Water',
              value: tracker.waterCups,
              goal: tracker.waterGoalCups,
              unit: 'cups',
              onAdd: () => tracker.addWater(1),
              onSubtract: () => tracker.addWater(-1),
              onEditGoal: (g) => tracker.setGoals(waterCups: g),
            ),
            const SizedBox(height: 16),
            _TrackerRow(
              icon: Icons.egg_outlined,
              label: 'Protein',
              value: tracker.proteinGrams,
              goal: tracker.proteinGoalGrams,
              unit: 'g',
              onAdd: () => tracker.addProtein(10),
              onSubtract: () => tracker.addProtein(-10),
              onEditGoal: (g) => tracker.setGoals(proteinGrams: g),
            ),
            const SizedBox(height: 16),
            _TrackerRow(
              icon: Icons.local_fire_department_outlined,
              label: 'Calories',
              value: tracker.caloriesKcal,
              goal: tracker.caloriesGoalKcal,
              unit: 'kcal',
              onAdd: () => tracker.addCalories(100),
              onSubtract: () => tracker.addCalories(-100),
              onEditGoal: (g) => tracker.setGoals(caloriesKcal: g),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrackerRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final int value;
  final int goal;
  final String unit;
  final VoidCallback onAdd;
  final VoidCallback onSubtract;
  final ValueChanged<int> onEditGoal;

  const _TrackerRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.goal,
    required this.unit,
    required this.onAdd,
    required this.onSubtract,
    required this.onEditGoal,
  });

  Future<void> _editGoal(BuildContext context) async {
    final ctrl = TextEditingController(text: goal.toString());
    final result = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$label Goal'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(suffixText: unit),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, int.tryParse(ctrl.text)),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null && result > 0) onEditGoal(result);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final progress = goal == 0 ? 0.0 : (value / goal).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: c.accent),
            const SizedBox(width: 8),
            Text(label, style: Theme.of(context).textTheme.titleMedium),
            const Spacer(),
            GestureDetector(
              onTap: () => _editGoal(context),
              child: Text(
                '$value / $goal $unit',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            IconButton(
              onPressed: onSubtract,
              icon: Icon(Icons.remove_circle_outline, size: 20, color: c.muted),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              padding: EdgeInsets.zero,
            ),
            IconButton(
              onPressed: onAdd,
              icon: Icon(Icons.add_circle_outline, size: 20, color: c.accent),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              padding: EdgeInsets.zero,
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: c.fill,
            color: c.accent,
          ),
        ),
      ],
    );
  }
}

class _RecoveryCard extends StatelessWidget {
  const _RecoveryCard();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final tracker = context.watch<DailyTrackerProvider>();
    final recovery = tracker.recovery;
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: () => _showRecoveryDialog(context, tracker),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                20,
                20,
                20,
                recovery == null ? 20 : 8,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'RECOVERY',
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          recovery == null
                              ? 'Not logged today'
                              : '${recovery.score} · ${recovery.label}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        if (recovery != null) ...[
                          const SizedBox(height: 2),
                          Text(
                            recovery.recommendation,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: c.borderStrong),
                ],
              ),
            ),
          ),
          if (recovery != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Column(
                children: [
                  for (final action in recovery.recommendedActions)
                    _RecoveryActionRow(action: action, tracker: tracker),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _showRecoveryDialog(
    BuildContext context,
    DailyTrackerProvider tracker,
  ) async {
    double sleep = tracker.recovery?.sleepHours ?? 7;
    int energy = tracker.recovery?.energy ?? 3;
    int soreness = tracker.recovery?.soreness ?? 3;
    int stress = tracker.recovery?.stress ?? 3;
    int mood = tracker.recovery?.mood ?? 3;
    int intensity = tracker.recovery?.workoutIntensity ?? 3;
    bool waterCompleted =
        tracker.recovery?.waterCompleted ?? tracker.waterGoalMet;
    bool proteinCompleted =
        tracker.recovery?.proteinCompleted ?? tracker.proteinGoalMet;

    await showDialog<void>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(
            'Daily Recovery Check-In',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sleep: ${sleep.toStringAsFixed(1)}h'),
                Slider(
                  value: sleep,
                  min: 0,
                  max: 12,
                  divisions: 24,
                  onChanged: (v) => setState(() => sleep = v),
                ),
                _RatingRow(
                  label: 'Energy',
                  levels: const [
                    'Exhausted',
                    'Low',
                    'Okay',
                    'Energized',
                    'Wired & Ready',
                  ],
                  value: energy,
                  onChanged: (v) => setState(() => energy = v),
                ),
                _RatingRow(
                  label: 'Soreness',
                  levels: const [
                    'Very Sore',
                    'Sore',
                    'Some Soreness',
                    'Slightly Sore',
                    'Fresh',
                  ],
                  value: soreness,
                  onChanged: (v) => setState(() => soreness = v),
                ),
                _RatingRow(
                  label: 'Stress',
                  levels: const [
                    'Very Stressed',
                    'Stressed',
                    'Neutral',
                    'Relaxed',
                    'Calm',
                  ],
                  value: stress,
                  onChanged: (v) => setState(() => stress = v),
                ),
                _RatingRow(
                  label: 'Mood',
                  levels: const ['Low', 'Down', 'Okay', 'Good', 'Great'],
                  value: mood,
                  onChanged: (v) => setState(() => mood = v),
                ),
                _RatingRow(
                  label: 'Workout Intensity',
                  levels: const [
                    'Rest',
                    'Easy',
                    'Moderate',
                    'Hard',
                    'Max Effort',
                  ],
                  value: intensity,
                  onChanged: (v) => setState(() => intensity = v),
                ),
                const SizedBox(height: 8),
                CheckboxListTile(
                  value: waterCompleted,
                  onChanged: (v) => setState(() => waterCompleted = v ?? false),
                  title: const Text('Water goal completed'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
                CheckboxListTile(
                  value: proteinCompleted,
                  onChanged: (v) =>
                      setState(() => proteinCompleted = v ?? false),
                  title: const Text('Protein goal completed'),
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () {
                tracker.logRecovery(
                  RecoveryCheckIn(
                    sleepHours: sleep,
                    energy: energy,
                    soreness: soreness,
                    stress: stress,
                    mood: mood,
                    workoutIntensity: intensity,
                    waterCompleted: waterCompleted,
                    proteinCompleted: proteinCompleted,
                  ),
                );
                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }
}

/// Surfaces today's recovery readiness against the planned workout —
/// suggesting to push intensity, train as planned, or swap to a
/// Recovery & Mobility session instead. Only shown when there's
/// something worth flagging (full readiness or low readiness); a
/// "normal" readiness stays quiet to avoid banner clutter.
class _ReadinessBanner extends StatelessWidget {
  final WorkoutDay plannedDay;
  final VoidCallback onStartRecoveryInstead;

  const _ReadinessBanner({
    required this.plannedDay,
    required this.onStartRecoveryInstead,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final recovery = context.watch<DailyTrackerProvider>().recovery;
    if (recovery == null) return const SizedBox.shrink();

    final readiness = recovery.readiness;
    if (readiness == WorkoutReadiness.normal) return const SizedBox.shrink();

    final isHigh = readiness == WorkoutReadiness.pushHard;
    final color = isHigh ? c.accent : Colors.orange;
    final icon = isHigh ? Icons.bolt : Icons.warning_amber_rounded;
    final message = isHigh
        ? 'Recovery is high (${recovery.score}) — good day to push intensity on "${plannedDay.name}".'
        : 'Recovery is low (${recovery.score}) — consider a Recovery & Mobility session instead of "${plannedDay.name}" today.';

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        color: color.withValues(alpha: 0.1),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 20, color: color),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      message,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
              if (!isHigh) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: onStartRecoveryInstead,
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: color),
                    ),
                    child: Text(
                      'Do Recovery & Mobility Instead',
                      style: TextStyle(color: color),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _RecoveryActionRow extends StatelessWidget {
  final String action;
  final DailyTrackerProvider tracker;
  const _RecoveryActionRow({required this.action, required this.tracker});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final done = tracker.actionsDone.containsKey(action);
    final loggedMinutes = tracker.actionsDone[action];
    final recommended = recoveryActionDurations[action] ?? '';
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Checkbox(
            value: done,
            onChanged: (v) => tracker.logAction(action, done: v ?? false),
            visualDensity: VisualDensity.compact,
          ),
          Expanded(
            child: GestureDetector(
              onTap: done ? () => _editMinutes(context) : null,
              child: Text(
                done && loggedMinutes != null
                    ? '$action · ${loggedMinutes}min logged'
                    : '$action · $recommended',
                style: TextStyle(fontSize: 13, color: done ? c.ink : c.muted),
              ),
            ),
          ),
          if (done) Icon(Icons.edit_outlined, size: 14, color: c.muted),
        ],
      ),
    );
  }

  Future<void> _editMinutes(BuildContext context) async {
    final ctrl = TextEditingController(
      text: tracker.actionsDone[action]?.toString() ?? '',
    );
    final result = await showDialog<int>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$action — actual time (optional)'),
        content: TextField(
          controller: ctrl,
          autofocus: true,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(suffixText: 'min'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Skip'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, parseMinutes(ctrl.text)),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null) tracker.logAction(action, done: true, minutes: result);
  }
}

class _RatingRow extends StatelessWidget {
  final String label;
  final List<String> levels; // exactly 5 descriptions, for ratings 1-5
  final int value;
  final ValueChanged<int> onChanged;

  const _RatingRow({
    required this.label,
    required this.levels,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(label)),
              Text(
                levels[value - 1],
                style: TextStyle(
                  color: c.accent,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              for (var i = 1; i <= 5; i++)
                Expanded(
                  child: GestureDetector(
                    onTap: () => onChanged(i),
                    child: Column(
                      children: [
                        Icon(
                          i <= value ? Icons.circle : Icons.circle_outlined,
                          size: 18,
                          color: c.accent,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$i',
                          style: TextStyle(fontSize: 10, color: c.faint),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Row(
            children: [
              Text(
                levels.first,
                style: TextStyle(fontSize: 10, color: c.faint),
              ),
              const Spacer(),
              Text(levels.last, style: TextStyle(fontSize: 10, color: c.faint)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThisWeekCard extends StatelessWidget {
  final int completedCount;
  const _ThisWeekCard({required this.completedCount});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('This Week', style: Theme.of(context).textTheme.titleMedium),
            Text(
              'Workouts: $completedCount completed',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _DaySelector extends StatelessWidget {
  final List<WorkoutDay> days;
  final String selectedDayId;
  final String suggestedDayId;
  final ValueChanged<String> onSelect;

  const _DaySelector({
    required this.days,
    required this.selectedDayId,
    required this.suggestedDayId,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final accent = c.accent;
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final day in days) ...[
            GestureDetector(
              onTap: () => onSelect(day.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: day.id == selectedDayId ? accent : c.card,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: day.id == selectedDayId ? accent : c.border,
                  ),
                ),
                child: Text(
                  day.name,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: day.id == selectedDayId ? c.onAccent : c.muted,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
        ],
      ),
    );
  }
}

class _NextDayCard extends StatelessWidget {
  final WorkoutDay day;
  final bool isSuggested;
  final VoidCallback onStart;
  final VoidCallback onViewFull;
  const _NextDayCard({
    required this.day,
    required this.isSuggested,
    required this.onStart,
    required this.onViewFull,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onViewFull,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                isSuggested ? 'UP NEXT' : 'YOUR PICK',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(height: 6),
              Text(day.name, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      day.description,
                      style: Theme.of(context).textTheme.bodyMedium,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${day.estimatedMinutes} min',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onStart,
                      child: const Text('Start Workout'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  OutlinedButton(
                    onPressed: onViewFull,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      side: BorderSide(color: context.colors.border),
                    ),
                    child: Text(
                      'View Full Workout',
                      style: TextStyle(color: context.colors.ink),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final String label;
  final String subtitle;
  final AppColors palette;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.label,
    required this.subtitle,
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SimpleDialogOption(
      onPressed: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
      child: Row(
        children: [
          // Mini swatch previewing the palette.
          Container(
            width: 44,
            height: 32,
            decoration: BoxDecoration(
              color: palette.bg,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: c.borderStrong),
            ),
            padding: const EdgeInsets.all(5),
            child: Container(
              decoration: BoxDecoration(
                color: palette.card,
                borderRadius: BorderRadius.circular(4),
                border: palette.cardOutline == Colors.transparent
                    ? null
                    : Border.all(color: palette.cardOutline),
              ),
              alignment: Alignment.center,
              child: Container(
                width: 14,
                height: 4,
                decoration: BoxDecoration(
                  color: palette.warm,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: Theme.of(context).textTheme.titleMedium),
                Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
              ],
            ),
          ),
          if (selected) Icon(Icons.check, size: 18, color: c.ink),
        ],
      ),
    );
  }
}
