import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../services/database_service.dart';

/// Holds the user's profile and persists it across launches via
/// [DatabaseService], so all persistence goes through one audited gateway
/// instead of this provider managing its own SharedPreferences calls.
class ProfileProvider extends ChangeNotifier {
  static const _kName = 'profile_name';
  static const _kGender = 'profile_gender';
  static const _kAge = 'profile_age';
  static const _kHeight = 'profile_height_in';
  static const _kWeight = 'profile_weight_lbs';
  static const _kGoal = 'profile_goal';
  static const _kTrainingFor = 'profile_training_for';
  static const _kExperience = 'profile_experience';
  static const _kEquipment = 'profile_equipment';
  static const _kCustomGoalName = 'profile_custom_goal_name';
  static const _kCustomEquipmentName = 'profile_custom_equipment_name';
  static const _kTargetDate = 'profile_target_date';
  static const _kReasonForTraining = 'profile_reason_for_training';
  static const _kTargetWeight = 'profile_target_weight_lbs';
  static const _kPreferredMinMinutes = 'profile_preferred_min_minutes';
  static const _kPreferredMaxMinutes = 'profile_preferred_max_minutes';
  static const _kPreferredDaysPerWeek = 'profile_preferred_days_per_week';
  static const _kInjuryAreas = 'profile_injury_areas';
  static const _kInjuryNotes = 'profile_injury_notes';

  UserProfile _profile = const UserProfile();
  UserProfile get profile => _profile;

  bool _loaded = false;
  bool get loaded => _loaded;

  ProfileProvider() {
    _load();
  }

  Future<void> _load() async {
    final db = DatabaseService.instance;
    final goalName = await db.kvGetString(_kGoal);
    final trainingForName = await db.kvGetString(_kTrainingFor);
    final experienceName = await db.kvGetString(_kExperience);
    final equipmentName = await db.kvGetString(_kEquipment);
    final targetDateRaw = await db.kvGetString(_kTargetDate);
    final genderName = await db.kvGetString(_kGender);
    _profile = UserProfile(
      name: await db.kvGetString(_kName) ?? '',
      gender: Gender.values.firstWhere((g) => g.name == genderName,
          orElse: () => Gender.male),
      age: await db.kvGetInt(_kAge),
      heightInches: await db.kvGetDouble(_kHeight),
      weightLbs: await db.kvGetDouble(_kWeight),
      goal: UserGoal.values.firstWhere((g) => g.name == goalName,
          orElse: () => UserGoal.generalFitness),
      trainingFor: TrainingFor.values.firstWhere(
          (t) => t.name == trainingForName,
          orElse: () => TrainingFor.generalFitness),
      experienceLevel: ExperienceLevel.values.firstWhere(
          (e) => e.name == experienceName,
          orElse: () => ExperienceLevel.beginner),
      equipment: EquipmentAvailable.values.firstWhere(
          (e) => e.name == equipmentName,
          orElse: () => EquipmentAvailable.fullGym),
      customGoalName: await db.kvGetString(_kCustomGoalName),
      customEquipmentName: await db.kvGetString(_kCustomEquipmentName),
      targetDate:
          targetDateRaw != null ? DateTime.tryParse(targetDateRaw) : null,
      reasonForTraining: await db.kvGetString(_kReasonForTraining),
      targetWeightLbs: await db.kvGetDouble(_kTargetWeight),
      preferredMinMinutes: await db.kvGetInt(_kPreferredMinMinutes),
      preferredMaxMinutes: await db.kvGetInt(_kPreferredMaxMinutes),
      preferredDaysPerWeek: await db.kvGetInt(_kPreferredDaysPerWeek),
      injuryAreas: (await db.kvGetString(_kInjuryAreas) ?? '')
          .split(',')
          .where((s) => s.isNotEmpty)
          .map((s) => InjuryArea.values.firstWhere((a) => a.name == s,
              orElse: () => InjuryArea.other))
          .toList(),
      injuryNotes: await db.kvGetString(_kInjuryNotes),
    );
    _loaded = true;
    notifyListeners();
  }

  Future<void> save(UserProfile profile) async {
    _profile = profile;
    notifyListeners();
    final db = DatabaseService.instance;
    await db.kvSetString(_kName, profile.name);
    await db.kvSetString(_kGender, profile.gender.name);
    await db.kvSetInt(_kAge, profile.age);
    await db.kvSetDouble(_kHeight, profile.heightInches);
    await db.kvSetDouble(_kWeight, profile.weightLbs);
    await db.kvSetString(_kGoal, profile.goal.name);
    await db.kvSetString(_kTrainingFor, profile.trainingFor.name);
    await db.kvSetString(_kExperience, profile.experienceLevel.name);
    await db.kvSetString(_kEquipment, profile.equipment.name);
    await db.kvSetString(_kCustomGoalName, profile.customGoalName);
    await db.kvSetString(_kCustomEquipmentName, profile.customEquipmentName);
    await db.kvSetString(_kTargetDate, profile.targetDate?.toIso8601String());
    await db.kvSetString(_kReasonForTraining, profile.reasonForTraining);
    await db.kvSetDouble(_kTargetWeight, profile.targetWeightLbs);
    await db.kvSetInt(_kPreferredMinMinutes, profile.preferredMinMinutes);
    await db.kvSetInt(_kPreferredMaxMinutes, profile.preferredMaxMinutes);
    await db.kvSetInt(_kPreferredDaysPerWeek, profile.preferredDaysPerWeek);
    await db.kvSetString(
        _kInjuryAreas, profile.injuryAreas.map((a) => a.name).join(','));
    await db.kvSetString(_kInjuryNotes, profile.injuryNotes);
  }
}
