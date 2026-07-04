import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../theme/app_colors.dart';
import '../utils/minutes_input.dart';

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

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = DatabaseService.instance;
    final cardio = await db.getCardioEntriesThisWeek();
    final sauna = await db.getSaunaEntriesThisWeek();
    if (mounted) {
      setState(() {
        _cardio = cardio;
        _sauna = sauna;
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
      await _load();
    }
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
  // Cardio entries first, then recovery — the two groups are rendered
  // separately below but share this one indexed list.
  static const _kinds = [
    ('Walk', 'cardio', 30),
    ('Run', 'cardio', 25),
    ('Jog', 'cardio', 25),
    ('StairMaster', 'cardio', 20),
    ('Cycling', 'cardio', 30),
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
  static const _cardioCount = 10; // includes Barry's and the "Other" cardio entry
  // Indices of the two "Other" entries above, where the user types in
  // their own activity name (tennis, padel, anything not in the list).
  static const _otherCardioIndex = 9;
  static const _otherRecoveryIndex = 18;

  int _selected = 0;
  String? _error;
  late final TextEditingController _minutesCtrl;
  late final TextEditingController _customNameCtrl;

  bool get _isOther =>
      _selected == _otherCardioIndex || _selected == _otherRecoveryIndex;

  @override
  void initState() {
    super.initState();
    _minutesCtrl = TextEditingController(text: '${_kinds[_selected].$3}');
    _customNameCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _minutesCtrl.dispose();
    _customNameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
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
            children: [
              for (var i = 0; i < _cardioCount; i++)
                ChoiceChip(
                  label: Text(_kinds[i].$1),
                  selected: _selected == i,
                  selectedColor: c.accent,
                  labelStyle: TextStyle(
                      color: _selected == i
                          ? c.onAccent
                          : c.muted),
                  onSelected: (_) => setState(() {
                    _selected = i;
                    _minutesCtrl.text = '${_kinds[i].$3}';
                  }),
                ),
            ],
          ),
          const SizedBox(height: 16),
          Text('RECOVERY',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(letterSpacing: 1.0)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (var i = _cardioCount; i < _kinds.length; i++)
                ChoiceChip(
                  label: Text(_kinds[i].$1),
                  selected: _selected == i,
                  selectedColor: c.accent,
                  labelStyle: TextStyle(
                      color: _selected == i
                          ? c.onAccent
                          : c.muted),
                  onSelected: (_) => setState(() {
                    _selected = i;
                    _minutesCtrl.text = '${_kinds[i].$3}';
                  }),
                ),
            ],
          ),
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
}
