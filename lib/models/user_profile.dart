enum Gender { male, female }

extension GenderLabel on Gender {
  String get label {
    switch (this) {
      case Gender.male:
        return 'Male';
      case Gender.female:
        return 'Female';
    }
  }
}

enum UserGoal {
  buildMuscle,
  loseFat,
  toneBody,
  athleticPerformance,
  recoveryMobility,
  generalFitness,
  customGoal,
}

extension UserGoalLabel on UserGoal {
  String get label {
    switch (this) {
      case UserGoal.buildMuscle:
        return 'Build Muscle';
      case UserGoal.loseFat:
        return 'Weight Loss';
      case UserGoal.toneBody:
        return 'Tone Body';
      case UserGoal.athleticPerformance:
        return 'Athletic Performance';
      case UserGoal.recoveryMobility:
        return 'Recovery & Mobility';
      case UserGoal.generalFitness:
        return 'General Fitness';
      case UserGoal.customGoal:
        return 'Custom Goal';
    }
  }
}

enum TrainingFor {
  generalFitness,
  hyrox,
  marathon,
  halfMarathon,
  ironman,
  fiveK,
  tenK,
  strengthTraining,
  weightLoss,
  muscleGain,
  customEvent,
}

extension TrainingForLabel on TrainingFor {
  String get label {
    switch (this) {
      case TrainingFor.generalFitness:
        return 'General Fitness';
      case TrainingFor.hyrox:
        return 'Hyrox';
      case TrainingFor.marathon:
        return 'Marathon';
      case TrainingFor.halfMarathon:
        return 'Half Marathon';
      case TrainingFor.ironman:
        return 'Ironman';
      case TrainingFor.fiveK:
        return '5K';
      case TrainingFor.tenK:
        return '10K';
      case TrainingFor.strengthTraining:
        return 'Strength Training';
      case TrainingFor.weightLoss:
        return 'Weight Loss';
      case TrainingFor.muscleGain:
        return 'Muscle Gain';
      case TrainingFor.customEvent:
        return 'Custom Event';
    }
  }
}

/// Common injury/limitation areas, used to steer exercise selection away
/// from movements that load an affected joint/region. Deliberately coarse
/// (not a medical taxonomy) — [UserProfile.injuryNotes] covers specifics.
enum InjuryArea { knee, shoulder, lowerBack, wrist, ankle, hip, neck, elbow, other }

extension InjuryAreaLabel on InjuryArea {
  String get label {
    switch (this) {
      case InjuryArea.knee:
        return 'Knee';
      case InjuryArea.shoulder:
        return 'Shoulder';
      case InjuryArea.lowerBack:
        return 'Lower Back';
      case InjuryArea.wrist:
        return 'Wrist';
      case InjuryArea.ankle:
        return 'Ankle';
      case InjuryArea.hip:
        return 'Hip';
      case InjuryArea.neck:
        return 'Neck';
      case InjuryArea.elbow:
        return 'Elbow';
      case InjuryArea.other:
        return 'Other';
    }
  }
}

enum ExperienceLevel { beginner, intermediate, advanced }

extension ExperienceLevelLabel on ExperienceLevel {
  String get label {
    switch (this) {
      case ExperienceLevel.beginner:
        return 'Beginner';
      case ExperienceLevel.intermediate:
        return 'Intermediate';
      case ExperienceLevel.advanced:
        return 'Advanced';
    }
  }
}

enum EquipmentAvailable { fullGym, dumbbells, resistanceBands, noEquipment, hotelGym, outdoor, customEquipment }

extension EquipmentAvailableLabel on EquipmentAvailable {
  String get label {
    switch (this) {
      case EquipmentAvailable.fullGym:
        return 'Full Gym';
      case EquipmentAvailable.dumbbells:
        return 'Dumbbells';
      case EquipmentAvailable.resistanceBands:
        return 'Resistance Bands';
      case EquipmentAvailable.noEquipment:
        return 'No Equipment';
      case EquipmentAvailable.hotelGym:
        return 'Hotel Gym';
      case EquipmentAvailable.outdoor:
        return 'Outdoor';
      case EquipmentAvailable.customEquipment:
        return 'Custom Equipment';
    }
  }
}

class UserProfile {
  final String name;
  final Gender gender;
  final int? age;
  final double? heightInches;
  final double? weightLbs;
  final UserGoal goal;
  final TrainingFor trainingFor;
  final ExperienceLevel experienceLevel;
  final EquipmentAvailable equipment;
  final String? customGoalName;
  final String? customEquipmentName;

  /// Only relevant for a custom goal/event — when they're aiming to hit it
  /// by, and why, so a coach view (or future reminders) has context.
  final DateTime? targetDate;
  final String? reasonForTraining;

  /// The body weight they're working toward — relevant for buildMuscle
  /// (gaining) and loseFat (losing) goals specifically.
  final double? targetWeightLbs;

  /// Preferred workout length range in minutes (max null = no upper bound)
  /// and preferred training days per week — used to filter the Programs
  /// screen to plans that fit the user's schedule.
  final int? preferredMinMinutes;
  final int? preferredMaxMinutes;
  final int? preferredDaysPerWeek;

  /// Injury/limitation areas to steer exercise selection away from, plus
  /// free-text detail for anything the coarse area tags don't capture.
  final List<InjuryArea> injuryAreas;
  final String? injuryNotes;

  const UserProfile({
    this.name = '',
    this.gender = Gender.male,
    this.age,
    this.heightInches,
    this.weightLbs,
    this.goal = UserGoal.generalFitness,
    this.trainingFor = TrainingFor.generalFitness,
    this.experienceLevel = ExperienceLevel.beginner,
    this.equipment = EquipmentAvailable.fullGym,
    this.customGoalName,
    this.customEquipmentName,
    this.targetDate,
    this.reasonForTraining,
    this.targetWeightLbs,
    this.preferredMinMinutes,
    this.preferredMaxMinutes,
    this.preferredDaysPerWeek,
    this.injuryAreas = const [],
    this.injuryNotes,
  });

  /// Suggested daily protein target in grams, or a flat 150g fallback if
  /// weight isn't set yet. Build-muscle, athletic, fat-loss, and toning
  /// goals use ~1.0g per lb of bodyweight (the top of the typical
  /// 0.8-1.0g/lb range); general fitness and recovery/mobility use ~0.8g
  /// per lb (the top of the 0.7-0.8g/lb range). Either way it's just a
  /// starting point — editable by hand on the dashboard.
  int? get recommendedProteinGrams {
    final w = weightLbs;
    if (w == null) return 150;
    switch (goal) {
      case UserGoal.buildMuscle:
      case UserGoal.athleticPerformance:
      case UserGoal.loseFat:
      case UserGoal.toneBody:
        return (w * 1.0).round();
      case UserGoal.recoveryMobility:
      case UserGoal.generalFitness:
      case UserGoal.customGoal:
        return (w * 0.8).round();
    }
  }

  UserProfile copyWith({
    String? name,
    Gender? gender,
    int? age,
    double? heightInches,
    double? weightLbs,
    UserGoal? goal,
    TrainingFor? trainingFor,
    ExperienceLevel? experienceLevel,
    EquipmentAvailable? equipment,
    String? customGoalName,
    String? customEquipmentName,
    DateTime? targetDate,
    String? reasonForTraining,
    double? targetWeightLbs,
    int? preferredMinMinutes,
    int? preferredMaxMinutes,
    int? preferredDaysPerWeek,
    List<InjuryArea>? injuryAreas,
    String? injuryNotes,
  }) {
    return UserProfile(
      name: name ?? this.name,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      heightInches: heightInches ?? this.heightInches,
      weightLbs: weightLbs ?? this.weightLbs,
      goal: goal ?? this.goal,
      trainingFor: trainingFor ?? this.trainingFor,
      experienceLevel: experienceLevel ?? this.experienceLevel,
      equipment: equipment ?? this.equipment,
      customGoalName: customGoalName ?? this.customGoalName,
      customEquipmentName: customEquipmentName ?? this.customEquipmentName,
      targetWeightLbs: targetWeightLbs ?? this.targetWeightLbs,
      targetDate: targetDate ?? this.targetDate,
      reasonForTraining: reasonForTraining ?? this.reasonForTraining,
      preferredMinMinutes: preferredMinMinutes ?? this.preferredMinMinutes,
      preferredMaxMinutes: preferredMaxMinutes ?? this.preferredMaxMinutes,
      preferredDaysPerWeek: preferredDaysPerWeek ?? this.preferredDaysPerWeek,
      injuryAreas: injuryAreas ?? this.injuryAreas,
      injuryNotes: injuryNotes ?? this.injuryNotes,
    );
  }
}
