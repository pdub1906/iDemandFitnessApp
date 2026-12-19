import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/exercise_library.dart';
import '../models/exercise.dart';
import '../models/program.dart';
import '../providers/workout_provider.dart';
import '../services/database_service.dart';
import '../theme/app_colors.dart';
import '../utils/format_duration.dart';
import '../utils/launch_video.dart';
import '../widgets/add_activity_dialog.dart';
import 'exercise_detail_screen.dart';

/// Full view of a workout day: every exercise with sets × reps and target
/// muscles. Exercises can be swapped, dragged into a new order (persisted),
/// and tapped to drill down into the full prescription.
class WorkoutDetailScreen extends StatefulWidget {
  final WorkoutDay day;

  const WorkoutDetailScreen({super.key, required this.day});

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  late List<PlannedExercise> _exercises;
  late List<PlannedActivity> _activities;

  @override
  void initState() {
    super.initState();
    _exercises = [...widget.day.exercises]
      ..sort((a, b) => a.order.compareTo(b.order));
    _activities = [...widget.day.activities];
    _loadActivityOverride();
  }

  Future<void> _loadActivityOverride() async {
    final overrides = await DatabaseService.instance.getActivityOverrides();
    final override = overrides[widget.day.id];
    if (override != null && mounted) {
      setState(() => _activities = override);
    }
  }

  Future<void> _addActivity() async {
    final result = await showDialog<PlannedActivity>(
      context: context,
      builder: (context) => const AddActivityDialog(),
    );
    if (result != null) {
      setState(() => _activities.add(result));
      await DatabaseService.instance.saveActivityOverride(
        widget.day.id,
        _activities,
      );
    }
  }

  Future<void> _removeActivity(PlannedActivity a) async {
    setState(() => _activities.remove(a));
    await DatabaseService.instance.saveActivityOverride(
      widget.day.id,
      _activities,
    );
  }

  Future<void> _logActivity(PlannedActivity a) async {
    final db = DatabaseService.instance;
    if (a.countsAsCardio) {
      await db.addCardioEntry(DateTime.now(), a.minutes, a.label);
    } else {
      await db.addSaunaEntry(DateTime.now(), a.minutes, a.label);
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            a.countsAsCardio
                ? '${a.label} · ${a.minutes} min logged to zone-2 cardio.'
                : 'Sauna · ${a.minutes} min logged.',
          ),
        ),
      );
    }
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final item = _exercises.removeAt(oldIndex);
      _exercises.insert(newIndex, item);
      for (var i = 0; i < _exercises.length; i++) {
        _exercises[i].order = i;
      }
      // Keep the shared day object in sync so "Start Workout" follows
      // the new order immediately.
      widget.day.exercises
        ..clear()
        ..addAll(_exercises);
    });
    DatabaseService.instance.saveExerciseOrder(
      widget.day.id,
      _exercises.map((e) => e.id).toList(),
    );
  }

  String _muscleNames(Exercise e) =>
      e.primaryMuscles.map((g) => g.label).join(', ');

  Future<void> _swapExercise(PlannedExercise planned) async {
    final current = planned.exercise;
    // Exercises hitting the same primary muscles first, then the rest
    final similar = exerciseLibrary
        .where(
          (e) =>
              e.id != current.id &&
              e.primaryMuscles.any(current.primaryMuscles.contains),
        )
        .toList();
    final others = exerciseLibrary
        .where((e) => e.id != current.id && !similar.contains(e))
        .toList();

    final picked = await showModalBottomSheet<Exercise>(
      context: context,
      backgroundColor: context.colors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _SwapSheet(similar: similar, others: others),
    );

    if (picked != null) {
      setState(() => planned.exercise = picked);
      await DatabaseService.instance.saveExerciseOverride(
        planned.id,
        picked.id,
      );
    }
  }

  String _setLine(PlannedExercise pe, WeightUnit unit) {
    var line = '${pe.sets} sets × ${pe.reps} reps';
    final lbs = pe.targetWeightLbs;
    if (lbs != null) {
      final v = unit == WeightUnit.kg ? lbs / 2.20462 : lbs;
      final label = unit == WeightUnit.kg ? 'kg' : 'lbs';
      line += ' @ ${v.toStringAsFixed(v % 1 == 0 ? 0 : 1)} $label';
    }
    final rest = pe.restSeconds;
    if (rest != null) {
      final m = rest ~/ 60;
      final s = rest % 60;
      final restLabel = m == 0
          ? '${s}s'
          : (s == 0 ? '${m}min' : '$m:${s.toString().padLeft(2, '0')}');
      line += ' · Rest $restLabel';
    }
    if (pe.tempo != null) line += ' · Tempo ${pe.tempo}';
    return '$line · ${_muscleNames(pe.exercise)}';
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final unit = context.watch<WorkoutProvider>().weightUnit;
    final exercises = _exercises;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.ink),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '${widget.day.name} · ${widget.day.description}',
          style: Theme.of(context).textTheme.titleMedium,
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: ReorderableListView(
        padding: const EdgeInsets.all(24),
        onReorder: _onReorder,
        buildDefaultDragHandles: false,
        header: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _WarmUpCard(steps: widget.day.fullWarmUp),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                'Hold the handle to drag exercises into a new order.',
                style: Theme.of(context).textTheme.labelSmall,
              ),
            ),
          ],
        ),
        footer: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ActivitiesCard(
              activities: _activities,
              onAdd: _addActivity,
              onRemove: _removeActivity,
              onLog: _logActivity,
            ),
            if (widget.day.finisher != null) ...[
              const SizedBox(height: 12),
              _PhaseCard(
                label: '${widget.day.finisher!.name.toUpperCase()} · '
                    '${widget.day.finisher!.rounds} ROUNDS',
                lines: widget.day.finisher!.exercises
                    .map((e) => '${e.name} · ${widget.day.finisher!.workSeconds}s work / '
                        '${widget.day.finisher!.restSeconds}s rest')
                    .toList(),
              ),
            ],
            if (widget.day.coolDownStretches.isNotEmpty) ...[
              const SizedBox(height: 12),
              _PhaseCard(
                label: 'COOL DOWN',
                lines: widget.day.coolDownStretches
                    .map(
                      (s) => '${s.name} · ${formatDuration(s.durationSeconds)}',
                    )
                    .toList(),
              ),
            ],
          ],
        ),
        children: [
          for (var i = 0; i < exercises.length; i++)
            Card(
              key: ValueKey(exercises[i].id),
              margin: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ExerciseDetailScreen(planned: exercises[i]),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      ReorderableDragStartListener(
                        index: i,
                        child: Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: Icon(
                            Icons.drag_indicator,
                            color: c.borderStrong,
                            size: 20,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              exercises[i].exercise.name,
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _setLine(exercises[i], unit),
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                            if (exercises[i].notes != null) ...[
                              const SizedBox(height: 4),
                              Text(
                                exercises[i].notes!,
                                style: Theme.of(context).textTheme.bodyMedium
                                    ?.copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: c.faint,
                                    ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      if (exercises[i].exercise.videoUrl != null)
                        IconButton(
                          icon: Icon(
                            Icons.play_circle_outline,
                            color: c.muted,
                            size: 20,
                          ),
                          tooltip: 'Watch demo video',
                          onPressed: () => launchVideoUrl(
                            context,
                            exercises[i].exercise.videoUrl!,
                          ),
                        ),
                      IconButton(
                        icon: Icon(Icons.swap_horiz, color: c.muted, size: 20),
                        tooltip: 'Swap exercise',
                        onPressed: () => _swapExercise(exercises[i]),
                      ),
                      Icon(Icons.chevron_right, color: c.borderStrong),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ActivitiesCard extends StatelessWidget {
  final List<PlannedActivity> activities;
  final VoidCallback onAdd;
  final ValueChanged<PlannedActivity> onRemove;
  final ValueChanged<PlannedActivity> onLog;

  const _ActivitiesCard({
    required this.activities,
    required this.onAdd,
    required this.onRemove,
    required this.onLog,
  });

  static IconData _icon(ActivityType t) {
    switch (t) {
      case ActivityType.walk:
        return Icons.directions_walk;
      case ActivityType.inclineWalk:
        return Icons.directions_walk;
      case ActivityType.run:
        return Icons.directions_run;
      case ActivityType.jog:
        return Icons.directions_run;
      case ActivityType.sprintIntervals:
        return Icons.directions_run;
      case ActivityType.treadmill:
        return Icons.directions_run;
      case ActivityType.stairMaster:
        return Icons.stairs_outlined;
      case ActivityType.cycling:
        return Icons.directions_bike;
      case ActivityType.elliptical:
        return Icons.fitness_center;
      case ActivityType.swim:
        return Icons.pool_outlined;
      case ActivityType.rowing:
        return Icons.rowing_outlined;
      case ActivityType.hiking:
        return Icons.terrain_outlined;
      case ActivityType.barrys:
        return Icons.fitness_center;
      case ActivityType.otherCardio:
        return Icons.directions_run;
      case ActivityType.sauna:
        return Icons.hot_tub_outlined;
      case ActivityType.coldPlunge:
        return Icons.ac_unit;
      case ActivityType.steamRoom:
        return Icons.dry_cleaning_outlined;
      case ActivityType.stretching:
        return Icons.self_improvement;
      case ActivityType.mobility:
        return Icons.accessibility_new;
      case ActivityType.foamRolling:
        return Icons.horizontal_rule;
      case ActivityType.massage:
        return Icons.spa_outlined;
      case ActivityType.yoga:
        return Icons.self_improvement;
      case ActivityType.otherRecovery:
        return Icons.spa_outlined;
    }
  }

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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'ACTIVITIES',
                  style: Theme.of(
                    context,
                  ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                ),
                GestureDetector(
                  onTap: onAdd,
                  child: Icon(Icons.add_circle_outline, size: 18, color: c.ink),
                ),
              ],
            ),
            if (activities.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  'Nothing extra today — tap + to add cardio or recovery.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ...activities.map(
              (a) => Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Row(
                  children: [
                    Icon(_icon(a.type), size: 20, color: c.muted),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${a.label} · ${a.minutes} min',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    TextButton(
                      onPressed: () => onLog(a),
                      child: Text(
                        'Log',
                        style: TextStyle(
                          color: c.data,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.close, size: 18, color: c.faint),
                      tooltip: 'Remove for today',
                      onPressed: () => onRemove(a),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Groups the day's warm-up steps by sub-phase (General Heat, Mobility,
/// Activation, Movement Prep, CNS Prep) so it reads as a structured
/// sequence, not a flat stretch list.
class _WarmUpCard extends StatelessWidget {
  final List<StretchStep> steps;
  const _WarmUpCard({required this.steps});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final byPhase = <WarmUpPhase, List<StretchStep>>{};
    for (final s in steps) {
      if (s.warmUpPhase != null) {
        byPhase.putIfAbsent(s.warmUpPhase!, () => []).add(s);
      }
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'WARM UP',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 10),
            for (final phase in WarmUpPhase.values)
              if (byPhase[phase] != null) ...[
                Text(
                  phase.label,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: c.accent,
                  ),
                ),
                const SizedBox(height: 4),
                for (final s in byPhase[phase]!)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 6, left: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${s.name} · ${formatDuration(s.durationSeconds)}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                        if (s.videoUrl != null)
                          GestureDetector(
                            onTap: () => launchVideoUrl(context, s.videoUrl!),
                            child: Icon(
                              Icons.play_circle_outline,
                              size: 18,
                              color: c.muted,
                            ),
                          ),
                      ],
                    ),
                  ),
                const SizedBox(height: 4),
              ],
          ],
        ),
      ),
    );
  }
}

class _PhaseCard extends StatelessWidget {
  final String label;
  final List<String> lines;

  const _PhaseCard({required this.label, required this.lines});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            ...lines.map(
              (l) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(l, style: Theme.of(context).textTheme.bodyMedium),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwapSheet extends StatefulWidget {
  final List<Exercise> similar;
  final List<Exercise> others;

  const _SwapSheet({required this.similar, required this.others});

  @override
  State<_SwapSheet> createState() => _SwapSheetState();
}

class _SwapSheetState extends State<_SwapSheet> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final similar = query.isEmpty
        ? widget.similar
        : widget.similar.where((e) => e.name.toLowerCase().contains(query)).toList();
    final others = query.isEmpty
        ? widget.others
        : widget.others.where((e) => e.name.toLowerCase().contains(query)).toList();
    final noResults = query.isNotEmpty && similar.isEmpty && others.isEmpty;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Swap exercise', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _query = v),
            decoration: InputDecoration(
              hintText: 'Search exercises…',
              prefixIcon: const Icon(Icons.search, size: 20),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.close, size: 18),
                      onPressed: () => setState(() {
                        _searchCtrl.clear();
                        _query = '';
                      }),
                    ),
            ),
          ),
          const SizedBox(height: 16),
          if (noResults)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text(
                'No exercises match "$query".',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          if (similar.isNotEmpty) ...[
            Text(
              'SAME MUSCLE GROUP',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            ...similar.map((e) => _ExerciseTile(exercise: e)),
            const SizedBox(height: 16),
          ],
          if (others.isNotEmpty) ...[
            Text(
              'EVERYTHING ELSE',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            ...others.map((e) => _ExerciseTile(exercise: e)),
          ],
        ],
      ),
    );
  }
}

class _ExerciseTile extends StatelessWidget {
  final Exercise exercise;

  const _ExerciseTile({required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        title: Text(
          exercise.name,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        trailing: Icon(Icons.chevron_right, color: context.colors.borderStrong),
        onTap: () => Navigator.pop(context, exercise),
      ),
    );
  }
}
