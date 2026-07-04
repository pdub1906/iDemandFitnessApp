import '../models/program.dart';
import 'exercise_library.dart';

/// JSON serialization for user-created programs. Exercises are stored by
/// library id and resolved against [exerciseLibrary] on load.

Map<String, dynamic> programToJson(Program p) => {
  'id': p.id,
  'name': p.name,
  'goal': p.goal.name,
  'category': p.category.name,
  'subcategory': p.subcategory,
  'days': p.days.map(_dayToJson).toList(),
};

Map<String, dynamic> _dayToJson(WorkoutDay d) => {
  'id': d.id,
  'name': d.name,
  'description': d.description,
  'estimated_minutes': d.estimatedMinutes,
  'exercises': d.exercises.map(_exerciseToJson).toList(),
  'activities': d.activities.map(activityToJson).toList(),
  'finisher': d.finisher == null ? null : _finisherToJson(d.finisher!),
};

Map<String, dynamic> _finisherToJson(Finisher f) => {
  'name': f.name,
  'exercise_ids': f.exercises.map((e) => e.id).toList(),
  'rounds': f.rounds,
  'work_seconds': f.workSeconds,
  'rest_seconds': f.restSeconds,
};

Finisher? _finisherFromJson(Map<String, dynamic>? json) {
  if (json == null) return null;
  final exercises = (json['exercise_ids'] as List)
      .map((id) => exerciseLibrary.firstWhere(
            (e) => e.id == id,
            orElse: () => exerciseLibrary.first,
          ))
      .toList();
  if (exercises.isEmpty) return null;
  return Finisher(
    name: json['name'] ?? 'Finisher',
    exercises: exercises,
    rounds: json['rounds'] ?? 3,
    workSeconds: json['work_seconds'] ?? 40,
    restSeconds: json['rest_seconds'] ?? 20,
  );
}

Map<String, dynamic> activityToJson(PlannedActivity a) => {
  'id': a.id,
  'type': a.type.name,
  'minutes': a.minutes,
  'custom_label': a.customLabel,
};

PlannedActivity activityFromJson(Map<String, dynamic> json) => PlannedActivity(
  id: json['id'],
  type: ActivityType.values.firstWhere(
    (t) => t.name == json['type'],
    orElse: () => ActivityType.walk,
  ),
  minutes: json['minutes'],
  customLabel: json['custom_label'],
);

Map<String, dynamic> _exerciseToJson(PlannedExercise pe) => {
  'id': pe.id,
  'exercise_id': pe.exercise.id,
  'sets': pe.sets,
  'reps': pe.reps,
  'order': pe.order,
  'target_weight_lbs': pe.targetWeightLbs,
  'rest_seconds': pe.restSeconds,
  'notes': pe.notes,
  'tempo': pe.tempo,
};

Program programFromJson(Map<String, dynamic> json) => Program(
  id: json['id'],
  name: json['name'],
  level: UserLevel.intermediate,
  goal: FitnessGoal.values.firstWhere(
    (g) => g.name == json['goal'],
    orElse: () => FitnessGoal.generalFitness,
  ),
  category: WorkoutCategory.values.firstWhere(
    (c) => c.name == json['category'],
    orElse: () => WorkoutCategory.lifestyle,
  ),
  subcategory: json['subcategory'] ?? 'Minimal Equipment Workout',
  days: (json['days'] as List)
      .map((d) => _dayFromJson(Map<String, dynamic>.from(d)))
      .toList(),
);

WorkoutDay _dayFromJson(Map<String, dynamic> json) => WorkoutDay(
  id: json['id'],
  name: json['name'],
  description: json['description'],
  estimatedMinutes: json['estimated_minutes'],
  exercises: (json['exercises'] as List)
      .map((e) => _exerciseFromJson(Map<String, dynamic>.from(e)))
      .toList(),
  activities: (json['activities'] as List? ?? [])
      .map((a) => activityFromJson(Map<String, dynamic>.from(a)))
      .toList(),
  finisher: json['finisher'] == null
      ? null
      : _finisherFromJson(Map<String, dynamic>.from(json['finisher'])),
);

PlannedExercise _exerciseFromJson(Map<String, dynamic> json) => PlannedExercise(
  id: json['id'],
  exercise: exerciseLibrary.firstWhere(
    (e) => e.id == json['exercise_id'],
    orElse: () => exerciseLibrary.first,
  ),
  sets: json['sets'],
  reps: json['reps'],
  order: json['order'],
  targetWeightLbs: (json['target_weight_lbs'] as num?)?.toDouble(),
  restSeconds: json['rest_seconds'],
  notes: json['notes'],
  tempo: json['tempo'],
);
