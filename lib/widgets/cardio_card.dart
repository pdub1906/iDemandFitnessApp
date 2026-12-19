import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../providers/daily_tracker_provider.dart';
import '../providers/profile_provider.dart';
import '../services/database_service.dart';
import '../theme/app_colors.dart';
import '../utils/cardio_recommendation.dart';
import '../utils/minutes_input.dart';

// (name, db kind, default minutes) for every activity the quick-log dialog
// and the favorites row can select from. Cardio entries come first, then
// recovery — [_cardioCount] marks the boundary.
const _kinds = [
  ('Walk', 'cardio', 30),
  ('Incline Walk', 'cardio', 30),
  ('Run', 'cardio', 25),
  ('Jog', 'cardio', 25),
  ('Sprint Intervals', 'cardio', 20),
  ('Treadmill', 'cardio', 30),
  ('StairMaster', 'cardio', 20),
  ('Cycling', 'cardio', 30),
  ('Elliptical', 'cardio', 30),
  ('Swimming', 'cardio', 30),
  ('Rowing', 'cardio', 20),
  ('Hiking', 'cardio', 45),
  ('Barry\'s', 'cardio', 50),
  ('Other', 'cardio', 30),
  ('Sauna', 'sauna', 15),
  ('Cold Plunge', 'sauna', 3),
  ('Steam Room', 'sauna', 12),
  ('Stretching', 'sauna', 10),
  ('Mobility', 'sauna', 12),
  ('Foam Rolling', 'sauna', 10),
  ('Massage', 'sauna', 25),
  ('Yoga', 'sauna', 25),
  ('Other', 'sauna', 20),
];
const _cardioCount = 14; // includes Barry's and the "Other" cardio entry

/// Persisted set of activity names the user has starred for one-tap
/// quick-logging, e.g. {"Run", "Sauna"}.
class _ActivityFavorites {
  static const _key = 'favorite_activities';

  static Future<Set<String>> load() async {
    final prefs = await SharedPreferences.getInstance();
    return (prefs.getStringList(_key) ?? const []).toSet();
  }

  static Future<Set<String>> toggle(String name, Set<String> current) async {
    final updated = Set<String>.from(current);
    if (!updated.add(name)) updated.remove(name);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, updated.toList());
    return updated;
  }
}

/// Home-screen card for logging cardio/recovery activity done outside the
/// structured strength workouts (e.g. a run, a sauna session, tennis).
class CardioCard extends StatefulWidget {
  const CardioCard({super.key});

  @override
  State<CardioCard> createState() => _CardioCardState();
}

class _CardioCardState extends State<CardioCard> {
  bool _loaded = false;
  List<Map<String, dynamic>> _cardio = [];
  List<Map<String, dynamic>> _sauna = [];
  Set<String> _favorites = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = DatabaseService.instance;
    final cardio = await db.getCardioEntriesThisWeek();
    final sauna = await db.getSaunaEntriesThisWeek();
    final favorites = await _ActivityFavorites.load();
    if (mounted) {
      setState(() {
        _cardio = cardio;
        _sauna = sauna;
        _favorites = favorites;
        _loaded = true;
      });
    }
  }

  Future<void> _log() async {
    final result = await showDialog<(String, int, String)>(
      context: context,
      builder: (context) => const _LogDialog(),
    );
    if (result != null) {
      final (kind, minutes, label) = result;
      final db = DatabaseService.instance;
      if (kind == 'sauna') {
        await db.addSaunaEntry(DateTime.now(), minutes, label);
      } else {
        await db.addCardioEntry(DateTime.now(), minutes, label);
      }
    }
    // Reload regardless of result: favorites may have changed even if the
    // user cancelled instead of saving a new entry.
    await _load();
  }

  /// One-tap log for a starred favorite, using its default minutes.
  Future<void> _logFavorite((String, String, int) favoriteKind) async {
    final (name, kind, minutes) = favoriteKind;
    final db = DatabaseService.instance;
    if (kind == 'sauna') {
      await db.addSaunaEntry(DateTime.now(), minutes, name);
    } else {
      await db.addCardioEntry(DateTime.now(), minutes, name);
    }
    await _load();
  }

  /// One-tap log for the goal/recovery-based cardio recommendation —
  /// always a cardio activity, never a recovery one.
  Future<void> _logRecommendation(CardioRecommendation rec) async {
    await DatabaseService.instance
        .addCardioEntry(DateTime.now(), rec.minutes, rec.label);
    await _load();
  }

  Future<void> _delete(String id, bool isSauna) async {
    final db = DatabaseService.instance;
    if (isSauna) {
      await db.deleteSaunaEntry(id);
    } else {
      await db.deleteCardioEntry(id);
    }
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const SizedBox.shrink();

    final recent = [
      ..._cardio.map((e) => (e, false)),
      ..._sauna.map((e) => (e, true)),
    ]..sort((a, b) => (a.$1['date'] as String).compareTo(b.$1['date']));

    final favoriteKinds = _kinds.where((k) => _favorites.contains(k.$1)).toList();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text('THIS WEEK · ADDITIONAL ACTIVITY',
                      style: Theme.of(context).textTheme.labelSmall),
                ),
                TextButton.icon(
                  onPressed: _log,
                  icon: Icon(Icons.add, size: 16, color: context.colors.accent),
                  label: Text('Log Activity',
                      style: TextStyle(color: context.colors.accent, fontSize: 12)),
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
              ],
            ),
            Builder(builder: (context) {
              final goal = context.watch<ProfileProvider>().profile.goal;
              final readiness = context.watch<DailyTrackerProvider>().recovery?.readiness;
              final rec = recommendedCardio(goal: goal, readiness: readiness);
              final c = context.colors;
              return Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: c.fill,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.directions_run, size: 18, color: c.accent),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('${rec.label} · ${rec.minutes} min',
                                style: Theme.of(context).textTheme.titleMedium),
                            Text(rec.reason,
                                style: Theme.of(context).textTheme.labelSmall),
                          ],
                        ),
                      ),
                      TextButton(
                        onPressed: () => _logRecommendation(rec),
                        child: const Text('Log It'),
                      ),
                    ],
                  ),
                ),
              );
            }),
            if (favoriteKinds.isNotEmpty) ...[
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final k in favoriteKinds)
                    ActionChip(
                      avatar: Icon(Icons.star, size: 14, color: context.colors.accent),
                      label: Text('${k.$1} · ${k.$3}min'),
                      onPressed: () => _logFavorite(k),
                    ),
                ],
              ),
            ],
            if (recent.isEmpty) ...[
              const SizedBox(height: 12),
              Text('Nothing logged yet this week.',
                  style: Theme.of(context).textTheme.bodyMedium),
            ],
            if (recent.isNotEmpty) ...[
              const SizedBox(height: 12),
              ...recent.reversed.take(3).map((r) {
                final (e, isSauna) = r;
                final id = e['id'] as String?;
                final label = (e['label'] as String?)?.isNotEmpty == true
                    ? e['label'] as String
                    : (isSauna ? 'Sauna' : 'Cardio');
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          '${_fmtDay(e['date'])} · $label',
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
                      Text('${e['minutes']} min',
                          style: Theme.of(context).textTheme.bodyMedium),
                      if (id != null)
                        GestureDetector(
                          onTap: () => _delete(id, isSauna),
                          child: Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: Icon(Icons.close,
                                size: 14, color: context.colors.faint),
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  static String _fmtDay(String iso) {
    final d = DateTime.parse(iso);
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return days[d.weekday - 1];
  }
}

class _LogDialog extends StatefulWidget {
  const _LogDialog();

  @override
  State<_LogDialog> createState() => _LogDialogState();
}

class _LogDialogState extends State<_LogDialog> {
  // Indices of the two "Other" entries in the module-level [_kinds] list,
  // where the user types in their own activity name (tennis, padel, etc).
  static const _otherCardioIndex = 13;
  static const _otherRecoveryIndex = 22;

  int _selected = 0;
  String? _error;
  Set<String> _favorites = {};
  late final TextEditingController _minutesCtrl;
  late final TextEditingController _customNameCtrl;

  bool get _isOther =>
      _selected == _otherCardioIndex || _selected == _otherRecoveryIndex;

  @override
  void initState() {
    super.initState();
    _minutesCtrl = TextEditingController(text: '${_kinds[_selected].$3}');
    _customNameCtrl = TextEditingController();
    _ActivityFavorites.load().then((f) {
      if (mounted) setState(() => _favorites = f);
    });
  }

  Future<void> _toggleFavorite(String name) async {
    final updated = await _ActivityFavorites.toggle(name, _favorites);
    setState(() => _favorites = updated);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        duration: const Duration(seconds: 1),
        content: Text(updated.contains(name)
            ? 'Added $name to favorites'
            : 'Removed $name from favorites'),
      ));
    }
  }

  @override
  void dispose() {
    _minutesCtrl.dispose();
    _customNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Log activity',
          style: Theme.of(context).textTheme.titleLarge),
      content: SingleChildScrollView(
        child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('CARDIO',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [for (var i = 0; i < _cardioCount; i++) _buildChip(context, i)],
          ),
          const SizedBox(height: 16),
          Text('RECOVERY',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = _cardioCount; i < _kinds.length; i++) _buildChip(context, i),
            ],
          ),
          const SizedBox(height: 6),
          Text('Long-press an activity to add it to your favorites.',
              style: Theme.of(context).textTheme.labelSmall),
          if (_isOther) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _customNameCtrl,
              autofocus: true,
              decoration: const InputDecoration(
                  labelText: 'Activity name', hintText: 'e.g. Tennis, Padel'),
            ),
          ],
          const SizedBox(height: 16),
          TextField(
            controller: _minutesCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
                labelText: 'Minutes', suffixText: 'min', errorText: _error),
            onChanged: (_) {
              if (_error != null) setState(() => _error = null);
            },
          ),
        ],
        ),
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        TextButton(
          onPressed: () {
            final minutes = parseMinutes(_minutesCtrl.text);
            if (minutes == null) {
              setState(() => _error = 'Enter minutes, e.g. 45 or 43:59');
              return;
            }
            final label = _isOther && _customNameCtrl.text.trim().isNotEmpty
                ? _customNameCtrl.text.trim()
                : _kinds[_selected].$1;
            Navigator.pop(context, (_kinds[_selected].$2, minutes, label));
          },
          child: const Text('Save'),
        ),
      ],
    );
  }

  /// A selectable chip; long-press stars it as a favorite for one-tap
  /// quick-logging on the home screen. The two "Other" entries can't be
  /// favorited since quick-logging them would skip the custom name field.
  Widget _buildChip(BuildContext context, int i) {
    final c = context.colors;
    final name = _kinds[i].$1;
    final canFavorite = i != _otherCardioIndex && i != _otherRecoveryIndex;
    final isFavorite = canFavorite && _favorites.contains(name);
    return GestureDetector(
      onLongPress: canFavorite ? () => _toggleFavorite(name) : null,
      child: ChoiceChip(
        avatar: isFavorite ? Icon(Icons.star, size: 14, color: c.accent) : null,
        label: Text(name),
        selected: _selected == i,
        selectedColor: c.accent,
        labelStyle: TextStyle(color: _selected == i ? c.onAccent : c.muted),
        onSelected: (_) => setState(() {
          _selected = i;
          _minutesCtrl.text = '${_kinds[i].$3}';
        }),
      ),
    );
  }
}
