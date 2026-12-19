import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/exercise.dart';
import '../models/program.dart';
import '../models/workout_session.dart';
import '../providers/profile_provider.dart';
import '../providers/workout_provider.dart';
import '../services/database_service.dart';
import '../theme/app_colors.dart';
import '../utils/progression.dart';
import '../widgets/muscle_diagram.dart';

/// Drill-down for a single planned exercise: a front/side/back viewer,
/// primary/secondary muscles, how-to steps, exercise details, a muscles-
/// worked diagram, target tags, and the workout prescription (sets, reps,
/// weight, rest).
class ExerciseDetailScreen extends StatelessWidget {
  final PlannedExercise planned;

  const ExerciseDetailScreen({super.key, required this.planned});

  static String _fmtRest(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    if (m == 0) return '${s}s';
    return s == 0 ? '$m min' : '$m:${s.toString().padLeft(2, '0')}';
  }

  /// Splits the flowing instructions paragraph into numbered steps —
  /// most were already authored as sequential action sentences.
  static List<String> _steps(String instructions) => instructions
      .split(RegExp(r'(?<=[.!?])\s+'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final exercise = planned.exercise;
    final unit = context.watch<WorkoutProvider>().weightUnit;
    final unitLabel = unit == WeightUnit.kg ? 'kg' : 'lbs';

    String? weightText;
    final lbs = planned.targetWeightLbs;
    if (lbs != null) {
      final v = unit == WeightUnit.kg ? lbs / 2.20462 : lbs;
      weightText = '${v.toStringAsFixed(v % 1 == 0 ? 0 : 1)} $unitLabel';
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: c.ink),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        children: [
          Text(exercise.name, style: Theme.of(context).textTheme.displaySmall),
          if (exercise.primaryMuscles.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              exercise.primaryMuscles.map((g) => g.label).join(' · '),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(color: c.accent),
            ),
          ],
          const SizedBox(height: 16),

          _ViewerTabs(exercise: exercise),
          const SizedBox(height: 12),

          if (exercise.primaryMuscles.isNotEmpty ||
              exercise.secondaryMuscles.isNotEmpty ||
              exercise.stabilizerMuscles.isNotEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _MuscleLegendColumn(
                        label: 'PRIMARY MUSCLE',
                        dotColor: c.muscleHighlight,
                        text: exercise.primaryMuscles.map((g) => g.label).join(', '),
                      ),
                    ),
                    if (exercise.secondaryMuscles.isNotEmpty)
                      Expanded(
                        child: _MuscleLegendColumn(
                          label: 'SECONDARY MUSCLES',
                          dotColor: c.muscleHighlight.withValues(alpha: 0.65),
                          text: exercise.secondaryMuscles.map((g) => g.label).join(', '),
                        ),
                      ),
                    if (exercise.stabilizerMuscles.isNotEmpty)
                      Expanded(
                        child: _MuscleLegendColumn(
                          label: 'SUPPORTING MUSCLES',
                          dotColor: c.muscleHighlight.withValues(alpha: 0.35),
                          text: exercise.stabilizerMuscles.map((g) => g.label).join(', '),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),

          FutureBuilder<List<WorkoutSession>>(
            future: DatabaseService.instance.getCompletedSessions(),
            builder: (context, snapshot) {
              final sessions = snapshot.data;
              if (sessions == null) return const SizedBox.shrink();
              final suggestion = computeProgression(
                exerciseId: exercise.id,
                plannedReps: planned.reps,
                allSessions: sessions,
              );
              if (suggestion.type == ProgressionType.maintain) {
                return const SizedBox.shrink();
              }
              return Column(
                children: [
                  _ProgressionCard(suggestion: suggestion, unit: unit),
                  const SizedBox(height: 12),
                ],
              );
            },
          ),

          if (exercise.instructions != null) ...[
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'HOW TO PERFORM',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                    ),
                    const SizedBox(height: 12),
                    for (final (i, step) in _steps(exercise.instructions!).indexed)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _StepNumber(number: i + 1),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(step,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.4)),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DETAILS',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 12),
                  _DetailRow(icon: Icons.fitness_center, label: 'Equipment', value: exercise.equipment.label),
                  _DetailRow(icon: Icons.bar_chart, label: 'Level', value: exercise.difficulty.label),
                  if (exercise.movementType != null)
                    _DetailRow(icon: Icons.center_focus_strong_outlined, label: 'Type', value: exercise.movementType!),
                  if (exercise.mechanic != null)
                    _DetailRow(icon: Icons.settings_outlined, label: 'Mechanic', value: exercise.mechanic!),
                  if (exercise.force != null)
                    _DetailRow(icon: Icons.arrow_outward, label: 'Force', value: exercise.force!, isLast: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          Text(
            'MUSCLES WORKED',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
          ),
          const SizedBox(height: 8),
          MuscleDiagramCard(
            primaryMuscles: exercise.primaryMuscles,
            secondaryMuscles: exercise.secondaryMuscles,
            stabilizerMuscles: exercise.stabilizerMuscles,
          ),
          const SizedBox(height: 12),

          if (exercise.goals.isNotEmpty) ...[
            Text(
              'TARGETS',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: exercise.goals.map((g) => _TargetChip(label: g.label)).toList(),
            ),
            const SizedBox(height: 12),
          ],

          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WORKOUT PRESCRIPTION',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _Stat(label: 'Sets', value: '${planned.sets}'),
                      _Stat(label: 'Reps', value: '${planned.reps}'),
                      _Stat(label: 'Weight', value: weightText ?? '—'),
                      _Stat(
                        label: 'Rest',
                        value: planned.restSeconds != null ? _fmtRest(planned.restSeconds!) : '—',
                      ),
                      if (planned.tempo != null) _Stat(label: 'Tempo', value: planned.tempo!),
                    ],
                  ),
                  if (planned.notes != null) ...[
                    const SizedBox(height: 16),
                    Text(
                      planned.notes!,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontStyle: FontStyle.italic,
                        color: c.faint,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Front/Back viewer. Front shows the animated demo when the exercise has
/// a [MovementPattern]; otherwise both tabs fall back to the static
/// muscle diagram.
class _ViewerTabs extends StatefulWidget {
  final Exercise exercise;
  const _ViewerTabs({required this.exercise});

  @override
  State<_ViewerTabs> createState() => _ViewerTabsState();
}

class _ViewerTabsState extends State<_ViewerTabs> {
  // 0 = front, 1 = back.
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final exercise = widget.exercise;
    final gender = context.watch<ProfileProvider>().profile.gender;

    final frontContent = Padding(
      padding: const EdgeInsets.all(16),
      child: MuscleDiagram(
        primaryMuscles: exercise.primaryMuscles,
        secondaryMuscles: exercise.secondaryMuscles,
        stabilizerMuscles: exercise.stabilizerMuscles,
        side: DiagramSide.front,
        gender: gender,
      ),
    );
    final backContent = Padding(
      padding: const EdgeInsets.all(16),
      child: MuscleDiagram(
        primaryMuscles: exercise.primaryMuscles,
        secondaryMuscles: exercise.secondaryMuscles,
        stabilizerMuscles: exercise.stabilizerMuscles,
        side: DiagramSide.back,
        gender: gender,
      ),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ViewTabBtn(
                  label: 'Front',
                  active: _index == 0,
                  onTap: () => setState(() => _index = 0),
                ),
                _ViewTabBtn(
                  label: 'Back',
                  active: _index == 1,
                  onTap: () => setState(() => _index = 1),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: c.border),
                borderRadius: BorderRadius.circular(12),
              ),
              // IndexedStack keeps both tabs mounted — switching tabs just
              // changes visibility, so the animation never restarts and
              // the card never resizes (it's sized to the taller child,
              // which stays constant regardless of active tab).
              child: IndexedStack(
                index: _index,
                alignment: Alignment.topCenter,
                children: [frontContent, backContent],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ViewTabBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _ViewTabBtn({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: active ? c.fill : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: active ? c.accent : Colors.transparent),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              fontWeight: active ? FontWeight.w600 : FontWeight.w400,
              color: active ? c.accent : c.muted,
            ),
          ),
        ),
      ),
    );
  }
}

class _MuscleLegendColumn extends StatelessWidget {
  final String label;
  final Color dotColor;
  final String text;
  const _MuscleLegendColumn({required this.label, required this.dotColor, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
            Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 0.6)),
          ],
        ),
        const SizedBox(height: 4),
        Text(text, style: Theme.of(context).textTheme.bodyMedium),
      ],
    );
  }
}

class _StepNumber extends StatelessWidget {
  final int number;
  const _StepNumber({required this.number});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: c.accent)),
      child: Center(
        child: Text('$number',
            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: c.accent)),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final bool isLast;
  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
      child: Row(
        children: [
          Icon(icon, size: 18, color: c.muted),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: Theme.of(context).textTheme.bodyMedium)),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}

class _TargetChip extends StatelessWidget {
  final String label;
  const _TargetChip({required this.label});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: c.fill,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(label,
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: c.ink)),
    );
  }
}

/// Advisory only — surfaces a session-count-based progression suggestion
/// without changing the program; the user still adjusts weight themselves.
class _ProgressionCard extends StatelessWidget {
  final ProgressionSuggestion suggestion;
  final WeightUnit unit;
  const _ProgressionCard({required this.suggestion, required this.unit});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final lbs = suggestion.suggestedWeightLbs;
    final unitLabel = unit == WeightUnit.kg ? 'kg' : 'lbs';
    String? weightText;
    if (lbs != null) {
      final v = unit == WeightUnit.kg ? lbs / 2.20462 : lbs;
      weightText = '${v.toStringAsFixed(v % 1 == 0 ? 0 : 1)} $unitLabel';
    }

    final (icon, label) = switch (suggestion.type) {
      ProgressionType.increase => (Icons.trending_up, 'Progress'),
      ProgressionType.deload => (Icons.spa_outlined, 'Deload'),
      ProgressionType.decrease => (Icons.trending_down, 'Back Off'),
      ProgressionType.maintain => (Icons.check, 'Maintain'),
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 20, color: c.accent),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    weightText == null ? label : '$label · $weightText',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 2),
                  Text(suggestion.reason,
                      style: Theme.of(context).textTheme.bodyMedium),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;

  const _Stat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.labelSmall),
          const SizedBox(height: 4),
          Text(value, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
