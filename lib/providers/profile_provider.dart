import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

/// Holds the user's profile and persists it across launches.
class ProfileProvider extends ChangeNotifier {
  static const _kName = 'profile_name';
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

  UserProfile _profile = const UserProfile();
  UserProfile get profile => _profile;

  bool _loaded = false;
  bool get loaded => _loaded;

  ProfileProvider() {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    _profile = UserProfile(
      name: prefs.getString(_kName) ?? '',
      age: prefs.getInt(_kAge),
      heightInches: prefs.getDouble(_kHeight),
      weightLbs: prefs.getDouble(_kWeight),
      goal: UserGoal.values.firstWhere(
          (g) => g.name == prefs.getString(_kGoal),
          orElse: () => UserGoal.generalFitness),
      trainingFor: TrainingFor.values.firstWhere(
          (t) => t.name == prefs.getString(_kTrainingFor),
          orElse: () => TrainingFor.generalFitness),
      experienceLevel: ExperienceLevel.values.firstWhere(
          (e) => e.name == prefs.getString(_kExperience),
          orElse: () => ExperienceLevel.beginner),
      equipment: EquipmentAvailable.values.firstWhere(
          (e) => e.name == prefs.getString(_kEquipment),
          orElse: () => EquipmentAvailable.fullGym),
      customGoalName: prefs.getString(_kCustomGoalName),
      customEquipmentName: prefs.getString(_kCustomEquipmentName),
      targetDate: prefs.containsKey(_kTargetDate)
          ? DateTime.tryParse(prefs.getString(_kTargetDate) ?? '')
          : null,
      reasonForTraining: prefs.getString(_kReasonForTraining),
      targetWeightLbs: prefs.getDouble(_kTargetWeight),
    );
    _loaded = true;
    notifyListeners();
  }

  Future<void> save(UserProfile profile) async {
    _profile = profile;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kName, profile.name);
    if (profile.age != null) await prefs.setInt(_kAge, profile.age!);
    if (profile.heightInches != null) await prefs.setDouble(_kHeight, profile.heightInches!);
    if (profile.weightLbs != null) await prefs.setDouble(_kWeight, profile.weightLbs!);
    await prefs.setString(_kGoal, profile.goal.name);
    await prefs.setString(_kTrainingFor, profile.trainingFor.name);
    await prefs.setString(_kExperience, profile.experienceLevel.name);
    await prefs.setString(_kEquipment, profile.equipment.name);
    await prefs.setString(_kCustomGoalName, profile.customGoalName ?? '');
    await prefs.setString(_kCustomEquipmentName, profile.customEquipmentName ?? '');
    if (profile.targetDate != null) {
      await prefs.setString(_kTargetDate, profile.targetDate!.toIso8601String());
    } else {
      await prefs.remove(_kTargetDate);
    }
    await prefs.setString(_kReasonForTraining, profile.reasonForTraining ?? '');
    if (profile.targetWeightLbs != null) {
      await prefs.setDouble(_kTargetWeight, profile.targetWeightLbs!);
    } else {
      await prefs.remove(_kTargetWeight);
    }
  }
}
