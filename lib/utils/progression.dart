import '../models/workout_session.dart';

enum ProgressionType { increase, deload, decrease, maintain }

/// A weight-progression suggestion for one exercise, derived from its
/// logged history. [suggestedWeightLbs] is null for [ProgressionType.maintain].
class ProgressionSuggestion {
  final ProgressionType type;
  final double? suggestedWeightLbs;
  final String reason;

  const ProgressionSuggestion({
    required this.type,
    this.suggestedWeightLbs,
    required this.reason,
  });
}

double _roundToHalf(double lbs) => (lbs * 2).round() / 2;

/// Session-count-based progression (not calendar-based, so skipped days
/// never throw it off): deload every 6th time this exercise is performed,
/// suggest a decrease after missing target reps in 2 of the last 3
/// sessions, otherwise suggest an increase after hitting target reps for
/// 2 sessions in a row.
ProgressionSuggestion computeProgression({
  required String exerciseId,
  required int plannedReps,
  required List<WorkoutSession> allSessions,
}) {
  // Most-recent-first list of this exercise's sets from each session it
  // appears in (allSessions is already sorted date DESC).
  final relevant = <List<SetLog>>[];
  for (final s in allSessions) {
    final sets = s.sets.where((set) => set.exerciseId == exerciseId).toList();
    if (sets.isNotEmpty) relevant.add(sets);
  }
  if (relevant.isEmpty) {
    return const ProgressionSuggestion(
      type: ProgressionType.maintain,
      reason: 'No history yet for this exercise.',
    );
  }

  bool hitTarget(List<SetLog> sets) => sets.every((s) => s.reps >= plannedReps);

  final sessionCount = relevant.length;
  final lastWeight =
      relevant.first.map((s) => s.weight).reduce((a, b) => a > b ? a : b);

  if (sessionCount % 6 == 0) {
    return ProgressionSuggestion(
      type: ProgressionType.deload,
      suggestedWeightLbs: _roundToHalf(lastWeight * 0.8),
      reason: 'Deload — this is your 6th logged session on this exercise. '
          'Go lighter today to recover.',
    );
  }

  final last3 = relevant.take(3).toList();
  final missedCount = last3.where((sets) => !hitTarget(sets)).length;
  if (last3.length == 3 && missedCount >= 2) {
    return ProgressionSuggestion(
      type: ProgressionType.decrease,
      suggestedWeightLbs: _roundToHalf(lastWeight * 0.9),
      reason: "You've missed target reps in $missedCount of your last 3 "
          'sessions — try a lighter weight.',
    );
  }

  final last2 = relevant.take(2).toList();
  if (last2.length >= 2 && last2.every(hitTarget)) {
    return ProgressionSuggestion(
      type: ProgressionType.increase,
      suggestedWeightLbs: _roundToHalf(lastWeight + 5),
      reason: 'You hit target reps for 2 sessions in a row — time to add weight.',
    );
  }

  return const ProgressionSuggestion(
    type: ProgressionType.maintain,
    reason: 'Keep training at your current weight.',
  );
}
