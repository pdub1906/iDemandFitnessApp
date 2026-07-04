import 'fitness_goal.dart';

export 'fitness_goal.dart';

class Exercise {
  final String id;
  final String name;
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;
  final Equipment equipment;

  /// Full-length demo video (e.g. a YouTube link).
  final String? videoUrl;

  /// Short looping clip showing the movement, for a quick at-a-glance cue.
  final String? animationUrl;

  /// Reference photos/clips for camera-angle-specific form checks.
  final String? frontViewUrl;
  final String? sideViewUrl;

  final String? instructions;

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
    this.equipment = Equipment.band,
    this.videoUrl,
    this.animationUrl,
    this.frontViewUrl,
    this.sideViewUrl,
    this.instructions,
    this.difficultyOverride,
    this.goals = const [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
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
      case Equipment.dumbbell:
      case Equipment.cable:
      case Equipment.machine:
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
}

extension EquipmentLabel on Equipment {
  String get label {
    switch (this) {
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
