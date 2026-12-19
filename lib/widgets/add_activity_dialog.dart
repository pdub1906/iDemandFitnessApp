import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/program.dart';
import '../theme/app_colors.dart';
import '../utils/minutes_input.dart';

/// Dialog to pick a cardio or recovery activity and a minutes target.
/// Pops with a new [PlannedActivity], or null on cancel.
class AddActivityDialog extends StatefulWidget {
  const AddActivityDialog({super.key});

  @override
  State<AddActivityDialog> createState() => _AddActivityDialogState();
}

class _AddActivityDialogState extends State<AddActivityDialog> {
  static const _uuid = Uuid();

  static const _defaults = {
    ActivityType.walk: 30,
    ActivityType.inclineWalk: 30,
    ActivityType.run: 25,
    ActivityType.jog: 25,
    ActivityType.sprintIntervals: 20,
    ActivityType.treadmill: 30,
    ActivityType.stairMaster: 20,
    ActivityType.cycling: 30,
    ActivityType.elliptical: 30,
    ActivityType.swim: 30,
    ActivityType.rowing: 20,
    ActivityType.hiking: 45,
    ActivityType.barrys: 50,
    ActivityType.otherCardio: 30,
    ActivityType.sauna: 15,
    ActivityType.coldPlunge: 3,
    ActivityType.steamRoom: 12,
    ActivityType.stretching: 10,
    ActivityType.mobility: 12,
    ActivityType.foamRolling: 10,
    ActivityType.massage: 25,
    ActivityType.yoga: 25,
    ActivityType.otherRecovery: 20,
  };

  static const _cardioTypes = [
    ActivityType.walk,
    ActivityType.inclineWalk,
    ActivityType.run,
    ActivityType.jog,
    ActivityType.sprintIntervals,
    ActivityType.treadmill,
    ActivityType.stairMaster,
    ActivityType.cycling,
    ActivityType.elliptical,
    ActivityType.swim,
    ActivityType.rowing,
    ActivityType.hiking,
    ActivityType.barrys,
    ActivityType.otherCardio,
  ];

  static const _recoveryTypes = [
    ActivityType.sauna,
    ActivityType.coldPlunge,
    ActivityType.steamRoom,
    ActivityType.stretching,
    ActivityType.mobility,
    ActivityType.foamRolling,
    ActivityType.massage,
    ActivityType.yoga,
    ActivityType.otherRecovery,
  ];

  ActivityType _type = ActivityType.walk;
  String? _error;
  late final TextEditingController _minutesCtrl;
  late final TextEditingController _customNameCtrl;

  bool get _isOther =>
      _type == ActivityType.otherCardio || _type == ActivityType.otherRecovery;

  @override
  void initState() {
    super.initState();
    _minutesCtrl = TextEditingController(text: '${_defaults[_type]}');
    _customNameCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _minutesCtrl.dispose();
    _customNameCtrl.dispose();
    super.dispose();
  }

  static String _label(ActivityType t) =>
      PlannedActivity(id: '', type: t, minutes: 0).label;

  Widget _chipRow(List<ActivityType> types) {
    final c = context.colors;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final t in types)
          ChoiceChip(
            label: Text(_label(t)),
            selected: _type == t,
            selectedColor: c.accent,
            labelStyle: TextStyle(color: _type == t ? c.onAccent : c.muted),
            onSelected: (_) => setState(() {
              _type = t;
              _minutesCtrl.text = '${_defaults[t]}';
            }),
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Add activity',
        style: Theme.of(context).textTheme.titleLarge,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CARDIO',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            _chipRow(_cardioTypes),
            const SizedBox(height: 16),
            Text(
              'RECOVERY',
              style: Theme.of(
                context,
              ).textTheme.labelSmall?.copyWith(letterSpacing: 1.0),
            ),
            const SizedBox(height: 8),
            _chipRow(_recoveryTypes),
            if (_isOther) ...[
              const SizedBox(height: 16),
              TextField(
                controller: _customNameCtrl,
                decoration: const InputDecoration(labelText: 'Activity name'),
              ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: _minutesCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Minutes',
                suffixText: 'min',
                errorText: _error,
              ),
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
          child: const Text('Cancel'),
        ),
        TextButton(
          onPressed: () {
            final minutes = parseMinutes(_minutesCtrl.text);
            if (minutes == null) {
              setState(() => _error = 'Enter minutes, e.g. 45 or 43:59');
              return;
            }
            Navigator.pop(
              context,
              PlannedActivity(
                id: _uuid.v4(),
                type: _type,
                minutes: minutes,
                customLabel: _isOther ? _customNameCtrl.text : null,
              ),
            );
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
