class WorkoutSession {
  final String id;
  final String programId;
  final String workoutDayId;
  final DateTime date;
  final List<SetLog> sets;
  final List<RestLog> rests;
  bool isComplete;

  /// Wall-clock elapsed time from session start to completion, in seconds.
  /// 0 for sessions logged before this field existed.
  int durationSeconds;

  /// Optional personal note attached when sharing, editable any time after.
  String? note;

  WorkoutSession({
    required this.id,
    required this.programId,
    required this.workoutDayId,
    required this.date,
    this.sets = const [],
    this.rests = const [],
    this.isComplete = false,
    this.durationSeconds = 0,
    this.note,
  });

  // Average rest per exercise across all sets in this session
  Map<String, Duration> get averageRestPerExercise {
    final Map<String, List<int>> restsByExercise = {};
    for (final r in rests) {
      restsByExercise.putIfAbsent(r.exerciseId, () => []).add(r.restSeconds);
    }
    return restsByExercise.map((exerciseId, seconds) {
      final avg = seconds.reduce((a, b) => a + b) ~/ seconds.length;
      return MapEntry(exerciseId, Duration(seconds: avg));
    });
  }
}

class SetLog {
  final String id;
  final String exerciseId;
  final int setNumber;
  final double weight;
  final int reps;
  final String? notes;
  final DateTime completedAt;

  /// Rate of Perceived Exertion, 6-10. Null if not logged for this set.
  final int? rpe;

  const SetLog({
    required this.id,
    required this.exerciseId,
    required this.setNumber,
    required this.weight,
    required this.reps,
    this.notes,
    required this.completedAt,
    this.rpe,
  });
}

class RestLog {
  final String exerciseId;
  final int setNumber;
  final int restSeconds;

  const RestLog({
    required this.exerciseId,
    required this.setNumber,
    required this.restSeconds,
  });
}
