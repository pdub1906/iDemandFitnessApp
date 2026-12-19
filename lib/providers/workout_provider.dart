import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:vibration/vibration.dart';
import 'package:uuid/uuid.dart';
import '../data/exercise_library.dart';
import '../models/exercise.dart';
import '../models/program.dart';
import '../models/workout_session.dart';
import '../services/database_service.dart';
import '../services/notification_service.dart';

enum WeightUnit { lbs, kg }

enum TimerMode { stopwatch, countdown }

/// User-facing override for how the rest timer behaves. [auto] keeps the
/// existing behavior (countdown once a program prescribes rest times,
/// stopwatch during the first week of a program that doesn't). The other
/// two let the user force one style regardless of what the program says.
enum RestTimerPreference { auto, alwaysCountdown, alwaysCountUp }

extension RestTimerPreferenceLabel on RestTimerPreference {
  String get label {
    switch (this) {
      case RestTimerPreference.auto:
        return 'Auto';
      case RestTimerPreference.alwaysCountdown:
        return 'Countdown';
      case RestTimerPreference.alwaysCountUp:
        return 'Count Up (Track Rest)';
    }
  }
}

enum WorkoutState { idle, stretching, active, resting, complete }

/// A set in the just-finished session that beat the all-time best for
/// that exercise. Surfaced on the workout-complete summary screen.
class PrHit {
  final String exerciseName;
  final double weightLbs;
  final int reps;

  const PrHit({
    required this.exerciseName,
    required this.weightLbs,
    required this.reps,
  });
}

class _SetDraft {
  double weight;
  int reps;
  bool completed;
  int? rpe;

  _SetDraft({
    this.weight = 0,
    required this.reps,
    this.completed = false,
    this.rpe,
  });
}

class WorkoutProvider extends ChangeNotifier {
  final _uuid = const Uuid();

  // ignore: unused_field — will be used when building workout history
  Program? _program;
  WorkoutDay? _currentDay;

  int _currentExerciseIndex = 0;
  int _currentSet = 1;

  Timer? _timer;
  int _timerSeconds = 0;
  TimerMode _timerMode = TimerMode.stopwatch;
  WorkoutState _state = WorkoutState.idle;

  Map<String, int> recommendedRest = {};
  DateTime? _restStartTime;
  int? _countdownTotalSeconds;

  // Per-set draft state: exerciseId → list of drafts indexed by set (0-based)
  final Map<String, List<_SetDraft>> _drafts = {};

  // Weight unit
  WeightUnit _weightUnit = WeightUnit.lbs;

  // Rest timer style preference
  RestTimerPreference _restTimerPreference = RestTimerPreference.auto;

  // Stretch state
  StretchPhase _currentStretchPhase = StretchPhase.warmUp;
  int _currentStretchIndex = 0;

  WorkoutSession? _session;

  // Summary data for the just-finished workout, computed in _finishWorkout.
  Duration? lastSessionDuration;
  List<PrHit> lastPrs = [];

  WorkoutProvider() {
    _loadWeightUnit();
    _loadRestTimerPreference();
  }

  Future<void> _loadWeightUnit() async {
    final raw = await DatabaseService.instance.getWeightUnit();
    _weightUnit = raw == 'kg' ? WeightUnit.kg : WeightUnit.lbs;
    notifyListeners();
  }

  static const _restTimerPreferenceKey = 'rest_timer_preference';

  Future<void> _loadRestTimerPreference() async {
    final raw = await DatabaseService.instance.kvGetString(_restTimerPreferenceKey);
    _restTimerPreference = RestTimerPreference.values.firstWhere(
      (p) => p.name == raw,
      orElse: () => RestTimerPreference.auto,
    );
    notifyListeners();
  }

  Future<void> setRestTimerPreference(RestTimerPreference pref) async {
    _restTimerPreference = pref;
    notifyListeners();
    await DatabaseService.instance.kvSetString(_restTimerPreferenceKey, pref.name);
  }

  // ─── Getters ───────────────────────────────────────────────────────────────

  WorkoutSession? get session => _session;
  WorkoutDay? get currentDay => _currentDay;
  int get currentExerciseIndex => _currentExerciseIndex;
  int get currentSet => _currentSet;
  int get timerSeconds => _timerSeconds;
  TimerMode get timerMode => _timerMode;
  WorkoutState get state => _state;
  WeightUnit get weightUnit => _weightUnit;
  RestTimerPreference get restTimerPreference => _restTimerPreference;

  /// Total weight × reps across every completed set, in lbs.
  double get totalVolumeLbs =>
      _session?.sets.fold<double>(0.0, (sum, s) => sum + s.weight * s.reps) ??
      0.0;

  /// Average RPE across sets where it was logged, or null if none were.
  double? get averageRpe {
    final logged = _session?.sets.where((s) => s.rpe != null).toList() ?? [];
    if (logged.isEmpty) return null;
    return logged.map((s) => s.rpe!).reduce((a, b) => a + b) / logged.length;
  }

  PlannedExercise? get currentExercise {
    if (_currentDay == null) return null;
    if (_currentExerciseIndex >= _currentDay!.exercises.length) return null;
    return _currentDay!.exercises[_currentExerciseIndex];
  }

  bool get isLastSet =>
      currentExercise != null && _currentSet >= currentExercise!.sets;

  bool get isLastExercise =>
      _currentDay != null &&
      _currentExerciseIndex >= _currentDay!.exercises.length - 1;

  StretchStep? get currentStretch {
    if (_currentDay == null) return null;
    if (_state != WorkoutState.stretching) return null;
    final list = _currentStretchPhase == StretchPhase.warmUp
        ? _currentDay!.fullWarmUp
        : _currentDay!.coolDownStretches;
    if (_currentStretchIndex >= list.length) return null;
    return list[_currentStretchIndex];
  }

  int get totalStretches {
    if (_currentDay == null) return 0;
    final list = _currentStretchPhase == StretchPhase.warmUp
        ? _currentDay!.fullWarmUp
        : _currentDay!.coolDownStretches;
    return list.length;
  }

  List<_SetDraft>? getDraftsForExercise(String exerciseId) =>
      _drafts[exerciseId];

  // ─── Weight Unit ──────────────────────────────────────────────────────────

  Future<void> toggleUnit() async {
    final newUnit = _weightUnit == WeightUnit.lbs
        ? WeightUnit.kg
        : WeightUnit.lbs;
    final factor = newUnit == WeightUnit.kg ? 1 / 2.20462 : 2.20462;

    // Convert all draft weights. Drafts are display values in the current
    // unit; saved SetLogs are always normalized to lbs at completion time.
    for (final drafts in _drafts.values) {
      for (final d in drafts) {
        d.weight = double.parse((d.weight * factor).toStringAsFixed(1));
      }
    }

    _weightUnit = newUnit;
    await DatabaseService.instance.saveWeightUnit(
      newUnit == WeightUnit.kg ? 'kg' : 'lbs',
    );
    notifyListeners();
  }

  // ─── Draft Updates ────────────────────────────────────────────────────────

  void updateDraftWeight(String exerciseId, int setIndex, double weight) {
    _drafts[exerciseId]?[setIndex].weight = weight;
    notifyListeners();
  }

  void updateDraftReps(String exerciseId, int setIndex, int reps) {
    _drafts[exerciseId]?[setIndex].reps = reps;
    notifyListeners();
  }

  // ─── Session Start ────────────────────────────────────────────────────────

  void startSession({
    required Program program,
    required WorkoutDay day,
    required bool isFirstWeek,
    Map<String, int>? previousRestAverages,
  }) {
    // Fire-and-forget: don't block starting the workout on the permission
    // dialog. If denied, rest-complete alerts just silently don't fire —
    // the on-screen timer and vibration-on-complete still work as before.
    NotificationService.requestPermission();
    _program = program;
    _currentDay = day;
    _currentExerciseIndex = 0;
    _currentSet = 1;
    switch (_restTimerPreference) {
      case RestTimerPreference.alwaysCountdown:
        _timerMode = TimerMode.countdown;
      case RestTimerPreference.alwaysCountUp:
        _timerMode = TimerMode.stopwatch;
      case RestTimerPreference.auto:
        // Count down when rest is prescribed by the program or learned
        // from history; otherwise use a stopwatch for the first week to
        // learn it.
        final hasPrescribedRest = day.exercises.any((pe) => pe.restSeconds != null);
        _timerMode = isFirstWeek && !hasPrescribedRest
            ? TimerMode.stopwatch
            : TimerMode.countdown;
    }
    recommendedRest = previousRestAverages ?? {};

    _session = WorkoutSession(
      id: _uuid.v4(),
      programId: program.id,
      workoutDayId: day.id,
      date: DateTime.now(),
      sets: [],
      rests: [],
    );

    // Pre-populate drafts for every exercise × set, prefilled with the
    // program's target weight (converted to the display unit).
    _drafts.clear();
    for (final pe in day.exercises) {
      final targetLbs = pe.targetWeightLbs ?? 0;
      final displayWeight = _weightUnit == WeightUnit.kg
          ? double.parse((targetLbs / 2.20462).toStringAsFixed(1))
          : targetLbs;
      _drafts[pe.exercise.id] = List.generate(
        pe.sets,
        (i) => _SetDraft(weight: displayWeight, reps: pe.reps),
      );
    }

    // Every workout begins with the general warm-up (fullWarmUp always
    // includes cardioWarmUpStep, even on days with no day-specific stretches).
    _currentStretchPhase = StretchPhase.warmUp;
    _currentStretchIndex = 0;
    _state = WorkoutState.stretching;

    notifyListeners();
  }

  // ─── Stretch Navigation ───────────────────────────────────────────────────

  void completeStretch() {
    if (_currentDay == null) return;

    final list = _currentStretchPhase == StretchPhase.warmUp
        ? _currentDay!.fullWarmUp
        : _currentDay!.coolDownStretches;

    if (_currentStretchIndex < list.length - 1) {
      _currentStretchIndex++;
    } else if (_currentStretchPhase == StretchPhase.warmUp) {
      // Done with warm-up → start workout
      _state = WorkoutState.active;
    } else {
      // Done with cool-down → save and complete
      _finishWorkout();
      return;
    }

    notifyListeners();
  }

  // ─── Set Completion ───────────────────────────────────────────────────────

  void completeSetByIndex(String exerciseId, int setIndex) {
    if (_session == null) return;
    final drafts = _drafts[exerciseId];
    if (drafts == null || setIndex >= drafts.length) return;

    final draft = drafts[setIndex];
    if (draft.completed) return;

    draft.completed = true;

    // Always store weight in lbs; display converts to the chosen unit.
    final weightLbs = _weightUnit == WeightUnit.kg
        ? double.parse((draft.weight * 2.20462).toStringAsFixed(1))
        : draft.weight;

    _session!.sets.add(
      SetLog(
        id: _uuid.v4(),
        exerciseId: exerciseId,
        setNumber: setIndex + 1,
        weight: weightLbs,
        reps: draft.reps,
        completedAt: DateTime.now(),
        rpe: draft.rpe,
      ),
    );

    // Rest after every completed set
    _currentSet = setIndex + 1;
    _restStartTime = DateTime.now();
    _state = WorkoutState.resting;

    if (_timerMode == TimerMode.countdown) {
      // Prefer the program's prescribed rest — it's an explicit authoring
      // decision and shouldn't be silently overridden by a learned average
      // (e.g. a single rushed test session). Learned averages only fill in
      // for exercises the program doesn't prescribe a rest time for.
      final plannedRest = _currentDay?.exercises
          .where((pe) => pe.exercise.id == exerciseId)
          .firstOrNull
          ?.restSeconds;
      _timerSeconds = plannedRest ?? recommendedRest[exerciseId] ?? 90;
      _countdownTotalSeconds = _timerSeconds;
      _startCountdown();
      NotificationService.scheduleRestComplete(Duration(seconds: _timerSeconds));
    } else {
      _timerSeconds = 0;
      _startStopwatch();
    }

    notifyListeners();
  }

  /// Log RPE (6-10) for an already-completed set.
  void setRpe(String exerciseId, int setIndex, int rpe) {
    final drafts = _drafts[exerciseId];
    if (drafts == null || setIndex >= drafts.length) return;
    final draft = drafts[setIndex];
    if (!draft.completed) return;
    draft.rpe = rpe;

    final i = _session?.sets.indexWhere(
      (s) => s.exerciseId == exerciseId && s.setNumber == setIndex + 1,
    );
    if (i != null && i >= 0) {
      final old = _session!.sets[i];
      _session!.sets[i] = SetLog(
        id: old.id,
        exerciseId: old.exerciseId,
        setNumber: old.setNumber,
        weight: old.weight,
        reps: old.reps,
        notes: old.notes,
        completedAt: old.completedAt,
        rpe: rpe,
      );
    }
    notifyListeners();
  }

  /// Uncheck a completed set so it can be edited and re-completed.
  void uncompleteSetByIndex(String exerciseId, int setIndex) {
    if (_session == null) return;
    final drafts = _drafts[exerciseId];
    if (drafts == null || setIndex >= drafts.length) return;

    final draft = drafts[setIndex];
    if (!draft.completed) return;

    draft.completed = false;
    _session!.sets.removeWhere(
      (s) => s.exerciseId == exerciseId && s.setNumber == setIndex + 1,
    );

    // If we were resting after this set, cancel the rest
    if (_state == WorkoutState.resting) {
      _timer?.cancel();
      _restStartTime = null;
      NotificationService.cancelRestComplete();
      _state = WorkoutState.active;
    }

    notifyListeners();
  }

  void endRest() {
    _timer?.cancel();
    NotificationService.cancelRestComplete();

    if (_restStartTime != null && currentExercise != null) {
      final elapsed = DateTime.now().difference(_restStartTime!).inSeconds;
      _session!.rests.add(
        RestLog(
          exerciseId: currentExercise!.exercise.id,
          setNumber: _currentSet,
          restSeconds: elapsed,
        ),
      );
      _restStartTime = null;
    }

    // Only move on once every set of this exercise is done; otherwise
    // stay here for the next set.
    final drafts = _drafts[currentExercise?.exercise.id];
    final allDone = drafts != null && drafts.every((d) => d.completed);
    if (allDone) {
      _advanceToNextExercise();
    } else {
      _state = WorkoutState.active;
      notifyListeners();
    }
  }

  // ─── Replace / Skip ───────────────────────────────────────────────────────

  /// Swap the current exercise for a different one mid-workout, carrying
  /// over the same set/rep prescription. Persists so the swap sticks for
  /// the rest of this program until manually changed again.
  void replaceCurrentExercise(Exercise newExercise) {
    final planned = currentExercise;
    if (planned == null) return;
    final oldId = planned.exercise.id;
    planned.exercise = newExercise;

    final drafts = _drafts.remove(oldId);
    _drafts[newExercise.id] =
        drafts ??
        List.generate(planned.sets, (_) => _SetDraft(reps: planned.reps));

    DatabaseService.instance.saveExerciseOverride(planned.id, newExercise.id);
    notifyListeners();
  }

  /// Skip the current exercise entirely — no sets logged — and move on.
  void skipCurrentExercise() {
    if (_state == WorkoutState.stretching) return;
    _timer?.cancel();
    _restStartTime = null;
    NotificationService.cancelRestComplete();
    _advanceToNextExercise();
  }

  // ─── Manual Exercise Navigation ───────────────────────────────────────────

  void goToPreviousExercise() {
    if (_currentExerciseIndex <= 0 || _state == WorkoutState.stretching) return;
    _timer?.cancel();
    _restStartTime = null;
    NotificationService.cancelRestComplete();
    _currentExerciseIndex--;
    _currentSet = 1;
    _state = WorkoutState.active;
    notifyListeners();
  }

  void goToNextExercise() {
    if (isLastExercise || _state == WorkoutState.stretching) return;
    _timer?.cancel();
    _restStartTime = null;
    NotificationService.cancelRestComplete();
    _currentExerciseIndex++;
    _currentSet = 1;
    _state = WorkoutState.active;
    notifyListeners();
  }

  void _advanceToNextExercise() {
    if (isLastExercise) {
      _startCoolDown();
    } else {
      _currentExerciseIndex++;
      _currentSet = 1;
      _state = WorkoutState.active;
    }
    notifyListeners();
  }

  void _startCoolDown() {
    if (_currentDay != null && _currentDay!.coolDownStretches.isNotEmpty) {
      _currentStretchPhase = StretchPhase.coolDown;
      _currentStretchIndex = 0;
      _state = WorkoutState.stretching;
    } else {
      _finishWorkout();
    }
  }

  Future<void> _finishWorkout() async {
    _timer?.cancel();
    NotificationService.cancelRestComplete();
    lastSessionDuration = DateTime.now().difference(_session!.date);
    _session!.durationSeconds = lastSessionDuration!.inSeconds;

    // Compare this session's sets against the all-time best per exercise,
    // logged BEFORE saving so this session doesn't count against itself.
    final priorSessions = await DatabaseService.instance.getCompletedSessions();
    final priorBest = <String, double>{};
    for (final s in priorSessions) {
      for (final set in s.sets) {
        final current = priorBest[set.exerciseId];
        if (current == null || set.weight > current) {
          priorBest[set.exerciseId] = set.weight;
        }
      }
    }
    // The heaviest set per exercise in THIS session...
    final sessionBest = <String, SetLog>{};
    for (final set in _session!.sets) {
      final current = sessionBest[set.exerciseId];
      if (current == null || set.weight > current.weight) {
        sessionBest[set.exerciseId] = set;
      }
    }
    // ...kept only where it beats the prior all-time best.
    lastPrs = [];
    for (final entry in sessionBest.entries) {
      final prior = priorBest[entry.key];
      if (prior == null || entry.value.weight > prior) {
        final name = exerciseLibrary
            .firstWhere(
              (e) => e.id == entry.key,
              orElse: () => exerciseLibrary.first,
            )
            .name;
        lastPrs.add(
          PrHit(
            exerciseName: name,
            weightLbs: entry.value.weight,
            reps: entry.value.reps,
          ),
        );
      }
    }

    _session!.isComplete = true;
    _state = WorkoutState.complete;

    await DatabaseService.instance.saveSession(_session!);
    if (_program != null) {
      await DatabaseService.instance.saveRestRecommendations(
        _program!.id,
        sessionRestAverages,
      );
    }

    notifyListeners();
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_timerSeconds <= 0) {
        t.cancel();
        _onTimerComplete();
      } else {
        _timerSeconds--;
        notifyListeners();
      }
    });
  }

  void _startStopwatch() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      _timerSeconds++;
      notifyListeners();
    });
  }

  /// Re-anchors the visible rest timer to wall-clock time. Dart's
  /// `Timer.periodic` stops ticking while the app is backgrounded, so the
  /// on-screen countdown/stopwatch would otherwise be stale (or stuck)
  /// when the user reopens the app mid-rest. Call this on
  /// `AppLifecycleState.resumed`.
  void recalculateTimerFromWallClock() {
    if (_state != WorkoutState.resting || _restStartTime == null) return;
    final elapsed = DateTime.now().difference(_restStartTime!).inSeconds;

    if (_timerMode == TimerMode.countdown) {
      final total = _countdownTotalSeconds ?? _timerSeconds;
      final remaining = total - elapsed;
      if (remaining <= 0) {
        _timer?.cancel();
        _timerSeconds = 0;
        _onTimerComplete();
      } else {
        _timerSeconds = remaining;
        notifyListeners();
      }
    } else {
      _timerSeconds = elapsed;
      notifyListeners();
    }
  }

  Future<void> _onTimerComplete() async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(pattern: [0, 400, 100, 400]);
    }
    endRest();
  }

  Map<String, int> get sessionRestAverages {
    return _session?.averageRestPerExercise.map(
          (id, duration) => MapEntry(id, duration.inSeconds),
        ) ??
        {};
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
