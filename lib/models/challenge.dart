enum ChallengeType { weekend, day30, day60, day75, day90, custom }

extension ChallengeTypeLabel on ChallengeType {
  String get label {
    switch (this) {
      case ChallengeType.weekend:
        return 'Weekend Challenge';
      case ChallengeType.day30:
        return '30 Day Challenge';
      case ChallengeType.day60:
        return '60 Day Challenge';
      case ChallengeType.day75:
        return '75 Day Challenge';
      case ChallengeType.day90:
        return '90 Day Challenge';
      case ChallengeType.custom:
        return 'Custom Challenge';
    }
  }

  /// Default challenge length in days (the user picks their own for custom).
  int get defaultDays {
    switch (this) {
      case ChallengeType.weekend:
        return 3;
      case ChallengeType.day30:
        return 30;
      case ChallengeType.day60:
        return 60;
      case ChallengeType.day75:
        return 75;
      case ChallengeType.day90:
        return 90;
      case ChallengeType.custom:
        return 30;
    }
  }

  List<String> get defaultChecklist {
    switch (this) {
      case ChallengeType.weekend:
        return const [
          'Complete 2 workouts',
          'Drink water',
          'Hit protein goal',
          'Stretch or recover',
          'Sleep 7+ hours',
          'Post proof or reflection',
        ];
      case ChallengeType.day30:
      case ChallengeType.day60:
      case ChallengeType.day75:
      case ChallengeType.day90:
      case ChallengeType.custom:
        return const [
          'Workout completed',
          'Water goal completed',
          'Protein goal completed',
          'Recovery completed',
          'Steps/cardio completed',
          'Daily reflection completed',
        ];
    }
  }
}

class ChallengeDayLog {
  final Set<String> checkedItems;
  final String? reflection;

  const ChallengeDayLog({this.checkedItems = const {}, this.reflection});

  ChallengeDayLog copyWith({Set<String>? checkedItems, String? reflection}) {
    return ChallengeDayLog(
      checkedItems: checkedItems ?? this.checkedItems,
      reflection: reflection ?? this.reflection,
    );
  }

  Map<String, dynamic> toJson() => {
        'checkedItems': checkedItems.toList(),
        'reflection': reflection,
      };

  factory ChallengeDayLog.fromJson(Map<String, dynamic> json) {
    return ChallengeDayLog(
      checkedItems: ((json['checkedItems'] as List?) ?? []).cast<String>().toSet(),
      reflection: json['reflection'] as String?,
    );
  }
}

class Challenge {
  final String id;
  final ChallengeType type;
  final String name;
  final DateTime startDate;
  final DateTime endDate;
  final List<String> checklistItems;

  /// Keyed by 'yyyy-MM-dd'.
  final Map<String, ChallengeDayLog> dailyLogs;

  const Challenge({
    required this.id,
    required this.type,
    required this.name,
    required this.startDate,
    required this.endDate,
    required this.checklistItems,
    this.dailyLogs = const {},
  });

  static String dayKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  int get totalDays => endDate.difference(startDate).inDays + 1;

  bool get isComplete => DateTime.now().isAfter(endDate);

  int get daysElapsed {
    final today = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    final start = DateTime(startDate.year, startDate.month, startDate.day);
    final elapsed = today.difference(start).inDays + 1;
    return elapsed.clamp(0, totalDays);
  }

  /// Fraction of all possible checklist items (across all elapsed days)
  /// that have actually been checked off.
  double get progressPercent {
    final elapsed = daysElapsed;
    if (elapsed <= 0 || checklistItems.isEmpty) return 0;
    final possible = elapsed * checklistItems.length;
    var checked = 0;
    var cursor = startDate;
    for (var i = 0; i < elapsed; i++) {
      final log = dailyLogs[dayKey(cursor)];
      if (log != null) checked += log.checkedItems.length;
      cursor = cursor.add(const Duration(days: 1));
    }
    return possible == 0 ? 0 : (checked / possible).clamp(0, 1);
  }

  /// Consecutive days (counting back from today) where every checklist
  /// item was checked off. Mirrors [DatabaseService.getWorkoutStreak]: an
  /// in-progress today doesn't zero the streak as long as yesterday was
  /// fully checked off.
  int get streak {
    bool isFullyChecked(DateTime day) {
      final log = dailyLogs[dayKey(day)];
      return log != null && log.checkedItems.length >= checklistItems.length;
    }

    final start = DateTime(startDate.year, startDate.month, startDate.day);
    var cursor = DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    if (!isFullyChecked(cursor)) {
      cursor = cursor.subtract(const Duration(days: 1));
    }

    var streak = 0;
    while (!cursor.isBefore(start) && isFullyChecked(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  ChallengeDayLog logFor(DateTime date) => dailyLogs[dayKey(date)] ?? const ChallengeDayLog();

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'name': name,
        'startDate': startDate.toIso8601String(),
        'endDate': endDate.toIso8601String(),
        'checklistItems': checklistItems,
        'dailyLogs': dailyLogs.map((k, v) => MapEntry(k, v.toJson())),
      };

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      id: json['id'] as String,
      type: ChallengeType.values.firstWhere((t) => t.name == json['type'],
          orElse: () => ChallengeType.custom),
      name: json['name'] as String,
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: DateTime.parse(json['endDate'] as String),
      checklistItems: (json['checklistItems'] as List).cast<String>(),
      dailyLogs: (json['dailyLogs'] as Map<String, dynamic>).map(
          (k, v) => MapEntry(k, ChallengeDayLog.fromJson(v as Map<String, dynamic>))),
    );
  }
}
