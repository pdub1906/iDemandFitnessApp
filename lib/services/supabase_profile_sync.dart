import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../models/user_profile.dart';

/// Pushes/pulls the user's profile to the `profiles` table in Supabase so
/// it can follow them across devices once they're signed in. Local storage
/// (via [DatabaseService]) stays the source of truth when signed out or
/// offline — this is purely additive sync, never required to use the app.
class SupabaseProfileSync {
  static bool get isAvailable =>
      SupabaseConfig.isConfigured && Supabase.instance.client.auth.currentUser != null;

  static SupabaseClient get _client => Supabase.instance.client;

  static Future<void> push(UserProfile profile) async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    await _client.from('profiles').upsert({
      'id': user.id,
      'name': profile.name,
      'age': profile.age,
      'height_inches': profile.heightInches,
      'weight_lbs': profile.weightLbs,
      'goal': profile.goal.name,
      'training_for': profile.trainingFor.name,
      'experience_level': profile.experienceLevel.name,
      'equipment': profile.equipment.name,
      'custom_goal_name': profile.customGoalName,
      'custom_equipment_name': profile.customEquipmentName,
      'target_date': profile.targetDate?.toIso8601String(),
      'reason_for_training': profile.reasonForTraining,
      'target_weight_lbs': profile.targetWeightLbs,
      'preferred_min_minutes': profile.preferredMinMinutes,
      'preferred_max_minutes': profile.preferredMaxMinutes,
      'preferred_days_per_week': profile.preferredDaysPerWeek,
      'injury_areas': profile.injuryAreas.map((a) => a.name).toList(),
      'injury_notes': profile.injuryNotes,
      'updated_at': DateTime.now().toIso8601String(),
    });
  }

  /// Returns the remote profile, or null if the user has never synced one.
  static Future<UserProfile?> pull() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    final row =
        await _client.from('profiles').select().eq('id', user.id).maybeSingle();
    if (row == null) return null;

    String? targetDateRaw = row['target_date'] as String?;
    return UserProfile(
      name: row['name'] as String? ?? '',
      age: row['age'] as int?,
      heightInches: (row['height_inches'] as num?)?.toDouble(),
      weightLbs: (row['weight_lbs'] as num?)?.toDouble(),
      goal: UserGoal.values.firstWhere(
          (g) => g.name == row['goal'],
          orElse: () => UserGoal.generalFitness),
      trainingFor: TrainingFor.values.firstWhere(
          (t) => t.name == row['training_for'],
          orElse: () => TrainingFor.generalFitness),
      experienceLevel: ExperienceLevel.values.firstWhere(
          (e) => e.name == row['experience_level'],
          orElse: () => ExperienceLevel.beginner),
      equipment: EquipmentAvailable.values.firstWhere(
          (e) => e.name == row['equipment'],
          orElse: () => EquipmentAvailable.fullGym),
      customGoalName: row['custom_goal_name'] as String?,
      customEquipmentName: row['custom_equipment_name'] as String?,
      targetDate: targetDateRaw != null ? DateTime.tryParse(targetDateRaw) : null,
      reasonForTraining: row['reason_for_training'] as String?,
      targetWeightLbs: (row['target_weight_lbs'] as num?)?.toDouble(),
      preferredMinMinutes: row['preferred_min_minutes'] as int?,
      preferredMaxMinutes: row['preferred_max_minutes'] as int?,
      preferredDaysPerWeek: row['preferred_days_per_week'] as int?,
      injuryAreas: ((row['injury_areas'] as List?) ?? const [])
          .map((a) => InjuryArea.values.firstWhere(
                (v) => v.name == a,
                orElse: () => InjuryArea.other,
              ))
          .toList(),
      injuryNotes: row['injury_notes'] as String?,
    );
  }
}
