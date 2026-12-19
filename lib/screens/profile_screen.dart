import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/user_profile.dart';
import '../providers/daily_tracker_provider.dart';
import '../providers/profile_provider.dart';
import '../providers/workout_provider.dart';
import '../theme/app_colors.dart';
import 'account_screen.dart';
import 'connected_apps_screen.dart';

/// Profile setup: name, age, height, weight, goal, training-for,
/// experience level, and available equipment. Persists via [ProfileProvider].
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // (label, min minutes, max minutes — null max means no upper bound)
  static const _durationRanges = [
    ('Under 30 min', 0, 30),
    ('30–45 min', 30, 45),
    ('45–60 min', 45, 60),
    ('60+ min', 60, null),
  ];

  late TextEditingController _firstNameCtrl;
  late TextEditingController _lastNameCtrl;
  late TextEditingController _ageCtrl;
  late TextEditingController _feetCtrl;
  late TextEditingController _inchesCtrl;
  late TextEditingController _cmCtrl;
  late TextEditingController _weightCtrl;
  late TextEditingController _targetWeightCtrl;
  late TextEditingController _customGoalCtrl;
  late TextEditingController _customEquipmentCtrl;
  late TextEditingController _reasonCtrl;
  late TextEditingController _injuryNotesCtrl;

  late Gender _gender;
  late UserGoal _goal;
  late TrainingFor _trainingFor;
  late ExperienceLevel _experience;
  late EquipmentAvailable _equipment;
  late bool _heightMetric;
  DateTime? _targetDate;
  int? _preferredMinMinutes;
  int? _preferredMaxMinutes;
  int? _preferredDaysPerWeek;
  late Set<InjuryArea> _injuryAreas;

  bool _initialized = false;

  void _initFrom(UserProfile p, WeightUnit unit) {
    if (_initialized) return;
    _initialized = true;
    _heightMetric = unit == WeightUnit.kg;

    final nameParts = p.name.trim().split(RegExp(r'\s+'));
    final firstName = nameParts.isEmpty || p.name.trim().isEmpty ? '' : nameParts.first;
    final lastName = nameParts.length > 1 ? nameParts.sublist(1).join(' ') : '';
    _firstNameCtrl = TextEditingController(text: firstName);
    _lastNameCtrl = TextEditingController(text: lastName);
    _ageCtrl = TextEditingController(text: p.age?.toString() ?? '');

    final totalIn = p.heightInches;
    if (totalIn == null) {
      _feetCtrl = TextEditingController();
      _inchesCtrl = TextEditingController();
      _cmCtrl = TextEditingController();
    } else {
      final feet = totalIn ~/ 12;
      final inches = totalIn - feet * 12;
      _feetCtrl = TextEditingController(text: feet.toString());
      _inchesCtrl = TextEditingController(text: inches.toStringAsFixed(0));
      _cmCtrl = TextEditingController(text: (totalIn * 2.54).toStringAsFixed(1));
    }

    final weightDisplay = p.weightLbs == null
        ? ''
        : (unit == WeightUnit.kg ? p.weightLbs! / 2.20462 : p.weightLbs!)
            .toStringAsFixed(1);
    _weightCtrl = TextEditingController(text: weightDisplay);
    final targetWeightDisplay = p.targetWeightLbs == null
        ? ''
        : (unit == WeightUnit.kg ? p.targetWeightLbs! / 2.20462 : p.targetWeightLbs!)
            .toStringAsFixed(1);
    _targetWeightCtrl = TextEditingController(text: targetWeightDisplay);
    _customGoalCtrl = TextEditingController(text: p.customGoalName ?? '');
    _customEquipmentCtrl = TextEditingController(text: p.customEquipmentName ?? '');
    _reasonCtrl = TextEditingController(text: p.reasonForTraining ?? '');
    _injuryNotesCtrl = TextEditingController(text: p.injuryNotes ?? '');
    _targetDate = p.targetDate;
    _gender = p.gender;
    _goal = p.goal;
    _trainingFor = p.trainingFor;
    _experience = p.experienceLevel;
    _equipment = p.equipment;
    _preferredMinMinutes = p.preferredMinMinutes;
    _preferredMaxMinutes = p.preferredMaxMinutes;
    _preferredDaysPerWeek = p.preferredDaysPerWeek;
    _injuryAreas = p.injuryAreas.toSet();
  }

  @override
  void dispose() {
    _firstNameCtrl.dispose();
    _lastNameCtrl.dispose();
    _ageCtrl.dispose();
    _feetCtrl.dispose();
    _inchesCtrl.dispose();
    _cmCtrl.dispose();
    _weightCtrl.dispose();
    _targetWeightCtrl.dispose();
    _customGoalCtrl.dispose();
    _customEquipmentCtrl.dispose();
    _reasonCtrl.dispose();
    _injuryNotesCtrl.dispose();
    super.dispose();
  }

  /// Switches Height between Imperial (ft/in) and Metric (cm), converting
  /// whatever's already typed. Independent of the weight unit.
  void _setHeightMetric(bool metric) {
    if (metric == _heightMetric) return;

    if (metric) {
      // ft/in -> cm
      final feet = double.tryParse(_feetCtrl.text) ?? 0;
      final inches = double.tryParse(_inchesCtrl.text) ?? 0;
      final totalIn = feet * 12 + inches;
      if (totalIn > 0) _cmCtrl.text = (totalIn * 2.54).toStringAsFixed(1);
    } else {
      // cm -> ft/in
      final cm = double.tryParse(_cmCtrl.text);
      if (cm != null) {
        final totalIn = cm / 2.54;
        final feet = totalIn ~/ 12;
        _feetCtrl.text = feet.toString();
        _inchesCtrl.text = (totalIn - feet * 12).toStringAsFixed(0);
      }
    }

    setState(() => _heightMetric = metric);
  }

  /// Switches Weight between lbs and kg, converting what's typed.
  /// Independent of the height unit. Also flips the app-wide weight unit
  /// (used elsewhere for workout weights) so there's one source of truth.
  void _setWeightMetric(bool metric, WeightUnit currentUnit) {
    final alreadyMetric = currentUnit == WeightUnit.kg;
    if (metric == alreadyMetric) return;

    final factor = metric ? 1 / 2.20462 : 2.20462; // lbs->kg or kg->lbs
    final weight = double.tryParse(_weightCtrl.text);
    if (weight != null) _weightCtrl.text = (weight * factor).toStringAsFixed(1);
    final targetWeight = double.tryParse(_targetWeightCtrl.text);
    if (targetWeight != null) {
      _targetWeightCtrl.text = (targetWeight * factor).toStringAsFixed(1);
    }
    context.read<WorkoutProvider>().toggleUnit();
  }

  double? get _heightInches {
    if (_heightMetric) {
      final cm = double.tryParse(_cmCtrl.text);
      return cm == null ? null : cm / 2.54;
    }
    final feet = double.tryParse(_feetCtrl.text);
    final inches = double.tryParse(_inchesCtrl.text);
    if (feet == null && inches == null) return null;
    return (feet ?? 0) * 12 + (inches ?? 0);
  }

  Future<void> _save(WeightUnit unit) async {
    final weightInput = double.tryParse(_weightCtrl.text);
    final weightLbs = weightInput == null
        ? null
        : (unit == WeightUnit.kg ? weightInput * 2.20462 : weightInput);
    final targetWeightInput = double.tryParse(_targetWeightCtrl.text);
    final targetWeightLbs = targetWeightInput == null
        ? null
        : (unit == WeightUnit.kg ? targetWeightInput * 2.20462 : targetWeightInput);
    final profile = UserProfile(
      name: '${_firstNameCtrl.text.trim()} ${_lastNameCtrl.text.trim()}'.trim(),
      gender: _gender,
      age: int.tryParse(_ageCtrl.text),
      heightInches: _heightInches,
      weightLbs: weightLbs,
      targetWeightLbs: targetWeightLbs,
      goal: _goal,
      trainingFor: _trainingFor,
      experienceLevel: _experience,
      equipment: _equipment,
      customGoalName: _customGoalCtrl.text.trim(),
      customEquipmentName: _customEquipmentCtrl.text.trim(),
      targetDate: _targetDate,
      reasonForTraining: _reasonCtrl.text.trim(),
      preferredMinMinutes: _preferredMinMinutes,
      preferredMaxMinutes: _preferredMaxMinutes,
      preferredDaysPerWeek: _preferredDaysPerWeek,
      injuryAreas: _injuryAreas.toList(),
      injuryNotes: _injuryNotesCtrl.text.trim().isEmpty ? null : _injuryNotesCtrl.text.trim(),
    );
    await context.read<ProfileProvider>().save(profile);
    if (!mounted) return;
    final recommendedProtein = profile.recommendedProteinGrams;
    if (recommendedProtein != null) {
      await context.read<DailyTrackerProvider>().setGoals(proteinGrams: recommendedProtein);
    }
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(recommendedProtein == null
            ? 'Profile saved'
            : 'Profile saved · protein goal set to ${recommendedProtein}g/day')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final unit = context.watch<WorkoutProvider>().weightUnit;
    final profileProvider = context.watch<ProfileProvider>();
    if (!profileProvider.loaded) {
      return const Center(child: CircularProgressIndicator());
    }
    _initFrom(profileProvider.profile, unit);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Profile', style: Theme.of(context).textTheme.displaySmall),
                    const SizedBox(height: 4),
                    Text('Tell us about yourself so workouts fit you.',
                        style: Theme.of(context).textTheme.bodyMedium),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ConnectedAppsScreen()),
                ),
                icon: Icon(Icons.watch_outlined, color: c.muted, size: 26),
                tooltip: 'Connected Apps',
              ),
              IconButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AccountScreen()),
                ),
                icon: Icon(Icons.account_circle_outlined, color: c.muted, size: 26),
                tooltip: 'Account & Sync',
              ),
            ],
          ),
          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: _Field(
                    label: 'First Name', child: TextField(controller: _firstNameCtrl)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _Field(
                    label: 'Last Name', child: TextField(controller: _lastNameCtrl)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _Field(
                  label: 'Age',
                  child: TextField(
                    controller: _ageCtrl,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Text('Height', style: Theme.of(context).textTheme.bodyMedium),
              const Spacer(),
              _UnitToggle(
                metric: _heightMetric,
                metricLabel: 'cm',
                imperialLabel: 'ft / in',
                onChanged: _setHeightMetric,
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (_heightMetric)
            _Field(
              label: 'Height (cm)',
              child: TextField(
                controller: _cmCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            )
          else
            Row(
              children: [
                Expanded(
                  child: _Field(
                    label: 'Height (ft)',
                    child: TextField(
                      controller: _feetCtrl,
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _Field(
                    label: 'Height (in)',
                    child: TextField(
                      controller: _inchesCtrl,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    ),
                  ),
                ),
              ],
            ),
          const SizedBox(height: 16),

          Row(
            children: [
              Text('Weight', style: Theme.of(context).textTheme.bodyMedium),
              const Spacer(),
              _UnitToggle(
                metric: unit == WeightUnit.kg,
                metricLabel: 'kg',
                imperialLabel: 'lb',
                onChanged: (m) => _setWeightMetric(m, unit),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _Field(
            label: 'Weight (${unit == WeightUnit.kg ? 'kg' : 'lbs'})',
            child: TextField(
              controller: _weightCtrl,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
          ),
          const SizedBox(height: 16),

          _Field(
            label: 'Goal',
            child: DropdownButtonFormField<UserGoal>(
              initialValue: _goal,
              decoration: const InputDecoration(border: InputBorder.none),
              items: [
                for (final g in UserGoal.values)
                  DropdownMenuItem(value: g, child: Text(g.label)),
              ],
              onChanged: (v) => setState(() => _goal = v!),
            ),
          ),
          if (_goal == UserGoal.buildMuscle || _goal == UserGoal.loseFat) ...[
            const SizedBox(height: 16),
            _Field(
              label: 'Target Weight (${unit == WeightUnit.kg ? 'kg' : 'lbs'})'
                  ' — the weight you\'re working toward',
              child: TextField(
                controller: _targetWeightCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
              ),
            ),
          ],
          const SizedBox(height: 16),

          _Field(
            label: 'Training For',
            child: DropdownButtonFormField<TrainingFor>(
              initialValue: _trainingFor,
              decoration: const InputDecoration(border: InputBorder.none),
              items: [
                for (final t in TrainingFor.values)
                  DropdownMenuItem(value: t, child: Text(t.label)),
              ],
              onChanged: (v) => setState(() => _trainingFor = v!),
            ),
          ),
          if (_goal == UserGoal.customGoal || _trainingFor == TrainingFor.customEvent) ...[
            const SizedBox(height: 16),
            _Field(label: 'Custom Goal Name', child: TextField(controller: _customGoalCtrl)),
            const SizedBox(height: 16),
            _Field(
              label: 'Target Date',
              child: InkWell(
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: _targetDate ?? DateTime.now(),
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365 * 5)),
                  );
                  if (picked != null) setState(() => _targetDate = picked);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    _targetDate == null
                        ? 'Tap to set a date'
                        : '${_targetDate!.month}/${_targetDate!.day}/${_targetDate!.year}',
                    style: TextStyle(
                      color: _targetDate == null ? context.colors.faint : context.colors.ink,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _Field(
                label: 'Reason for Training',
                child: TextField(controller: _reasonCtrl, maxLines: 2)),
          ],
          const SizedBox(height: 16),

          _Field(
            label: 'Gender',
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final g in Gender.values)
                    ChoiceChip(
                      label: Text(g.label),
                      selected: _gender == g,
                      selectedColor: c.accent,
                      labelStyle: TextStyle(
                        color: _gender == g ? c.onAccent : c.muted,
                      ),
                      onSelected: (_) => setState(() => _gender = g),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          _Field(
            label: 'Experience Level',
            child: DropdownButtonFormField<ExperienceLevel>(
              initialValue: _experience,
              decoration: const InputDecoration(border: InputBorder.none),
              items: [
                for (final e in ExperienceLevel.values)
                  DropdownMenuItem(value: e, child: Text(e.label)),
              ],
              onChanged: (v) => setState(() => _experience = v!),
            ),
          ),
          const SizedBox(height: 16),

          _Field(
            label: 'Equipment Available',
            child: DropdownButtonFormField<EquipmentAvailable>(
              initialValue: _equipment,
              decoration: const InputDecoration(border: InputBorder.none),
              items: [
                for (final e in EquipmentAvailable.values)
                  DropdownMenuItem(value: e, child: Text(e.label)),
              ],
              onChanged: (v) => setState(() => _equipment = v!),
            ),
          ),
          if (_equipment == EquipmentAvailable.customEquipment) ...[
            const SizedBox(height: 16),
            _Field(label: 'Custom Equipment Name', child: TextField(controller: _customEquipmentCtrl)),
          ],
          const SizedBox(height: 16),

          _Field(
            label: 'Injuries / Limitations',
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final area in InjuryArea.values)
                    FilterChip(
                      label: Text(area.label),
                      selected: _injuryAreas.contains(area),
                      selectedColor: c.accent,
                      labelStyle: TextStyle(
                        color: _injuryAreas.contains(area) ? c.onAccent : c.muted,
                      ),
                      onSelected: (selected) => setState(() {
                        if (selected) {
                          _injuryAreas.add(area);
                        } else {
                          _injuryAreas.remove(area);
                        }
                      }),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _Field(
            label: 'Injury Notes (optional)',
            child: TextField(
              controller: _injuryNotesCtrl,
              maxLines: 2,
              decoration: const InputDecoration(
                hintText: 'e.g. avoid overhead pressing, bad left knee on lunges',
              ),
            ),
          ),
          const SizedBox(height: 16),

          _Field(
            label: 'Preferred Workout Length',
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final r in _durationRanges)
                    ChoiceChip(
                      label: Text(r.$1),
                      selected: _preferredMinMinutes == r.$2 &&
                          _preferredMaxMinutes == r.$3,
                      selectedColor: c.accent,
                      labelStyle: TextStyle(
                        color: _preferredMinMinutes == r.$2 && _preferredMaxMinutes == r.$3
                            ? c.onAccent
                            : c.muted,
                      ),
                      onSelected: (_) => setState(() {
                        _preferredMinMinutes = r.$2;
                        _preferredMaxMinutes = r.$3;
                      }),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          _Field(
            label: 'Preferred Days Per Week',
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (var d = 1; d <= 7; d++)
                    ChoiceChip(
                      label: Text('$d'),
                      selected: _preferredDaysPerWeek == d,
                      selectedColor: c.accent,
                      labelStyle: TextStyle(
                        color: _preferredDaysPerWeek == d ? c.onAccent : c.muted,
                      ),
                      onSelected: (_) => setState(() => _preferredDaysPerWeek = d),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          _Field(
            label: 'Rest Timer Style',
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Builder(builder: (context) {
                final workoutProvider = context.watch<WorkoutProvider>();
                final current = workoutProvider.restTimerPreference;
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final pref in RestTimerPreference.values)
                      ChoiceChip(
                        label: Text(pref.label),
                        selected: current == pref,
                        selectedColor: c.accent,
                        labelStyle: TextStyle(
                          color: current == pref ? c.onAccent : c.muted,
                        ),
                        onSelected: (_) => workoutProvider.setRestTimerPreference(pref),
                      ),
                  ],
                );
              }),
            ),
          ),
          const SizedBox(height: 28),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _save(unit),
              child: const Text('Save Profile'),
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: GestureDetector(
              onTap: () => launchUrl(
                Uri.https('www.idemandfitness.com', ''),
                mode: LaunchMode.externalApplication,
              ),
              child: Text('www.idemandfitness.com',
                  style: TextStyle(
                    color: c.accent,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  )),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text('App version 1.0.0',
                style: TextStyle(color: c.faint, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _UnitToggle extends StatelessWidget {
  final bool metric;
  final String metricLabel;
  final String imperialLabel;
  final ValueChanged<bool> onChanged;
  const _UnitToggle({
    required this.metric,
    required this.metricLabel,
    required this.imperialLabel,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: c.fill,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _UnitOption(
            label: imperialLabel,
            active: !metric,
            onTap: () => onChanged(false),
          ),
          _UnitOption(
            label: metricLabel,
            active: metric,
            onTap: () => onChanged(true),
          ),
        ],
      ),
    );
  }
}

class _UnitOption extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _UnitOption({required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active ? c.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? c.onAccent : c.muted,
          ),
        ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  final String label;
  final Widget child;
  const _Field({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: c.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(label,
                style: TextStyle(fontSize: 11, color: c.muted, letterSpacing: 0.6)),
          ),
          child,
        ],
      ),
    );
  }
}
