import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_config.dart';
import '../models/movement_pattern.dart';

/// Fetches animated-character pose data from the `movement_patterns`
/// Supabase table, so it can be tweaked without an app release. Falls back
/// to the hardcoded [movementDefinitions] whenever Supabase isn't
/// configured, the fetch fails, or the app is offline — the animation
/// always has something to show immediately, remote data is purely an
/// enhancement layered on top.
class MovementPatternSync {
  static Map<MovementPattern, MovementDefinition>? _cache;

  static Future<Map<MovementPattern, MovementDefinition>> load() async {
    if (_cache != null) return _cache!;
    if (!SupabaseConfig.isConfigured) return movementDefinitions;

    try {
      final rows = await Supabase.instance.client
          .from('movement_patterns')
          .select()
          .timeout(const Duration(seconds: 4));

      final result = <MovementPattern, MovementDefinition>{};
      for (final row in rows as List) {
        final pattern = MovementPattern.values.firstWhere(
          (p) => p.name == row['pattern'],
          orElse: () => MovementPattern.squat,
        );
        result[pattern] = MovementDefinition(
          start: BodyPose(
            torsoLean: (row['start_torso_lean'] as num).toDouble(),
            armAngle: (row['start_arm_angle'] as num).toDouble(),
            elbowBend: (row['start_elbow_bend'] as num).toDouble(),
            hipAngle: (row['start_hip_angle'] as num).toDouble(),
            kneeBend: (row['start_knee_bend'] as num).toDouble(),
          ),
          end: BodyPose(
            torsoLean: (row['end_torso_lean'] as num).toDouble(),
            armAngle: (row['end_arm_angle'] as num).toDouble(),
            elbowBend: (row['end_elbow_bend'] as num).toDouble(),
            hipAngle: (row['end_hip_angle'] as num).toDouble(),
            kneeBend: (row['end_knee_bend'] as num).toDouble(),
          ),
          cue: row['cue'] as String? ?? '',
        );
      }
      // Any pattern missing from the remote table (not yet added there)
      // still works via the local default.
      for (final p in MovementPattern.values) {
        result.putIfAbsent(p, () => movementDefinitions[p]!);
      }
      _cache = result;
      return result;
    } catch (_) {
      return movementDefinitions;
    }
  }
}
