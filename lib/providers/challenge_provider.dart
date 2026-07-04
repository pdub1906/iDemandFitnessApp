import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';
import '../models/challenge.dart';

/// Tracks the user's one active challenge plus a history of past ones.
/// Persisted as JSON in shared_preferences.
class ChallengeProvider extends ChangeNotifier {
  static const _activeKey = 'challenge_active';
  static const _historyKey = 'challenge_history';

  Challenge? _active;
  List<Challenge> _history = [];
  bool _loaded = false;

  Challenge? get active => _active;
  List<Challenge> get history => List.unmodifiable(_history);
  bool get loaded => _loaded;

  ChallengeProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    final historyRaw = prefs.getString(_historyKey);
    if (historyRaw != null) {
      _history = (jsonDecode(historyRaw) as List)
          .map((j) => Challenge.fromJson(j))
          .toList();
    }
    final activeRaw = prefs.getString(_activeKey);
    if (activeRaw != null) {
      _active = Challenge.fromJson(jsonDecode(activeRaw));
      // A challenge that's run past its end date moves to history.
      if (_active!.isComplete) {
        _history.add(_active!);
        _active = null;
      }
    }
    _loaded = true;
    await _save();
    notifyListeners();
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    if (_active != null) {
      await prefs.setString(_activeKey, jsonEncode(_active!.toJson()));
    } else {
      await prefs.remove(_activeKey);
    }
    await prefs.setString(
        _historyKey, jsonEncode(_history.map((c) => c.toJson()).toList()));
  }

  Future<void> startChallenge({
    required ChallengeType type,
    String? customName,
    int? customDays,
  }) async {
    final start = DateTime.now();
    final days = customDays ?? type.defaultDays;
    final challenge = Challenge(
      id: const Uuid().v4(),
      type: type,
      name: customName?.trim().isNotEmpty == true ? customName!.trim() : type.label,
      startDate: DateTime(start.year, start.month, start.day),
      endDate: DateTime(start.year, start.month, start.day)
          .add(Duration(days: days - 1)),
      checklistItems: type.defaultChecklist,
    );
    _active = challenge;
    notifyListeners();
    await _save();
  }

  Future<void> toggleItem(String item, {DateTime? date}) async {
    final challenge = _active;
    if (challenge == null) return;
    final day = date ?? DateTime.now();
    final key = Challenge.dayKey(day);
    final existing = challenge.dailyLogs[key] ?? const ChallengeDayLog();
    final updated = Set<String>.from(existing.checkedItems);
    if (updated.contains(item)) {
      updated.remove(item);
    } else {
      updated.add(item);
    }
    final newLogs = Map<String, ChallengeDayLog>.from(challenge.dailyLogs);
    newLogs[key] = existing.copyWith(checkedItems: updated);
    _active = Challenge(
      id: challenge.id,
      type: challenge.type,
      name: challenge.name,
      startDate: challenge.startDate,
      endDate: challenge.endDate,
      checklistItems: challenge.checklistItems,
      dailyLogs: newLogs,
    );
    notifyListeners();
    await _save();
  }

  Future<void> setReflection(String text, {DateTime? date}) async {
    final challenge = _active;
    if (challenge == null) return;
    final day = date ?? DateTime.now();
    final key = Challenge.dayKey(day);
    final existing = challenge.dailyLogs[key] ?? const ChallengeDayLog();
    final newLogs = Map<String, ChallengeDayLog>.from(challenge.dailyLogs);
    newLogs[key] = existing.copyWith(reflection: text);
    _active = Challenge(
      id: challenge.id,
      type: challenge.type,
      name: challenge.name,
      startDate: challenge.startDate,
      endDate: challenge.endDate,
      checklistItems: challenge.checklistItems,
      dailyLogs: newLogs,
    );
    notifyListeners();
    await _save();
  }

  Future<void> endChallenge() async {
    if (_active == null) return;
    _history.add(_active!);
    _active = null;
    notifyListeners();
    await _save();
  }
}
