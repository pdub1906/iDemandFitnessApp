import 'fitness_goal.dart';
import 'movement_pattern.dart';

export 'fitness_goal.dart';
export 'movement_pattern.dart' show MovementPattern;

class Exercise {
  final String id;
  final String name;
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;

  /// Muscles that brace/stabilize the movement without being a prime mover
  /// or a clear secondary mover — e.g. core anti-rotation during a
  /// single-arm row, or glute medius/ankle stabilization during a
  /// single-leg squat. Shown as a third, lighter tier on the muscle
  /// diagram. Most exercises have none (machine-supported or seated work
  /// needs no separate stabilization).
  final List<MuscleGroup> stabilizerMuscles;
  final Equipment equipment;

  /// If set, the exercise detail screen shows an animated iDemandFitness
  /// character performing this movement pattern instead of just video
  /// links. Pilot batch only — most exercises don't have one yet.
  final MovementPattern? movementPattern;

  /// Full-length demo video (e.g. a YouTube link).
  final String? videoUrl;

  /// Short looping clip showing the movement, for a quick at-a-glance cue.
  final String? animationUrl;

  /// Reference photos/clips for camera-angle-specific form checks.
  final String? frontViewUrl;
  final String? sideViewUrl;

  final String? instructions;

  /// Display-only exercise taxonomy for the Details panel (e.g. "Isolation"
  /// / "Compound", "Strength" / "Power", "Push" / "Pull" / "Static"). Not
  /// used for any filtering logic — optional, most exercises don't set
  /// these yet.
  final String? movementType;
  final String? mechanic;
  final String? force;

  /// Explicit difficulty override. Most exercises don't set this — see
  /// [difficulty], which falls back to a sensible default based on
  /// [equipment] (band/bodyweight = beginner, dumbbell/cable/machine =
  /// intermediate, barbell = advanced).
  final Difficulty? difficultyOverride;

  /// Which training goals this exercise serves. Defaults to general
  /// fitness + muscle gain, the two goals nearly every strength exercise
  /// supports; compound lifts add [FitnessGoal.strength] and
  /// circuit-friendly bodyweight/glute work adds [FitnessGoal.fatLoss].
  final List<FitnessGoal> goals;

  const Exercise({
    required this.id,
    required this.name,
    required this.primaryMuscles,
    this.secondaryMuscles = const [],
    this.stabilizerMuscles = const [],
    this.equipment = Equipment.band,
    this.videoUrl,
    this.animationUrl,
    this.frontViewUrl,
    this.sideViewUrl,
    this.instructions,
    this.difficultyOverride,
    this.goals = const [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    this.movementPattern,
    this.movementType,
    this.mechanic,
    this.force,
  });

  Difficulty get difficulty => difficultyOverride ?? _defaultDifficulty(equipment);

  /// [videoUrl] if a specific one is curated, otherwise a YouTube search
  /// for this exercise's proper form — so every exercise has a usable
  /// demo link even before curated video/animation/angle URLs exist.
  String get videoSearchUrl =>
      videoUrl ??
      'https://www.youtube.com/results?search_query=${Uri.encodeComponent('$name proper form exercise')}';

  static Difficulty _defaultDifficulty(Equipment equipment) {
    switch (equipment) {
      case Equipment.band:
      case Equipment.bodyweight:
        return Difficulty.beginner;
      case Equipment.cardio:
        return Difficulty.beginner;
      case Equipment.dumbbell:
      case Equipment.cable:
      case Equipment.machine:
      case Equipment.kettlebell:
      case Equipment.sliders:
        return Difficulty.intermediate;
      case Equipment.barbell:
        return Difficulty.advanced;
    }
  }
}

enum Difficulty { beginner, intermediate, advanced }

extension DifficultyLabel on Difficulty {
  String get label {
    switch (this) {
      case Difficulty.beginner:
        return 'Beginner';
      case Difficulty.intermediate:
        return 'Intermediate';
      case Difficulty.advanced:
        return 'Advanced';
    }
  }
}

enum MuscleGroup {
  chest,
  back,
  shoulders,
  biceps,
  triceps,
  forearms,
  core,
  quads,
  hamstrings,
  glutes,
  calves,
  // Finer-grained groups, layered on top of the broad ones above so
  // existing data/logic keeps working — an exercise can be tagged with
  // just "shoulders" or with the specific "frontDelts" it targets.
  abs,
  adductors,
  ankles,
  arms,
  feet,
  frontDelts,
  gluteMedius,
  hipAbductors,
  hipFlexors,
  hips,
  lats,
  lowerBack,
  lowerChest,
  midBack,
  neck,
  obliques,
  rearDelts,
  sideDelts,
  spine,
  tibialis,
  traps,
  upperBack,
  upperChest,
  upperTraps,
  wrists,
}

extension MuscleGroupLabel on MuscleGroup {
  String get label {
    switch (this) {
      case MuscleGroup.chest:
        return 'Chest';
      case MuscleGroup.back:
        return 'Back';
      case MuscleGroup.shoulders:
        return 'Shoulders';
      case MuscleGroup.biceps:
        return 'Biceps';
      case MuscleGroup.triceps:
        return 'Triceps';
      case MuscleGroup.forearms:
        return 'Forearms';
      case MuscleGroup.core:
        return 'Core';
      case MuscleGroup.quads:
        return 'Quads';
      case MuscleGroup.hamstrings:
        return 'Hamstrings';
      case MuscleGroup.glutes:
        return 'Glutes';
      case MuscleGroup.calves:
        return 'Calves';
      case MuscleGroup.abs:
        return 'Abs';
      case MuscleGroup.adductors:
        return 'Adductors';
      case MuscleGroup.ankles:
        return 'Ankles';
      case MuscleGroup.arms:
        return 'Arms';
      case MuscleGroup.feet:
        return 'Feet';
      case MuscleGroup.frontDelts:
        return 'Front Delts';
      case MuscleGroup.gluteMedius:
        return 'Glute Medius';
      case MuscleGroup.hipAbductors:
        return 'Hip Abductors';
      case MuscleGroup.hipFlexors:
        return 'Hip Flexors';
      case MuscleGroup.hips:
        return 'Hips';
      case MuscleGroup.lats:
        return 'Lats';
      case MuscleGroup.lowerBack:
        return 'Lower Back';
      case MuscleGroup.lowerChest:
        return 'Lower Chest';
      case MuscleGroup.midBack:
        return 'Mid Back';
      case MuscleGroup.neck:
        return 'Neck';
      case MuscleGroup.obliques:
        return 'Obliques';
      case MuscleGroup.rearDelts:
        return 'Rear Delts';
      case MuscleGroup.sideDelts:
        return 'Side Delts';
      case MuscleGroup.spine:
        return 'Spine';
      case MuscleGroup.tibialis:
        return 'Tibialis';
      case MuscleGroup.traps:
        return 'Traps';
      case MuscleGroup.upperBack:
        return 'Upper Back';
      case MuscleGroup.upperChest:
        return 'Upper Chest';
      case MuscleGroup.upperTraps:
        return 'Upper Traps';
      case MuscleGroup.wrists:
        return 'Wrists';
    }
  }
}

/// What's needed to perform the exercise — lets the picker filter by what
/// equipment is actually available (home bands vs. a full gym).
enum Equipment {
  band,
  bodyweight,
  dumbbell,
  barbell,
  machine,
  cable,
  kettlebell,

  /// Treadmill, bike, rower, stair climber, jump rope and similar.
  cardio,

  /// Gliding discs/towels used for core and hamstring work.
  sliders,
}

extension EquipmentLabel on Equipment {
  String get label {
    switch (this) {
      case Equipment.kettlebell:
        return 'Kettlebell';
      case Equipment.cardio:
        return 'Cardio Equipment';
      case Equipment.sliders:
        return 'Core Sliders';
      case Equipment.band:
        return 'Resistance Band';
      case Equipment.bodyweight:
        return 'Bodyweight';
      case Equipment.dumbbell:
        return 'Dumbbell';
      case Equipment.barbell:
        return 'Barbell';
      case Equipment.machine:
        return 'Machine';
      case Equipment.cable:
        return 'Cable';
    }
  }
}
