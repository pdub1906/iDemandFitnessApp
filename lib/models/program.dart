import 'exercise.dart';
import 'workout_category.dart';

export 'fitness_goal.dart';
export 'workout_category.dart';

enum UserLevel { noob, beginner, intermediate, advanced }

enum StretchPhase { warmUp, coolDown }

/// The five sub-phases of a structured warm-up. Not every workout needs
/// all five — CNS Prep in particular is reserved for power/athletic days.
enum WarmUpPhase { generalHeat, mobility, activation, movementPrep, cnsPrep }

extension WarmUpPhaseLabel on WarmUpPhase {
  String get label {
    switch (this) {
      case WarmUpPhase.generalHeat:
        return 'General Heat';
      case WarmUpPhase.mobility:
        return 'Mobility';
      case WarmUpPhase.activation:
        return 'Activation';
      case WarmUpPhase.movementPrep:
        return 'Movement Prep';
      case WarmUpPhase.cnsPrep:
        return 'CNS Prep';
    }
  }
}

class StretchStep {
  final String name;
  final int durationSeconds;
  final StretchPhase phase;

  /// Which warm-up sub-phase this belongs to. Only set when
  /// [phase] is [StretchPhase.warmUp] — cooldown steps don't sub-categorize.
  final WarmUpPhase? warmUpPhase;
  final String? instructions;
  final String? videoUrl;

  const StretchStep({
    required this.name,
    required this.durationSeconds,
    required this.phase,
    this.warmUpPhase,
    this.instructions,
    this.videoUrl,
  });
}

/// Every workout's warm-up leads with a few minutes of easy cardio to
/// raise heart rate and body temperature (General Heat), before the
/// day's mobility/activation/movement-prep work. See [WorkoutDay.fullWarmUp].
const cardioWarmUpStep = StretchStep(
  name: 'Easy Cardio Warm-Up',
  durationSeconds: 300,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.generalHeat,
  instructions:
      '5 minutes of easy walking, cycling, or rowing to raise your heart '
      'rate and body temperature before you start.',
);

// ─── Reusable warm-up steps, shared across programs ──────────────────────────
// Mixed and matched per workout day based on which muscles it trains and
// how explosive the session is — see each program's warmUpStretches.

const mobilityUpperStep = StretchStep(
  name: 'Arm Circles & Chest Opener',
  durationSeconds: 60,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.mobility,
  instructions:
      'Big slow arm circles, 10 each direction, then clasp your hands '
      'behind your back and lift them away from your body to open the chest and shoulders.',
);

const mobilityLowerStep = StretchStep(
  name: 'Hip Circles & Leg Swings',
  durationSeconds: 60,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.mobility,
  instructions:
      'Big slow hip circles, 5 each direction, then controlled forward/back '
      'and side-to-side leg swings holding onto something for balance.',
);

const mobilityFullBodyStep = StretchStep(
  name: "World's Greatest Stretch",
  durationSeconds: 60,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.mobility,
  instructions:
      'From a lunge position, drop your back knee down, rotate your torso '
      'and reach the same-side arm to the ceiling, then straighten the front leg to '
      'stretch the hamstring. Flow through it slowly, 3-4 reps each side.',
);

const activationUpperStep = StretchStep(
  name: 'Band Pull-Aparts & Face Pulls',
  durationSeconds: 45,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.activation,
  instructions:
      'Light band, 15 pull-aparts and 15 face pulls — wake up the rear '
      'delts and upper back before pressing or pulling heavy.',
);

const activationLowerStep = StretchStep(
  name: 'Glute Bridges & Bodyweight Squats',
  durationSeconds: 45,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.activation,
  instructions:
      '10 glute bridges and 10 bodyweight squats, slow and controlled — '
      'get the glutes and quads firing before loading up.',
);

const activationCoreStep = StretchStep(
  name: 'Dead Bugs',
  durationSeconds: 45,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.activation,
  instructions:
      '10 reps each side, slow and controlled — brace your core and keep '
      'your lower back flat on the floor throughout.',
);

const movementPrepUpperStep = StretchStep(
  name: 'Light Press & Row Reps',
  durationSeconds: 45,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.movementPrep,
  instructions:
      'A few light reps of today\'s main pressing and pulling pattern with '
      'an empty bar, light dumbbells, or a light band — rehearse the groove before loading up.',
);

const movementPrepLowerStep = StretchStep(
  name: 'Bodyweight Squat Reps',
  durationSeconds: 45,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.movementPrep,
  instructions:
      '8-10 slow bodyweight squats, focusing on depth and knee tracking — '
      'rehearse today\'s squat pattern before adding load.',
);

const cnsPrepExplosiveStep = StretchStep(
  name: 'Broad Jumps',
  durationSeconds: 60,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.cnsPrep,
  instructions:
      '3-4 broad jumps for distance, full recovery between each — '
      'prime your nervous system for explosive output today.',
);

const cnsPrepUpperStep = StretchStep(
  name: 'Explosive Push-Ups',
  durationSeconds: 45,
  phase: StretchPhase.warmUp,
  warmUpPhase: WarmUpPhase.cnsPrep,
  instructions:
      '3-5 explosive push-ups (hands leave the floor if possible) — '
      'wake up fast-twitch fibers before pressing heavy.',
);

/// Non-lifting activities that can be attached to a workout day
/// (planned in the program, or added/removed on the day of).
///
/// The first 10 values count as zone-2 cardio; everything from [sauna]
/// onward is recovery and tracked separately. [otherCardio] and
/// [otherRecovery] take a free-text [PlannedActivity.customLabel].
enum ActivityType {
  walk,
  inclineWalk,
  run,
  jog,
  sprintIntervals,
  treadmill,
  stairMaster,
  cycling,
  elliptical,
  swim,
  rowing,
  hiking,
  barrys,
  otherCardio,
  sauna,
  coldPlunge,
  steamRoom,
  stretching,
  mobility,
  foamRolling,
  massage,
  yoga,
  otherRecovery,
}

class PlannedActivity {
  final String id;
  final ActivityType type;
  final int minutes;

  /// Optional display name override — e.g. distinguishing "Hip Mobility"
  /// from "Thoracic Mobility" when both use [ActivityType.mobility].
  /// Required (via the add-activity UI) when [type] is
  /// [ActivityType.otherCardio] or [ActivityType.otherRecovery], since
  /// those have no meaningful default label of their own.
  final String? customLabel;

  const PlannedActivity({
    required this.id,
    required this.type,
    required this.minutes,
    this.customLabel,
  });

  String get label {
    if (customLabel != null && customLabel!.trim().isNotEmpty) {
      return customLabel!.trim();
    }
    switch (type) {
      case ActivityType.walk:
        return 'Walk';
      case ActivityType.inclineWalk:
        return 'Incline Walk';
      case ActivityType.run:
        return 'Run';
      case ActivityType.jog:
        return 'Jog';
      case ActivityType.sprintIntervals:
        return 'Sprint Intervals';
      case ActivityType.treadmill:
        return 'Treadmill';
      case ActivityType.stairMaster:
        return 'StairMaster';
      case ActivityType.cycling:
        return 'Cycling';
      case ActivityType.elliptical:
        return 'Elliptical';
      case ActivityType.swim:
        return 'Swimming';
      case ActivityType.rowing:
        return 'Rowing';
      case ActivityType.hiking:
        return 'Hiking';
      case ActivityType.barrys:
        return "Barry's";
      case ActivityType.otherCardio:
      case ActivityType.otherRecovery:
        return 'Other';
      case ActivityType.sauna:
        return 'Sauna';
      case ActivityType.coldPlunge:
        return 'Cold Plunge';
      case ActivityType.steamRoom:
        return 'Steam Room';
      case ActivityType.stretching:
        return 'Stretching';
      case ActivityType.mobility:
        return 'Mobility';
      case ActivityType.foamRolling:
        return 'Foam Rolling';
      case ActivityType.massage:
        return 'Massage';
      case ActivityType.yoga:
        return 'Yoga';
    }
  }

  /// Recovery activities (sauna onward) are tracked separately from cardio.
  bool get countsAsCardio => type.index <= ActivityType.otherCardio.index;
}

class Program {
  final String id;
  final String name;
  final UserLevel level;
  final FitnessGoal goal;
  final WorkoutCategory category;
  final String subcategory;
  final List<WorkoutDay> days;

  const Program({
    required this.id,
    required this.name,
    required this.level,
    this.goal = FitnessGoal.generalFitness,
    this.category = WorkoutCategory.lifestyle,
    this.subcategory = 'Minimal Equipment Workout',
    required this.days,
  });
}

class WorkoutDay {
  final String id;
  final String name;
  final String description;
  final int estimatedMinutes;
  final List<PlannedExercise> exercises;
  final List<StretchStep> warmUpStretches;
  final List<StretchStep> coolDownStretches;

  /// Optional planned activities (sauna, swim, run, walk) for this day.
  final List<PlannedActivity> activities;

  /// Optional short high-intensity circuit at the end of the day.
  final Finisher? finisher;

  const WorkoutDay({
    required this.id,
    required this.name,
    required this.description,
    required this.estimatedMinutes,
    required this.exercises,
    this.warmUpStretches = const [],
    this.coolDownStretches = const [],
    this.activities = const [],
    this.finisher,
  });

  /// The day's complete warm-up: [cardioWarmUpStep] (General Heat) leading
  /// into the day-specific Mobility/Activation/Movement Prep/CNS Prep
  /// steps in [warmUpStretches]. Use this for display and for driving the
  /// active-workout warm-up sequence.
  List<StretchStep> get fullWarmUp => [cardioWarmUpStep, ...warmUpStretches];
}

/// A short, optional high-intensity circuit run at the end of a workout
/// day — e.g. "3 rounds: 40s work / 20s rest" through a handful of
/// exercises, back to back with minimal rest between stations.
class Finisher {
  final String name;
  final List<Exercise> exercises;
  final int rounds;
  final int workSeconds;
  final int restSeconds;

  const Finisher({
    this.name = 'Finisher',
    required this.exercises,
    this.rounds = 3,
    this.workSeconds = 40,
    this.restSeconds = 20,
  });

  /// Rough total duration in minutes, for display alongside estimatedMinutes.
  int get estimatedMinutes {
    final workRestPerRound = exercises.length * (workSeconds + restSeconds);
    return ((workRestPerRound * rounds) / 60).ceil();
  }
}

class PlannedExercise {
  final String id;
  Exercise exercise; // mutable so the user can swap in a different exercise
  final int sets;
  final int reps;
  int order;

  /// Prescribed working weight, stored in lbs (display converts).
  final double? targetWeightLbs;

  /// Prescribed rest between sets, in seconds.
  final int? restSeconds;

  /// Coach/program notes (form cues, warm-up sets, substitutions).
  final String? notes;

  /// Prescribed tempo as eccentric-pause-concentric-pause seconds,
  /// e.g. '3-1-1-0' for a 3s lowering phase, 1s pause at the bottom,
  /// 1s lift, no pause at the top.
  final String? tempo;

  PlannedExercise({
    required this.id,
    required this.exercise,
    required this.sets,
    required this.reps,
    required this.order,
    this.targetWeightLbs,
    this.restSeconds,
    this.notes,
    this.tempo,
  });
}
