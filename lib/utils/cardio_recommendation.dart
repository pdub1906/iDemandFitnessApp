import '../models/program.dart';
import '../models/user_profile.dart';
import '../providers/daily_tracker_provider.dart';

/// A suggested cardio activity and duration, with a one-line reason.
class CardioRecommendation {
  final ActivityType type;
  final int minutes;
  final String reason;

  const CardioRecommendation({
    required this.type,
    required this.minutes,
    required this.reason,
  });

  String get label => PlannedActivity(id: '', type: type, minutes: 0).label;
}

/// Picks a cardio type/duration based on the user's stated goal, then
/// dials it down (or up) based on today's recovery readiness — a low
/// score swaps to an easy walk regardless of goal.
CardioRecommendation recommendedCardio({
  required UserGoal goal,
  WorkoutReadiness? readiness,
}) {
  ActivityType type;
  int minutes;
  switch (goal) {
    case UserGoal.loseFat:
      type = ActivityType.stairMaster;
      minutes = 25;
      break;
    case UserGoal.athleticPerformance:
      type = ActivityType.rowing;
      minutes = 25;
      break;
    case UserGoal.buildMuscle:
      type = ActivityType.walk;
      minutes = 15;
      break;
    case UserGoal.toneBody:
      type = ActivityType.cycling;
      minutes = 25;
      break;
    case UserGoal.recoveryMobility:
      type = ActivityType.walk;
      minutes = 20;
      break;
    case UserGoal.generalFitness:
    case UserGoal.customGoal:
      type = ActivityType.jog;
      minutes = 25;
      break;
  }

  var reason = "Based on your ${goal.label} goal";
  switch (readiness) {
    case WorkoutReadiness.swapToMobility:
      type = ActivityType.walk;
      minutes = 15;
      reason = 'Recovery is low today — an easy walk instead';
      break;
    case WorkoutReadiness.pushHard:
      minutes += 5;
      reason = "You're fully recovered — a bit longer than usual";
      break;
    case WorkoutReadiness.normal:
    case null:
      break;
  }

  return CardioRecommendation(type: type, minutes: minutes, reason: reason);
}
