import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../data/exercise_library.dart';
import '../models/exercise.dart';
import '../models/program.dart';
import '../providers/workout_provider.dart';
import '../theme/app_colors.dart';
import '../widgets/add_activity_dialog.dart';

const _kgFactor = 2.20462;

/// Edit one day of a custom program: add/remove exercises and set
/// sets / reps / target weight / rest / notes per exercise.
/// Pops with the updated [WorkoutDay].
class DayEditorScreen extends StatefulWidget {
  final WorkoutDay day;

  const DayEditorScreen({super.key, required this.day});

  @override
  State<DayEditorScreen> createState() => _DayEditorScreenState();
}

class _ExerciseDraft {
  final String id;
  Exercise exercise;
  int sets;
  int reps;
  double? weightLbs;
  int? restSeconds;
  String? notes;

  _ExerciseDraft({
    required this.id,
    required this.exercise,
    required this.sets,
    required this.reps,
    this.weightLbs,
    this.restSeconds,
    this.notes,
  });
}

class _DayEditorScreenState extends State<DayEditorScreen> {
  static const _uuid = Uuid();
  late final List<_ExerciseDraft> _drafts;
  late final List<PlannedActivity> _activities;
  Finisher? _finisher;

  @override
  void initState() {
    super.initState();
    _activities = [...widget.day.activities];
    _finisher = widget.day.finisher;
    _drafts = widget.day.exercises
        .map((pe) => _ExerciseDraft(
              id: pe.id,
              exercise: pe.exercise,
              sets: pe.sets,
              reps: pe.reps,
              weightLbs: pe.targetWeightLbs,
              restSeconds: pe.restSeconds,
              notes: pe.notes,
            ))
        .toList();
  }

  WorkoutDay _buildDay() {
    final totalSets = _drafts.fold<int>(0, (sum, d) => sum + d.sets);
    return WorkoutDay(
      id: widget.day.id,
      name: widget.day.name,
      description: widget.day.description,
      estimatedMinutes: (totalSets * 3 + 10).clamp(15, 150) +
          (_finisher?.estimatedMinutes ?? 0),
      exercises: [
        for (var i = 0; i < _drafts.length; i++)
          PlannedExercise(
            id: _drafts[i].id,
            exercise: _drafts[i].exercise,
            sets: _drafts[i].sets,
            reps: _drafts[i].reps,
            order: i,
            targetWeightLbs: _drafts[i].weightLbs,
            restSeconds: _drafts[i].restSeconds,
            notes: (_drafts[i].notes?.trim().isEmpty ?? true)
                ? null
                : _drafts[i].notes!.trim(),
          ),
      ],
      activities: [..._activities],
      finisher: _finisher,
    );
  }

  Future<void> _editFinisher() async {
    final result = await showModalBottomSheet<Finisher>(
      context: context,
      isScrollControlled: true,
      backgroundColor: context.colors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => _FinisherEditorSheet(existing: _finisher),
    );
    if (result != null) {
      setState(() => _finisher = result);
    }
  }

  Future<void> _addActivity() async {
    final result = await showDialog<PlannedActivity>(
      context: context,
      builder: (context) => const AddActivityDialog(),
    );
    if (result != null) {
      setState(() => _activities.add(result));
    }
  }

  void _pop() => Navigator.pop(context, _buildDay());

  Future<void> _addExercise() async {
    final picked = await showModalBottomSheet<Exercise>(
      context: context,
      backgroundColor: context.colors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const _ExercisePickerSheet(),
    );
    if (picked != null) {
      setState(() {
        _drafts.add(_ExerciseDraft(
          id: _uuid.v4(),
          exercise: picked,
          sets: 3,
          reps: 10,
        ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final unit = context.watch<WorkoutProvider>().weightUnit;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _pop();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        appBar: AppBar(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          elevation: 0,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: c.ink),
            onPressed: _pop,
          ),
          title: Text(widget.day.name,
              style: Theme.of(context).textTheme.titleMedium),
        ),
        body: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            if (_drafts.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'No exercises yet — add your first one.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            for (var i = 0; i < _drafts.length; i++)
              _ExerciseEditorCard(
                key: ValueKey(_drafts[i].id),
                draft: _drafts[i],
                unit: unit,
                onRemove: () => setState(() => _drafts.removeAt(i)),
                onChanged: () => setState(() {}),
              ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _addExercise,
              icon: Icon(Icons.add, size: 18, color: c.ink),
              label: Text('Add Exercise',
                  style: TextStyle(color: c.ink)),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: c.border),
              ),
            ),
            const SizedBox(height: 24),
            Text('ACTIVITIES',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(letterSpacing: 1.0)),
            const SizedBox(height: 8),
            if (_activities.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'Optional extras for this day — sauna, swim, run or walk.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ..._activities.map((a) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 4),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text('${a.label} · ${a.minutes} min',
                              style:
                                  Theme.of(context).textTheme.titleMedium),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete_outline,
                              size: 18, color: c.muted),
                          tooltip: 'Remove activity',
                          onPressed: () =>
                              setState(() => _activities.remove(a)),
                        ),
                      ],
                    ),
                  ),
                )),
            OutlinedButton.icon(
              onPressed: _addActivity,
              icon: Icon(Icons.add, size: 18, color: c.ink),
              label: Text('Add Activity',
                  style: TextStyle(color: c.ink)),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: c.border),
              ),
            ),
            const SizedBox(height: 24),
            Text('FINISHER',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(letterSpacing: 1.0)),
            const SizedBox(height: 8),
            if (_finisher == null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  'Optional short circuit at the end of the workout.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(_finisher!.name,
                                style: Theme.of(context).textTheme.titleMedium),
                            Text(
                              '${_finisher!.rounds} rounds · '
                              '${_finisher!.workSeconds}s work / ${_finisher!.restSeconds}s rest · '
                              '${_finisher!.exercises.length} exercise${_finisher!.exercises.length == 1 ? '' : 's'}',
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.delete_outline, size: 18, color: c.muted),
                        tooltip: 'Remove finisher',
                        onPressed: () => setState(() => _finisher = null),
                      ),
                    ],
                  ),
                ),
              ),
            OutlinedButton.icon(
              onPressed: _editFinisher,
              icon: Icon(Icons.add, size: 18, color: c.ink),
              label: Text(_finisher == null ? 'Add Finisher' : 'Edit Finisher',
                  style: TextStyle(color: c.ink)),
              style: OutlinedButton.styleFrom(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                padding: const EdgeInsets.symmetric(vertical: 14),
                side: BorderSide(color: c.border),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Exercise editor card ─────────────────────────────────────────────────────

class _ExerciseEditorCard extends StatefulWidget {
  final _ExerciseDraft draft;
  final WeightUnit unit;
  final VoidCallback onRemove;
  final VoidCallback onChanged;

  const _ExerciseEditorCard({
    super.key,
    required this.draft,
    required this.unit,
    required this.onRemove,
    required this.onChanged,
  });

  @override
  State<_ExerciseEditorCard> createState() => _ExerciseEditorCardState();
}

class _ExerciseEditorCardState extends State<_ExerciseEditorCard> {
  late final TextEditingController _setsCtrl;
  late final TextEditingController _repsCtrl;
  late final TextEditingController _weightCtrl;
  late final TextEditingController _restCtrl;
  late final TextEditingController _notesCtrl;

  double? get _displayWeight {
    final lbs = widget.draft.weightLbs;
    if (lbs == null) return null;
    return widget.unit == WeightUnit.kg ? lbs / _kgFactor : lbs;
  }

  String _fmt(double v) => v.toStringAsFixed(v % 1 == 0 ? 0 : 1);

  @override
  void initState() {
    super.initState();
    final d = widget.draft;
    _setsCtrl = TextEditingController(text: '${d.sets}');
    _repsCtrl = TextEditingController(text: '${d.reps}');
    _weightCtrl = TextEditingController(
        text: _displayWeight != null ? _fmt(_displayWeight!) : '');
    _restCtrl = TextEditingController(
        text: d.restSeconds != null ? '${d.restSeconds}' : '');
    _notesCtrl = TextEditingController(text: d.notes ?? '');
  }

  @override
  void dispose() {
    _setsCtrl.dispose();
    _repsCtrl.dispose();
    _weightCtrl.dispose();
    _restCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final unitLabel = widget.unit == WeightUnit.lbs ? 'lbs' : 'kg';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(widget.draft.exercise.name,
                      style: Theme.of(context).textTheme.titleMedium),
                ),
                IconButton(
                  icon: Icon(Icons.delete_outline,
                      size: 18, color: context.colors.muted),
                  tooltip: 'Remove exercise',
                  onPressed: widget.onRemove,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                _NumberField(
                  label: 'Sets',
                  controller: _setsCtrl,
                  onChanged: (v) {
                    widget.draft.sets = (int.tryParse(v) ?? 3).clamp(1, 10);
                    widget.onChanged();
                  },
                ),
                const SizedBox(width: 8),
                _NumberField(
                  label: 'Reps',
                  controller: _repsCtrl,
                  onChanged: (v) {
                    widget.draft.reps = (int.tryParse(v) ?? 10).clamp(1, 100);
                    widget.onChanged();
                  },
                ),
                const SizedBox(width: 8),
                _NumberField(
                  label: 'Weight ($unitLabel)',
                  controller: _weightCtrl,
                  decimal: true,
                  onChanged: (v) {
                    final parsed = double.tryParse(v);
                    if (parsed == null) {
                      widget.draft.weightLbs = null;
                    } else {
                      widget.draft.weightLbs = widget.unit == WeightUnit.kg
                          ? double.parse(
                              (parsed * _kgFactor).toStringAsFixed(1))
                          : parsed;
                    }
                    widget.onChanged();
                  },
                ),
                const SizedBox(width: 8),
                _NumberField(
                  label: 'Rest (sec)',
                  controller: _restCtrl,
                  onChanged: (v) {
                    widget.draft.restSeconds = int.tryParse(v);
                    widget.onChanged();
                  },
                ),
              ],
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _notesCtrl,
              onChanged: (v) {
                widget.draft.notes = v;
                widget.onChanged();
              },
              style: Theme.of(context).textTheme.bodyMedium,
              decoration: const InputDecoration(
                hintText: 'Notes (form cues, warm-up sets…)',
                isDense: true,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NumberField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final bool decimal;
  final ValueChanged<String> onChanged;

  const _NumberField({
    required this.label,
    required this.controller,
    required this.onChanged,
    this.decimal = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 4),
          TextField(
            controller: controller,
            onChanged: onChanged,
            textAlign: TextAlign.center,
            keyboardType: TextInputType.numberWithOptions(decimal: decimal),
            style: TextStyle(fontSize: 14, color: c.ink),
            decoration: InputDecoration(
              isDense: true,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
              filled: true,
              fillColor: c.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: c.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: c.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: c.accent),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Exercise picker ──────────────────────────────────────────────────────────

class _ExercisePickerSheet extends StatefulWidget {
  const _ExercisePickerSheet();

  @override
  State<_ExercisePickerSheet> createState() => _ExercisePickerSheetState();
}

class _ExercisePickerSheetState extends State<_ExercisePickerSheet> {
  Equipment? _filter; // null = All
  Difficulty? _difficultyFilter;
  FitnessGoal? _goalFilter;

  static String _muscleName(MuscleGroup g) {
    switch (g) {
      case MuscleGroup.chest:
        return 'Chest';
      case MuscleGroup.back:
        return 'Back';
      case MuscleGroup.shoulders:
        return 'Shoulders';
      case MuscleGroup.biceps:
        return 'Biceps';
      case MuscleGroup.triceps:
        return 'Triceps';
      case MuscleGroup.forearms:
        return 'Forearms';
      case MuscleGroup.core:
        return 'Core';
      case MuscleGroup.quads:
        return 'Quads';
      case MuscleGroup.hamstrings:
        return 'Hamstrings';
      case MuscleGroup.glutes:
        return 'Glutes';
      case MuscleGroup.calves:
        return 'Calves';
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final filtered = exerciseLibrary.where((e) {
      if (_filter != null && e.equipment != _filter) return false;
      if (_difficultyFilter != null && e.difficulty != _difficultyFilter) return false;
      if (_goalFilter != null && !e.goals.contains(_goalFilter)) return false;
      return true;
    }).toList();

    // Group the filtered library by first primary muscle, in enum order.
    final groups = <MuscleGroup, List<Exercise>>{};
    for (final e in filtered) {
      groups.putIfAbsent(e.primaryMuscles.first, () => []).add(e);
    }

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('Add exercise', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          Column(
            children: [
              _FilterDropdown<Equipment>(
                label: 'Equipment',
                value: _filter,
                valueLabel: _filter?.label,
                options: Equipment.values,
                optionLabel: (e) => e.label,
                onChanged: (v) => setState(() => _filter = v),
              ),
              const SizedBox(height: 8),
              _FilterDropdown<Difficulty>(
                label: 'Difficulty',
                value: _difficultyFilter,
                valueLabel: _difficultyFilter?.label,
                options: Difficulty.values,
                optionLabel: (d) => d.label,
                onChanged: (v) => setState(() => _difficultyFilter = v),
              ),
              const SizedBox(height: 8),
              _FilterDropdown<FitnessGoal>(
                label: 'Goal',
                value: _goalFilter,
                valueLabel: _goalFilter?.label,
                options: FitnessGoal.values,
                optionLabel: (g) => g.label,
                onChanged: (v) => setState(() => _goalFilter = v),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (groups.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Text('No exercises for this equipment yet.',
                  style: TextStyle(color: c.muted)),
            ),
          for (final entry in groups.entries) ...[
            Text(_muscleName(entry.key).toUpperCase(),
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(letterSpacing: 1.0)),
            const SizedBox(height: 8),
            ...entry.value.map((e) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(e.name,
                        style: Theme.of(context).textTheme.titleMedium),
                    subtitle: Text('${e.equipment.label} · ${e.difficulty.label}',
                        style: TextStyle(color: c.muted, fontSize: 12)),
                    trailing: Icon(Icons.chevron_right,
                        color: context.colors.borderStrong),
                    onTap: () => Navigator.pop(context, e),
                  ),
                )),
            const SizedBox(height: 8),
          ],
        ],
      ),
    );
  }
}

/// Compact filter button: shows the current selection (or "All") and pops
/// up a menu of options on tap. Three of these (Equipment, Difficulty,
/// Goal) replace what used to be three separate rows of chips.
class _FilterDropdown<T> extends StatelessWidget {
  final String label;
  final T? value;
  final String? valueLabel;
  final List<T> options;
  final String Function(T) optionLabel;
  final ValueChanged<T?> onChanged;

  const _FilterDropdown({
    required this.label,
    required this.value,
    required this.valueLabel,
    required this.options,
    required this.optionLabel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isSet = value != null;
    return PopupMenuButton<T?>(
      onSelected: onChanged,
      itemBuilder: (context) => [
        PopupMenuItem<T?>(value: null, child: Text('All $label')),
        for (final o in options)
          PopupMenuItem<T?>(value: o, child: Text(optionLabel(o))),
      ],
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSet ? c.accent : c.card,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isSet ? c.accent : c.border),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                isSet ? '$label: $valueLabel' : label,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isSet ? c.onAccent : c.muted,
                ),
              ),
            ),
            Icon(Icons.arrow_drop_down,
                size: 20, color: isSet ? c.onAccent : c.muted),
          ],
        ),
      ),
    );
  }
}

// ─── Finisher editor ──────────────────────────────────────────────────────────

class _FinisherEditorSheet extends StatefulWidget {
  final Finisher? existing;
  const _FinisherEditorSheet({this.existing});

  @override
  State<_FinisherEditorSheet> createState() => _FinisherEditorSheetState();
}

class _FinisherEditorSheetState extends State<_FinisherEditorSheet> {
  late final TextEditingController _nameCtrl;
  late final TextEditingController _roundsCtrl;
  late final TextEditingController _workCtrl;
  late final TextEditingController _restCtrl;
  late List<Exercise> _exercises;

  @override
  void initState() {
    super.initState();
    final f = widget.existing;
    _nameCtrl = TextEditingController(text: f?.name ?? 'Finisher');
    _roundsCtrl = TextEditingController(text: '${f?.rounds ?? 3}');
    _workCtrl = TextEditingController(text: '${f?.workSeconds ?? 40}');
    _restCtrl = TextEditingController(text: '${f?.restSeconds ?? 20}');
    _exercises = [...?f?.exercises];
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _roundsCtrl.dispose();
    _workCtrl.dispose();
    _restCtrl.dispose();
    super.dispose();
  }

  Future<void> _addExercise() async {
    final picked = await showModalBottomSheet<Exercise>(
      context: context,
      backgroundColor: context.colors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const _ExercisePickerSheet(),
    );
    if (picked != null) {
      setState(() => _exercises.add(picked));
    }
  }

  void _save() {
    if (_exercises.isEmpty) return;
    Navigator.pop(
      context,
      Finisher(
        name: _nameCtrl.text.trim().isEmpty ? 'Finisher' : _nameCtrl.text.trim(),
        exercises: _exercises,
        rounds: (int.tryParse(_roundsCtrl.text) ?? 3).clamp(1, 20),
        workSeconds: (int.tryParse(_workCtrl.text) ?? 40).clamp(5, 600),
        restSeconds: (int.tryParse(_restCtrl.text) ?? 20).clamp(0, 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 24,
          right: 24,
          top: 24,
          bottom: MediaQuery.of(context).viewInsets.bottom + 24,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Finisher', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(
                'A short circuit at the end of the workout — pick a few '
                'exercises, then set rounds and work/rest per station.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _NumberField(
                      label: 'Rounds', controller: _roundsCtrl, onChanged: (_) {}),
                  const SizedBox(width: 8),
                  _NumberField(
                      label: 'Work (sec)', controller: _workCtrl, onChanged: (_) {}),
                  const SizedBox(width: 8),
                  _NumberField(
                      label: 'Rest (sec)', controller: _restCtrl, onChanged: (_) {}),
                ],
              ),
              const SizedBox(height: 16),
              Text('EXERCISES',
                  style: Theme.of(context)
                      .textTheme
                      .labelSmall
                      ?.copyWith(letterSpacing: 1.0)),
              const SizedBox(height: 8),
              if (_exercises.isEmpty)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text('No exercises yet — add at least one.',
                      style: Theme.of(context).textTheme.bodyMedium),
                ),
              for (var i = 0; i < _exercises.length; i++)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(_exercises[i].name,
                        style: Theme.of(context).textTheme.titleMedium),
                    trailing: IconButton(
                      icon: Icon(Icons.delete_outline, size: 18, color: c.muted),
                      tooltip: 'Remove',
                      onPressed: () => setState(() => _exercises.removeAt(i)),
                    ),
                  ),
                ),
              OutlinedButton.icon(
                onPressed: _addExercise,
                icon: Icon(Icons.add, size: 18, color: c.ink),
                label: Text('Add Exercise', style: TextStyle(color: c.ink)),
                style: OutlinedButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: BorderSide(color: c.border),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _exercises.isEmpty ? null : _save,
                      child: const Text('Save'),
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
