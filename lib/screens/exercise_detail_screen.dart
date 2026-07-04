import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/exercise.dart';
import '../models/program.dart';
import '../providers/workout_provider.dart';
import '../theme/app_colors.dart';
import '../utils/launch_video.dart';
import '../widgets/muscle_diagram.dart';

/// Drill-down for a single planned exercise: prescription (sets, reps,
/// weight, rest), notes, target muscles, and how-to instructions.
class ExerciseDetailScreen extends StatelessWidget {
  final PlannedExercise planned;

  const ExerciseDetailScreen({super.key, required this.planned});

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

  static String _fmtRest(int seconds) {
    final m = seconds ~/ 60;
    final s = seconds % 60;
    if (m == 0) return '${s}s';
    return s == 0 ? '$m min' : '$m:${s.toString().padLeft(2, '0')}';
  }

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
        title: Text(
          exercise.name,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _DemoCard(exercise: exercise),
          const SizedBox(height: 12),

          // Prescription
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'WORKOUT DETAILS',
                    style: Theme.of(
                      context,
                    ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      _Stat(label: 'Sets', value: '${planned.sets}'),
                      _Stat(label: 'Reps', value: '${planned.reps}'),
                      _Stat(label: 'Weight', value: weightText ?? '—'),
                      _Stat(
                        label: 'Rest',
                        value: planned.restSeconds != null
                            ? _fmtRest(planned.restSeconds!)
                            : '—',
                      ),
                      if (planned.tempo != null)
                        _Stat(label: 'Tempo', value: planned.tempo!),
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
          const SizedBox(height: 12),

          // Muscles
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'MUSCLES',
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                      ),
                      _EquipmentBadge(equipment: exercise.equipment),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    exercise.primaryMuscles.map(_muscleName).join(', '),
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  if (exercise.secondaryMuscles.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      'Also: ${exercise.secondaryMuscles.map(_muscleName).join(', ')}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          MuscleDiagramCard(
            primaryMuscles: exercise.primaryMuscles,
            secondaryMuscles: exercise.secondaryMuscles,
          ),
          const SizedBox(height: 12),

          // Instructions
          if (exercise.instructions != null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'HOW TO',
                      style: Theme.of(
                        context,
                      ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      exercise.instructions!,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Video always shows (falls back to a YouTube search when no specific
/// [Exercise.videoUrl] is curated yet); quick-clip/angle rows only show
/// when that media has been curated for this exercise.
class _DemoCard extends StatelessWidget {
  final Exercise exercise;
  const _DemoCard({required this.exercise});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'DEMO',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            _DemoLink(
              icon: Icons.play_circle_outline,
              label: 'Watch demo video',
              url: exercise.videoSearchUrl,
            ),
            if (exercise.animationUrl != null)
              _DemoLink(
                icon: Icons.loop,
                label: 'Quick movement clip',
                url: exercise.animationUrl!,
              ),
            if (exercise.frontViewUrl != null)
              _DemoLink(
                icon: Icons.visibility_outlined,
                label: 'Front view',
                url: exercise.frontViewUrl!,
              ),
            if (exercise.sideViewUrl != null)
              _DemoLink(
                icon: Icons.visibility_outlined,
                label: 'Side view',
                url: exercise.sideViewUrl!,
              ),
          ],
        ),
      ),
    );
  }
}

class _DemoLink extends StatelessWidget {
  final IconData icon;
  final String label;
  final String url;
  const _DemoLink({required this.icon, required this.label, required this.url});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => launchVideoUrl(context, url),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, size: 18, color: c.accent),
            const SizedBox(width: 10),
            Expanded(
              child: Text(label, style: Theme.of(context).textTheme.bodyMedium),
            ),
            Icon(Icons.chevron_right, size: 18, color: c.borderStrong),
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

class _EquipmentBadge extends StatelessWidget {
  final Equipment equipment;
  const _EquipmentBadge({required this.equipment});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.fill,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        equipment.label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: c.muted,
        ),
      ),
    );
  }
}
