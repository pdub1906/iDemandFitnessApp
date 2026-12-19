import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:uuid/uuid.dart';
import '../data/program_json.dart';
import '../models/body_weight.dart';
import '../models/program.dart';
import '../models/workout_session.dart';

/// Unified persistence layer.
/// - Web: SharedPreferences (JSON in localStorage)
/// - Mobile: SQLite via sqflite
class DatabaseService {
  static final DatabaseService instance = DatabaseService._internal();
  DatabaseService._internal();

  Database? _db;

  // ─── SQLite (mobile) ────────────────────────────────────────────────────────

  Future<Database> get _sqlite async {
    _db ??= await _initDb();
    return _db!;
  }

  Future<Database> _initDb() async {
    final path = join(await getDatabasesPath(), 'idemand_fitness.db');
    return openDatabase(
      path,
      version: 3,
      onCreate: (db, v) async {
        await db.execute('''
        CREATE TABLE sessions (
          id TEXT PRIMARY KEY, program_id TEXT, workout_day_id TEXT,
          date TEXT, is_complete INTEGER DEFAULT 0,
          duration_seconds INTEGER DEFAULT 0, note TEXT
        )''');
        await db.execute('''
        CREATE TABLE set_logs (
          id TEXT PRIMARY KEY, session_id TEXT, exercise_id TEXT,
          set_number INTEGER, weight REAL, reps INTEGER, notes TEXT,
          completed_at TEXT, rpe INTEGER
        )''');
        await db.execute('''
        CREATE TABLE rest_logs (
          id INTEGER PRIMARY KEY AUTOINCREMENT, session_id TEXT,
          exercise_id TEXT, set_number INTEGER, rest_seconds INTEGER
        )''');
        await db.execute('''
        CREATE TABLE rest_recommendations (
          program_id TEXT, exercise_id TEXT, recommended_seconds INTEGER,
          PRIMARY KEY (program_id, exercise_id)
        )''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('ALTER TABLE set_logs ADD COLUMN rpe INTEGER');
        }
        if (oldVersion < 3) {
          await db.execute(
              'ALTER TABLE sessions ADD COLUMN duration_seconds INTEGER DEFAULT 0');
          await db.execute('ALTER TABLE sessions ADD COLUMN note TEXT');
        }
      },
    );
  }

  // ─── SharedPreferences helpers (web) ────────────────────────────────────────

  static const _sessionsKey = 'sessions';
  static const _restsKey = 'rest_recommendations';
  static const _weightUnitKey = 'weight_unit';

  Future<List<Map<String, dynamic>>> _prefGetSessions() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_sessionsKey);
    if (raw == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(raw));
  }

  Future<void> _prefSaveSessions(List<Map<String, dynamic>> sessions) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_sessionsKey, jsonEncode(sessions));
  }

  Future<Map<String, Map<String, int>>> _prefGetRecs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_restsKey);
    if (raw == null) return {};
    final decoded = Map<String, dynamic>.from(jsonDecode(raw));
    return decoded.map((k, v) => MapEntry(
          k,
          Map<String, int>.from((v as Map).map((ek, ev) => MapEntry(ek as String, ev as int))),
        ));
  }

  Future<void> _prefSaveRecs(Map<String, Map<String, int>> recs) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_restsKey, jsonEncode(recs));
  }

  // ─── Public API ─────────────────────────────────────────────────────────────

  Future<void> saveSession(WorkoutSession session) async {
    if (kIsWeb) {
      final sessions = await _prefGetSessions();
      sessions.removeWhere((s) => s['id'] == session.id);
      sessions.add({
        'id': session.id,
        'program_id': session.programId,
        'workout_day_id': session.workoutDayId,
        'date': session.date.toIso8601String(),
        'is_complete': session.isComplete,
        'duration_seconds': session.durationSeconds,
        'note': session.note,
        'sets': session.sets
            .map((s) => {
                  'id': s.id,
                  'exercise_id': s.exerciseId,
                  'set_number': s.setNumber,
                  'weight': s.weight,
                  'reps': s.reps,
                  'notes': s.notes,
                  'completed_at': s.completedAt.toIso8601String(),
                  'rpe': s.rpe,
                })
            .toList(),
        'rests': session.rests
            .map((r) => {
                  'exercise_id': r.exerciseId,
                  'set_number': r.setNumber,
                  'rest_seconds': r.restSeconds,
                })
            .toList(),
      });
      await _prefSaveSessions(sessions);
    } else {
      final db = await _sqlite;
      await db.transaction((txn) async {
        await txn.insert('sessions', {
          'id': session.id,
          'program_id': session.programId,
          'workout_day_id': session.workoutDayId,
          'date': session.date.toIso8601String(),
          'is_complete': session.isComplete ? 1 : 0,
          'duration_seconds': session.durationSeconds,
          'note': session.note,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
        for (final s in session.sets) {
          await txn.insert('set_logs', {
            'id': s.id, 'session_id': session.id,
            'exercise_id': s.exerciseId, 'set_number': s.setNumber,
            'weight': s.weight, 'reps': s.reps, 'notes': s.notes,
            'completed_at': s.completedAt.toIso8601String(), 'rpe': s.rpe,
          }, conflictAlgorithm: ConflictAlgorithm.replace);
        }
        for (final r in session.rests) {
          await txn.insert('rest_logs', {
            'session_id': session.id, 'exercise_id': r.exerciseId,
            'set_number': r.setNumber, 'rest_seconds': r.restSeconds,
          });
        }
      });
    }
  }

  /// Update the personal note on an already-saved session — used when a
  /// user adds or edits a note while re-sharing a past workout.
  Future<void> updateSessionNote(String sessionId, String? note) async {
    if (kIsWeb) {
      final sessions = await _prefGetSessions();
      final i = sessions.indexWhere((s) => s['id'] == sessionId);
      if (i == -1) return;
      sessions[i]['note'] = note;
      await _prefSaveSessions(sessions);
    } else {
      final db = await _sqlite;
      await db.update('sessions', {'note': note},
          where: 'id = ?', whereArgs: [sessionId]);
    }
  }

  Future<void> saveRestRecommendations(String programId, Map<String, int> averages) async {
    if (kIsWeb) {
      final recs = await _prefGetRecs();
      recs[programId] = {...(recs[programId] ?? {}), ...averages};
      await _prefSaveRecs(recs);
    } else {
      final db = await _sqlite;
      for (final e in averages.entries) {
        await db.insert('rest_recommendations', {
          'program_id': programId, 'exercise_id': e.key,
          'recommended_seconds': e.value,
        }, conflictAlgorithm: ConflictAlgorithm.replace);
      }
    }
  }

  Future<Map<String, int>> getRestRecommendations(String programId) async {
    if (kIsWeb) {
      final recs = await _prefGetRecs();
      return recs[programId] ?? {};
    } else {
      final db = await _sqlite;
      final rows = await db.query('rest_recommendations',
          where: 'program_id = ?', whereArgs: [programId]);
      return {for (final r in rows) r['exercise_id'] as String: r['recommended_seconds'] as int};
    }
  }

  Future<List<WorkoutSession>> getCompletedSessions() async {
    if (kIsWeb) {
      final all = await _prefGetSessions();
      return all
          .where((s) => s['is_complete'] == true)
          .map((s) => WorkoutSession(
                id: s['id'],
                programId: s['program_id'],
                workoutDayId: s['workout_day_id'],
                date: DateTime.parse(s['date']),
                isComplete: true,
                durationSeconds: (s['duration_seconds'] as int?) ?? 0,
                note: s['note'] as String?,
                sets: (s['sets'] as List)
                    .map((sl) => SetLog(
                          id: sl['id'],
                          exerciseId: sl['exercise_id'],
                          setNumber: sl['set_number'],
                          weight: (sl['weight'] as num).toDouble(),
                          reps: sl['reps'],
                          notes: sl['notes'],
                          completedAt: DateTime.parse(sl['completed_at']),
                          rpe: sl['rpe'],
                        ))
                    .toList(),
                rests: (s['rests'] as List)
                    .map((rl) => RestLog(
                          exerciseId: rl['exercise_id'],
                          setNumber: rl['set_number'],
                          restSeconds: rl['rest_seconds'],
                        ))
                    .toList(),
              ))
          .toList()
        ..sort((a, b) => b.date.compareTo(a.date));
    } else {
      final db = await _sqlite;
      final sessionRows = await db.query('sessions',
          where: 'is_complete = 1', orderBy: 'date DESC');
      final sessions = <WorkoutSession>[];
      for (final row in sessionRows) {
        final sid = row['id'] as String;
        final setRows = await db.query('set_logs',
            where: 'session_id = ?', whereArgs: [sid], orderBy: 'completed_at ASC');
        final restRows = await db.query('rest_logs',
            where: 'session_id = ?', whereArgs: [sid]);
        sessions.add(WorkoutSession(
          id: sid,
          programId: row['program_id'] as String,
          workoutDayId: row['workout_day_id'] as String,
          date: DateTime.parse(row['date'] as String),
          isComplete: true,
          durationSeconds: (row['duration_seconds'] as int?) ?? 0,
          note: row['note'] as String?,
          sets: setRows.map((r) => SetLog(
                id: r['id'] as String, exerciseId: r['exercise_id'] as String,
                setNumber: r['set_number'] as int, weight: r['weight'] as double,
                reps: r['reps'] as int, notes: r['notes'] as String?,
                completedAt: DateTime.parse(r['completed_at'] as String),
                rpe: r['rpe'] as int?,
              )).toList(),
          rests: restRows.map((r) => RestLog(
                exerciseId: r['exercise_id'] as String,
                setNumber: r['set_number'] as int,
                restSeconds: r['rest_seconds'] as int,
              )).toList(),
        ));
      }
      return sessions;
    }
  }

  Future<int> getSessionsThisWeek() async =>
      sessionsThisWeekFrom(await getCompletedSessions());

  int sessionsThisWeekFrom(List<WorkoutSession> sessions) {
    final now = DateTime.now();
    final startOfWeek = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - 1));
    return sessions.where((s) => s.date.isAfter(startOfWeek)).length;
  }

  Future<int> getSessionsThisMonth() async =>
      sessionsThisMonthFrom(await getCompletedSessions());

  int sessionsThisMonthFrom(List<WorkoutSession> sessions) {
    final now = DateTime.now();
    final startOfMonth = DateTime(now.year, now.month, 1);
    return sessions.where((s) => s.date.isAfter(startOfMonth)).length;
  }

  /// Consecutive days (counting back from today) with at least one
  /// completed session. A missed "today" doesn't break the streak as
  /// long as yesterday was covered — it just means today hasn't been
  /// logged yet.
  Future<int> getWorkoutStreak() async =>
      workoutStreakFrom(await getCompletedSessions());

  int workoutStreakFrom(List<WorkoutSession> sessions) {
    if (sessions.isEmpty) return 0;
    final days = sessions.map((s) => DateTime(s.date.year, s.date.month, s.date.day)).toSet();
    final today = DateTime.now();
    var cursor = DateTime(today.year, today.month, today.day);
    if (!days.contains(cursor)) {
      cursor = cursor.subtract(const Duration(days: 1));
      if (!days.contains(cursor)) return 0;
    }
    var streak = 0;
    while (days.contains(cursor)) {
      streak++;
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  Future<bool> hasCompletedSessionForProgram(String programId) async =>
      hasCompletedSessionForProgramFrom(await getCompletedSessions(), programId);

  bool hasCompletedSessionForProgramFrom(
          List<WorkoutSession> sessions, String programId) =>
      sessions.any((s) => s.programId == programId);

  /// The workout_day_id of the most recently completed session for [programId],
  /// or null if no session has been completed yet.
  Future<String?> getLastCompletedDayId(String programId) async =>
      lastCompletedDayIdFrom(await getCompletedSessions(), programId);

  String? lastCompletedDayIdFrom(
      List<WorkoutSession> sessions, String programId) {
    // Assumes sessions is already sorted date DESC (as getCompletedSessions returns).
    for (final s in sessions) {
      if (s.programId == programId) return s.workoutDayId;
    }
    return null;
  }

  // ─── Body-weight goal & weigh-ins ───────────────────────────────────────────

  static const _weightGoalKey = 'weight_goal';
  static const _weightEntriesKey = 'weight_entries';

  Future<WeightGoal?> getWeightGoal() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_weightGoalKey);
    if (raw == null) return null;
    return WeightGoal.fromJson(jsonDecode(raw));
  }

  Future<void> saveWeightGoal(WeightGoal goal) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_weightGoalKey, jsonEncode(goal.toJson()));
  }

  /// Weigh-ins sorted by date ascending.
  Future<List<WeightEntry>> getWeightEntries() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_weightEntriesKey);
    if (raw == null) return [];
    final list = List<Map<String, dynamic>>.from(jsonDecode(raw));
    return list.map(WeightEntry.fromJson).toList()
      ..sort((a, b) => a.date.compareTo(b.date));
  }

  /// Adds a weigh-in; replaces any existing entry on the same calendar day.
  Future<void> addWeightEntry(WeightEntry entry) async {
    final entries = await getWeightEntries();
    entries.removeWhere((e) =>
        e.date.year == entry.date.year &&
        e.date.month == entry.date.month &&
        e.date.day == entry.date.day);
    entries.add(entry);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _weightEntriesKey, jsonEncode(entries.map((e) => e.toJson()).toList()));
  }

  // ─── Cardio & sauna logs (manual minute entries) ────────────────────────────

  static const _cardioKey = 'cardio_entries';
  static const _saunaKey = 'sauna_entries';

  Future<List<Map<String, dynamic>>> _getMinuteEntries(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null) return [];
    final entries = List<Map<String, dynamic>>.from(jsonDecode(raw));

    // Backfill ids for entries logged before delete support existed, so
    // every entry is deletable.
    var migrated = false;
    for (final e in entries) {
      if (e['id'] == null) {
        e['id'] = const Uuid().v4();
        migrated = true;
      }
    }
    if (migrated) await prefs.setString(key, jsonEncode(entries));

    return entries;
  }

  Future<void> _addMinuteEntry(
      String key, DateTime date, int minutes, String? label) async {
    final entries = await _getMinuteEntries(key);
    entries.add({
      'id': const Uuid().v4(),
      'date': date.toIso8601String(),
      'minutes': minutes,
      if (label != null && label.isNotEmpty) 'label': label,
    });
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(entries));
  }

  Future<void> _deleteMinuteEntry(String key, String id) async {
    final entries = await _getMinuteEntries(key);
    entries.removeWhere((e) => e['id'] == id);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(entries));
  }

  /// Entries since Monday 00:00 of the current week, oldest first.
  Future<List<Map<String, dynamic>>> _getEntriesThisWeek(String key) async {
    final now = DateTime.now();
    final startOfWeek = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - 1));
    final entries = await _getMinuteEntries(key);
    return entries
        .where((e) => DateTime.parse(e['date']).isAfter(startOfWeek))
        .toList()
      ..sort((a, b) => a['date'].compareTo(b['date']));
  }

  Future<void> addCardioEntry(DateTime date, int minutes, String? label) =>
      _addMinuteEntry(_cardioKey, date, minutes, label);

  Future<List<Map<String, dynamic>>> getCardioEntriesThisWeek() =>
      _getEntriesThisWeek(_cardioKey);

  Future<void> deleteCardioEntry(String id) =>
      _deleteMinuteEntry(_cardioKey, id);

  Future<void> addSaunaEntry(DateTime date, int minutes, String? label) =>
      _addMinuteEntry(_saunaKey, date, minutes, label);

  Future<List<Map<String, dynamic>>> getSaunaEntriesThisWeek() =>
      _getEntriesThisWeek(_saunaKey);

  Future<void> deleteSaunaEntry(String id) =>
      _deleteMinuteEntry(_saunaKey, id);

  // ─── Day activity overrides (added/removed sauna/swim on the day of) ───────

  static const _activityOverridesKey = 'activity_overrides';

  /// Map of WorkoutDay.id → replacement activity list (serialized).
  /// A day with no entry uses the program's planned activities.
  Future<Map<String, List<PlannedActivity>>> getActivityOverrides() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_activityOverridesKey);
    if (raw == null) return {};
    return Map<String, dynamic>.from(jsonDecode(raw)).map((k, v) => MapEntry(
          k,
          (v as List)
              .map((a) => activityFromJson(Map<String, dynamic>.from(a)))
              .toList(),
        ));
  }

  Future<void> saveActivityOverride(
      String dayId, List<PlannedActivity> activities) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_activityOverridesKey);
    final decoded = raw == null
        ? <String, dynamic>{}
        : Map<String, dynamic>.from(jsonDecode(raw));
    decoded[dayId] = activities.map(activityToJson).toList();
    await prefs.setString(_activityOverridesKey, jsonEncode(decoded));
  }

  // ─── Exercise overrides (user swapped an exercise in a program day) ────────

  static const _overridesKey = 'exercise_overrides';

  /// Map of PlannedExercise.id → substituted Exercise.id
  Future<Map<String, String>> getExerciseOverrides() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_overridesKey);
    if (raw == null) return {};
    return Map<String, String>.from(jsonDecode(raw));
  }

  Future<void> saveExerciseOverride(
      String plannedExerciseId, String exerciseId) async {
    final prefs = await SharedPreferences.getInstance();
    final overrides = await getExerciseOverrides();
    overrides[plannedExerciseId] = exerciseId;
    await prefs.setString(_overridesKey, jsonEncode(overrides));
  }

  // ─── Exercise order overrides (user dragged exercises into a new order) ────

  static const _orderOverridesKey = 'exercise_order_overrides';

  /// Map of WorkoutDay.id → ordered list of PlannedExercise.ids
  Future<Map<String, List<String>>> getExerciseOrderOverrides() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_orderOverridesKey);
    if (raw == null) return {};
    return Map<String, dynamic>.from(jsonDecode(raw))
        .map((k, v) => MapEntry(k, List<String>.from(v)));
  }

  Future<void> saveExerciseOrder(
      String dayId, List<String> orderedPlannedExerciseIds) async {
    final overrides = await getExerciseOrderOverrides();
    overrides[dayId] = orderedPlannedExerciseIds;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_orderOverridesKey, jsonEncode(overrides));
  }

  // ─── Custom programs ────────────────────────────────────────────────────────

  static const _customProgramsKey = 'custom_programs';
  static const _selectedProgramKey = 'selected_program_id';

  Future<List<Program>> getCustomPrograms() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_customProgramsKey);
    if (raw == null) return [];
    return List<Map<String, dynamic>>.from(jsonDecode(raw))
        .map(programFromJson)
        .toList();
  }

  /// Inserts or replaces (matched by program id).
  Future<void> saveCustomProgram(Program program) async {
    final programs = await getCustomPrograms();
    programs.removeWhere((p) => p.id == program.id);
    programs.add(program);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _customProgramsKey, jsonEncode(programs.map(programToJson).toList()));
  }

  Future<void> deleteCustomProgram(String programId) async {
    final programs = await getCustomPrograms();
    programs.removeWhere((p) => p.id == programId);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        _customProgramsKey, jsonEncode(programs.map(programToJson).toList()));
  }

  /// Id of the program shown on the home dashboard (built-in or custom).
  Future<String?> getSelectedProgramId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_selectedProgramKey);
  }

  Future<void> saveSelectedProgramId(String programId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_selectedProgramKey, programId);
  }

  Future<String> getWeightUnit() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_weightUnitKey) ?? 'lbs';
  }

  Future<void> saveWeightUnit(String unit) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_weightUnitKey, unit);
  }

  // ─── Generic key/value helpers ──────────────────────────────────────────────
  // A single, audited place for the scalar/settings-style values that don't
  // warrant their own SQL table (profile fields, challenge JSON blobs, daily
  // tracker entries). Centralizes null-handling so "clear this field" can't
  // silently leave a stale value behind in one call site but not another —
  // that's exactly the class of bug that motivated this consolidation.

  Future<String?> kvGetString(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(key);
  }

  Future<void> kvSetString(String key, String? value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(key);
    } else {
      await prefs.setString(key, value);
    }
  }

  Future<int?> kvGetInt(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(key);
  }

  Future<void> kvSetInt(String key, int? value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(key);
    } else {
      await prefs.setInt(key, value);
    }
  }

  Future<double?> kvGetDouble(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(key);
  }

  Future<void> kvSetDouble(String key, double? value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(key);
    } else {
      await prefs.setDouble(key, value);
    }
  }

  Future<bool?> kvGetBool(String key) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(key);
  }

  Future<void> kvSetBool(String key, bool? value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value == null) {
      await prefs.remove(key);
    } else {
      await prefs.setBool(key, value);
    }
  }

  Future<void> kvRemove(String key) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(key);
  }
}
