/// The six top-level workout groups the app launches with. Deliberately
/// broad — this is a general performance-coach app, not a basketball-only
/// or single-sport app. Sport-specific training (basketball, Hyrox, etc.)
/// lives as a subcategory under Athletic Performance, not its own group.
enum WorkoutCategory {
  strength,
  hypertrophy,
  athleticPerformance,
  conditioning,
  recoveryMobility,
  lifestyle,
}

extension WorkoutCategoryLabel on WorkoutCategory {
  String get label {
    switch (this) {
      case WorkoutCategory.strength:
        return 'Strength';
      case WorkoutCategory.hypertrophy:
        return 'Hypertrophy';
      case WorkoutCategory.athleticPerformance:
        return 'Athletic Performance';
      case WorkoutCategory.conditioning:
        return 'Conditioning';
      case WorkoutCategory.recoveryMobility:
        return 'Recovery & Mobility';
      case WorkoutCategory.lifestyle:
        return 'Lifestyle';
    }
  }

  /// Reference subcategories per the program spec. Programs store their
  /// own subcategory as free text (sport-specific tracks under Athletic
  /// Performance especially need to stay open-ended), but this list is
  /// what the picker suggests.
  List<String> get suggestedSubcategories {
    switch (this) {
      case WorkoutCategory.strength:
        return const ['Upper Power', 'Lower Power', 'Push', 'Pull', 'Legs', 'Full Body Strength'];
      case WorkoutCategory.hypertrophy:
        return const ['Upper Hypertrophy', 'Lower Hypertrophy', 'Chest Focus', 'Arms & Shoulders', 'Athletic Legs'];
      case WorkoutCategory.athleticPerformance:
        return const ['Speed & Agility', 'Explosive Power', 'Conditioning', 'Core & Stability', 'Sport-Specific Training'];
      case WorkoutCategory.conditioning:
        return const ['HIIT', 'Zone 2 Cardio', 'StairMaster', 'Incline Walking', 'Rowing', 'Cycling', 'Sled Work', 'EMOM / AMRAP Circuits'];
      case WorkoutCategory.recoveryMobility:
        return const ['Mobility Flow', 'Stretching', 'Foam Rolling', 'Hip Mobility', 'Ankle Mobility', 'Thoracic Mobility', 'Sauna Recovery', 'Recovery Day'];
      case WorkoutCategory.lifestyle:
        return const ['30-Minute Workout', 'Hotel Gym Workout', 'Travel Workout', 'Minimal Equipment Workout', 'Office Mobility Reset', 'Lunch Break Workout'];
    }
  }
}
