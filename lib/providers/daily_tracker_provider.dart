import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

String _todayKey() {
  final now = DateTime.now();
  return '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
}

/// Tracks today's water intake, protein intake, calorie intake, and
/// recovery check-in. Each value is keyed by calendar date in
/// shared_preferences, so it naturally resets at midnight without any
/// cleanup logic.
class DailyTrackerProvider extends ChangeNotifier {
  static const _waterGoalKey = 'water_goal_cups';
  static const _proteinGoalKey = 'protein_goal_g';
  static const _caloriesGoalKey = 'calories_goal_kcal';

  int _waterCups = 0;
  int _proteinGrams = 0;
  int _caloriesKcal = 0;
  int waterGoalCups = 8;
  int proteinGoalGrams = 150;
  int caloriesGoalKcal = 2000;

  RecoveryCheckIn? _recovery;

  /// Today's completed recovery actions: action name -> minutes actually
  /// spent, or null if marked done without logging a specific duration.
  final Map<String, int?> _actionsDone = {};

  int get waterCups => _waterCups;
  int get proteinGrams => _proteinGrams;
  int get caloriesKcal => _caloriesKcal;
  RecoveryCheckIn? get recovery => _recovery;
  Map<String, int?> get actionsDone => Map.unmodifiable(_actionsDone);

  DailyTrackerProvider() {
    _load();
  }

  static String _actionKey(String action) =>
      action.toLowerCase().replaceAll(' ', '_');

  /// Marks [action] as done today, with an optional logged duration in
  /// minutes. Pass `done: false` to un-mark it.
  Future<void> logAction(
    String action, {
    bool done = true,
    int? minutes,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final day = _todayKey();
    final key = _actionKey(action);
    if (done) {
      _actionsDone[action] = minutes;
      await prefs.setBool('recovery_done_${key}_$day', true);
      if (minutes != null) {
        await prefs.setInt('recovery_done_min_${key}_$day', minutes);
      } else {
        await prefs.remove('recovery_done_min_${key}_$day');
      }
    } else {
      _actionsDone.remove(action);
      await prefs.remove('recovery_done_${key}_$day');
      await prefs.remove('recovery_done_min_${key}_$day');
    }
    notifyListeners();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final day = _todayKey();
    _waterCups = prefs.getInt('water_$day') ?? 0;
    _proteinGrams = prefs.getInt('protein_$day') ?? 0;
    _caloriesKcal = prefs.getInt('calories_$day') ?? 0;
    waterGoalCups = prefs.getInt(_waterGoalKey) ?? 8;
    proteinGoalGrams = prefs.getInt(_proteinGoalKey) ?? 150;
    caloriesGoalKcal = prefs.getInt(_caloriesGoalKey) ?? 2000;

    final sleep = prefs.getDouble('recovery_sleep_$day');
    final energy = prefs.getInt('recovery_energy_$day');
    final soreness = prefs.getInt('recovery_soreness_$day');
    final stress = prefs.getInt('recovery_stress_$day');
    final mood = prefs.getInt('recovery_mood_$day');
    final intensity = prefs.getInt('recovery_intensity_$day');
    if (energy != null && soreness != null && stress != null && mood != null) {
      _recovery = RecoveryCheckIn(
        sleepHours: sleep ?? 7,
        energy: energy,
        soreness: soreness,
        stress: stress,
        mood: mood,
        workoutIntensity: intensity ?? 3,
        waterCompleted: prefs.getBool('recovery_water_$day') ?? false,
        proteinCompleted: prefs.getBool('recovery_protein_$day') ?? false,
      );
    }

    _actionsDone.clear();
    for (final action in recoveryActionDurations.keys) {
      final key = _actionKey(action);
      if (prefs.getBool('recovery_done_${key}_$day') ?? false) {
        _actionsDone[action] = prefs.getInt('recovery_done_min_${key}_$day');
      }
    }
    notifyListeners();
  }

  Future<void> addWater(int deltaCups) async {
    _waterCups = (_waterCups + deltaCups).clamp(0, 99);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('water_${_todayKey()}', _waterCups);
  }

  Future<void> addProtein(int deltaGrams) async {
    _proteinGrams = (_proteinGrams + deltaGrams).clamp(0, 999);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('protein_${_todayKey()}', _proteinGrams);
  }

  Future<void> addCalories(int deltaKcal) async {
    _caloriesKcal = (_caloriesKcal + deltaKcal).clamp(0, 9999);
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('calories_${_todayKey()}', _caloriesKcal);
  }

  Future<void> setGoals({int? waterCups, int? proteinGrams, int? caloriesKcal}) async {
    final prefs = await SharedPreferences.getInstance();
    if (waterCups != null) {
      waterGoalCups = waterCups;
      await prefs.setInt(_waterGoalKey, waterCups);
    }
    if (proteinGrams != null) {
      proteinGoalGrams = proteinGrams;
      await prefs.setInt(_proteinGoalKey, proteinGrams);
    }
    if (caloriesKcal != null) {
      caloriesGoalKcal = caloriesKcal;
      await prefs.setInt(_caloriesGoalKey, caloriesKcal);
    }
    notifyListeners();
  }

  Future<void> logRecovery(RecoveryCheckIn checkIn) async {
    _recovery = checkIn;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    final day = _todayKey();
    await prefs.setDouble('recovery_sleep_$day', checkIn.sleepHours);
    await prefs.setInt('recovery_energy_$day', checkIn.energy);
    await prefs.setInt('recovery_soreness_$day', checkIn.soreness);
    await prefs.setInt('recovery_stress_$day', checkIn.stress);
    await prefs.setInt('recovery_mood_$day', checkIn.mood);
    await prefs.setInt('recovery_intensity_$day', checkIn.workoutIntensity);
    await prefs.setBool('recovery_water_$day', checkIn.waterCompleted);
    await prefs.setBool('recovery_protein_$day', checkIn.proteinCompleted);
  }

  /// Today's water/protein completion so far, used to pre-fill the
  /// recovery check-in without making the user re-enter it.
  bool get waterGoalMet => _waterCups >= waterGoalCups;
  bool get proteinGoalMet => _proteinGrams >= proteinGoalGrams;
}

enum WorkoutReadiness { pushHard, normal, swapToMobility }

/// A single day's recovery inputs and the derived 0-100 score.
class RecoveryCheckIn {
  final double sleepHours;
  final int energy; // 1-5
  final int soreness; // 1-5 (1 = very sore, 5 = fresh)
  final int stress; // 1-5 (1 = very stressed, 5 = calm)
  final int mood; // 1-5
  final int workoutIntensity; // 1-5 (1 = rest/easy, 5 = max effort)
  final bool waterCompleted;
  final bool proteinCompleted;

  const RecoveryCheckIn({
    required this.sleepHours,
    required this.energy,
    required this.soreness,
    required this.stress,
    required this.mood,
    this.workoutIntensity = 3,
    this.waterCompleted = false,
    this.proteinCompleted = false,
  });

  /// Sleep: up to 30 points (8h+ = full). The four 1-5 ratings: up to 40.
  /// Workout intensity: up to 15 (lower recent intensity = more recovered).
  /// Water/protein goals hit: up to 15 (7.5 each) — nutrition supports
  /// recovery too.
  int get score {
    final sleepScore = (sleepHours / 8.0 * 30).clamp(0, 30);
    final ratingScore = (energy + soreness + stress + mood) / 20.0 * 40;
    final intensityScore = (5 - workoutIntensity) / 4.0 * 15;
    final nutritionScore =
        (waterCompleted ? 7.5 : 0) + (proteinCompleted ? 7.5 : 0);
    return (sleepScore + ratingScore + intensityScore + nutritionScore)
        .round()
        .clamp(0, 100);
  }

  String get label {
    final s = score;
    if (s >= 80) return 'Fully Recovered';
    if (s >= 60) return 'Good';
    if (s >= 40) return 'Fair';
    return 'Needs Rest';
  }

  String get recommendation {
    final s = score;
    if (s >= 80) return 'Train at full intensity today.';
    if (s >= 60) {
      return 'Good to train — keep an eye on form late in the session.';
    }
    if (s >= 40) {
      return 'Consider a lighter session or extra warm-up/mobility work.';
    }
    return 'Prioritize rest, sleep, and light mobility today.';
  }

  /// Coarse readiness bucket for today's planned workout, used to suggest
  /// pushing intensity, training as planned, or swapping to a Recovery &
  /// Mobility session instead.
  WorkoutReadiness get readiness {
    final s = score;
    if (s >= 80) return WorkoutReadiness.pushHard;
    if (s >= 40) return WorkoutReadiness.normal;
    return WorkoutReadiness.swapToMobility;
  }

  /// Specific recovery actions worth doing today, derived from the
  /// individual inputs (not just the overall score).
  List<String> get recommendedActions {
    final actions = <String>[];
    if (score < 40) actions.add('Rest Day');
    if (soreness <= 2) {
      actions.add('Foam Rolling');
      actions.add('Massage');
    }
    if (stress <= 2) {
      actions.add('Breathwork');
      actions.add('Yoga');
    }
    if (workoutIntensity >= 4) {
      actions.add('Cold Plunge');
      actions.add('Sauna');
      actions.add('Steam Room');
    }
    if (energy <= 2 && score >= 40) actions.add('Walk');
    if (actions.isEmpty || score >= 70) actions.add('Stretching');
    if (score >= 80) actions.add('Mobility');
    return actions.toSet().toList();
  }
}

/// General sports-recovery duration guidance for each action — broad,
/// widely-cited rules of thumb, not personalized or medical advice.
const Map<String, String> recoveryActionDurations = {
  'Rest Day': 'All day',
  'Sauna': '15-20 min',
  'Steam Room': '10-15 min',
  'Cold Plunge': '2-3 min',
  'Stretching': '10 min',
  'Mobility': '10-15 min',
  'Foam Rolling': '10 min',
  'Massage': '20-30 min',
  'Walk': '20-30 min',
  'Yoga': '20-30 min',
  'Breathwork': '5 min',
};
