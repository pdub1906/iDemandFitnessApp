/// The primary training outcome a program or exercise is built around.
/// Shared by [Program] (lib/models/program.dart) and [Exercise]
/// (lib/models/exercise.dart) so both can be filtered/tagged consistently.
enum FitnessGoal { strength, muscleGain, fatLoss, endurance, generalFitness }

extension FitnessGoalLabel on FitnessGoal {
  String get label {
    switch (this) {
      case FitnessGoal.strength:
        return 'Strength';
      case FitnessGoal.muscleGain:
        return 'Muscle Gain';
      case FitnessGoal.fatLoss:
        return 'Fat Loss';
      case FitnessGoal.endurance:
        return 'Endurance';
      case FitnessGoal.generalFitness:
        return 'General Fitness';
    }
  }
}
