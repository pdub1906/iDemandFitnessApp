import '../models/exercise.dart';
import '../models/program.dart';
import 'exercise_library.dart';

Exercise _findExercise(String id) => exerciseLibrary.firstWhere((e) => e.id == id);

// ─── iDemandFitness Foundation (Resistance Band Upper/Lower Split) ────────────

final idfFoundationProgram = Program(
  id: 'idf_foundation',
  name: 'iDF Foundation',
  level: UserLevel.beginner,
  days: [
    WorkoutDay(
      id: 'idf_day_1',
      name: 'Day 1',
      description: 'Upper A · Strength',
      estimatedMinutes: 40,
      exercises: [
        PlannedExercise(
            id: 'd1_1', exercise: _findExercise('band_chest_press'),
            sets: 4, reps: 10, order: 0, restSeconds: 90,
            notes: 'Use a medium or heavy band. Anchor at chest height, controlled eccentric.'),
        PlannedExercise(
            id: 'd1_2', exercise: _findExercise('band_row'),
            sets: 4, reps: 10, order: 1, restSeconds: 90,
            notes: 'Anchor at waist height. Pull to lower ribs, squeeze shoulder blades together.'),
        PlannedExercise(
            id: 'd1_3', exercise: _findExercise('band_shoulder_press'),
            sets: 3, reps: 12, order: 2, restSeconds: 60,
            notes: 'Stand on band, hold ends at shoulder height. Press overhead — brace your core.'),
        PlannedExercise(
            id: 'd1_4', exercise: _findExercise('band_pull_apart'),
            sets: 3, reps: 15, order: 3, restSeconds: 60,
            notes: 'Light band. Arms straight, squeeze shoulder blades at peak.'),
        PlannedExercise(
            id: 'd1_5', exercise: _findExercise('band_bicep_curl'),
            sets: 3, reps: 12, order: 4, restSeconds: 60,
            notes: 'Stand on band. Elbows pinned to sides — no swinging.'),
        PlannedExercise(
            id: 'd1_6', exercise: _findExercise('band_tricep_pushdown'),
            sets: 3, reps: 12, order: 5, restSeconds: 60,
            notes: 'Anchor band overhead. Elbows stay fixed throughout.'),
      ],
      warmUpStretches: const [
        StretchStep(
            name: 'Arm Circles', durationSeconds: 30,
            phase: StretchPhase.warmUp,
            instructions: 'Stand with feet shoulder-width apart. Make slow, wide circles with both arms — 10 forward, 10 backward. Gradually increase the range of motion.'),
        StretchStep(
            name: 'Chest Opener', durationSeconds: 30,
            phase: StretchPhase.warmUp,
            instructions: 'Clasp your hands behind your back, straighten your arms, and lift them away from your body while squeezing your shoulder blades together and opening your chest.'),
        StretchStep(
            name: 'Band Pull-Apart Warm-Up', durationSeconds: 30,
            phase: StretchPhase.warmUp,
            instructions: 'Hold a light band in front of you at shoulder width. Pull apart slowly for 15 reps — feel the rear delts and upper back waking up. No weight, just movement.'),
      ],
      coolDownStretches: const [
        StretchStep(
            name: 'Cross-Body Shoulder Stretch', durationSeconds: 40,
            phase: StretchPhase.coolDown,
            instructions: 'Pull one arm straight across your chest with the opposite hand, keeping the shoulder relaxed and down. Switch sides halfway.'),
        StretchStep(
            name: 'Overhead Tricep Stretch', durationSeconds: 30,
            phase: StretchPhase.coolDown,
            instructions: 'Reach one arm overhead, bend the elbow so your hand drops behind your neck, and gently push the elbow down with the other hand. Switch sides halfway.'),
      ],
    ),
    WorkoutDay(
      id: 'idf_day_2',
      name: 'Day 2',
      description: 'Lower A · Glutes & Legs',
      estimatedMinutes: 40,
      exercises: [
        PlannedExercise(
            id: 'd2_1', exercise: _findExercise('booty_band_squat'),
            sets: 4, reps: 12, order: 0, restSeconds: 90,
            notes: 'Booty band just above knees. Push knees out — do not let them cave.'),
        PlannedExercise(
            id: 'd2_2', exercise: _findExercise('band_rdl'),
            sets: 4, reps: 10, order: 1, restSeconds: 90,
            notes: 'Stand on band, hinge at the hips. Feel the hamstring stretch at the bottom.'),
        PlannedExercise(
            id: 'd2_3', exercise: _findExercise('booty_band_lateral_walk'),
            sets: 3, reps: 15, order: 2, restSeconds: 60,
            notes: '15 steps each direction. Stay in the quarter-squat the entire time.'),
        PlannedExercise(
            id: 'd2_4', exercise: _findExercise('band_glute_bridge'),
            sets: 3, reps: 15, order: 3, restSeconds: 60,
            notes: 'Booty band above knees. Squeeze glutes hard at the top — hold 1 second.'),
        PlannedExercise(
            id: 'd2_5', exercise: _findExercise('band_lunge'),
            sets: 3, reps: 10, order: 4, restSeconds: 60,
            notes: '10 reps each leg. Hold band at shoulder height for resistance.'),
        PlannedExercise(
            id: 'd2_6', exercise: _findExercise('band_calf_raise'),
            sets: 3, reps: 20, order: 5, restSeconds: 45,
            notes: 'Full stretch at the bottom. Squeeze at the top.'),
      ],
      warmUpStretches: const [
        StretchStep(
            name: 'Hip CARs', durationSeconds: 60,
            phase: StretchPhase.warmUp,
            instructions: 'Controlled articular rotations: stand and make big slow hip circles — 5 each direction. Hold something for balance. Full pain-free range of motion.'),
        StretchStep(
            name: 'Booty Band Clamshell Warm-Up', durationSeconds: 60,
            phase: StretchPhase.warmUp,
            instructions: 'Lie on your side with a light booty band just above your knees. Open and close your top knee for 15 slow reps each side. This wakes up the glute medius.'),
        StretchStep(
            name: 'Glute Bridge Activation', durationSeconds: 60,
            phase: StretchPhase.warmUp,
            instructions: 'Bodyweight only — 2 × 10 bridges. Drive through your heels and hold the top for 2 seconds each rep. Focus on glute contraction, not lower back.'),
      ],
      coolDownStretches: const [
        StretchStep(
            name: 'Seated Hamstring Stretch', durationSeconds: 40,
            phase: StretchPhase.coolDown,
            instructions: 'Sit with one leg extended, the other foot against your inner thigh. Hinge at the hips and reach toward your toes with a flat back. Switch sides halfway.'),
        StretchStep(
            name: 'Figure-Four Glute Stretch', durationSeconds: 40,
            phase: StretchPhase.coolDown,
            instructions: 'Lying on your back, cross one ankle over the opposite knee, then pull that thigh toward your chest until you feel it in the glute. Switch sides halfway.'),
        StretchStep(
            name: 'Hip Flexor Stretch', durationSeconds: 40,
            phase: StretchPhase.coolDown,
            instructions: 'Kneel on one knee with the other foot planted in front. Push your hips forward until you feel a stretch in the front of the rear hip. Keep your torso upright. Switch sides halfway.'),
      ],
    ),
    WorkoutDay(
      id: 'idf_day_3',
      name: 'Day 3',
      description: 'Upper B · Hypertrophy',
      estimatedMinutes: 35,
      exercises: [
        PlannedExercise(
            id: 'd3_1', exercise: _findExercise('band_chest_fly'),
            sets: 3, reps: 15, order: 0, restSeconds: 60,
            notes: 'Pump, not load — higher reps than Day 1. Slow negative.'),
        PlannedExercise(
            id: 'd3_2', exercise: _findExercise('band_lat_pulldown'),
            sets: 3, reps: 12, order: 1, restSeconds: 60,
            notes: 'Anchor overhead. Pull to upper chest, feel the lat stretch at the top.'),
        PlannedExercise(
            id: 'd3_3', exercise: _findExercise('band_lateral_raise'),
            sets: 3, reps: 15, order: 2, restSeconds: 45,
            notes: 'Light band. Slow and controlled — no swinging.'),
        PlannedExercise(
            id: 'd3_4', exercise: _findExercise('band_face_pull'),
            sets: 3, reps: 15, order: 3, restSeconds: 45,
            notes: 'Anchor at face height. Elbows high and wide at the end of each rep.'),
        PlannedExercise(
            id: 'd3_5', exercise: _findExercise('band_hammer_curl'),
            sets: 3, reps: 12, order: 4, restSeconds: 60,
            notes: 'Neutral grip (palms facing each other). Squeeze at the top.'),
        PlannedExercise(
            id: 'd3_6', exercise: _findExercise('band_overhead_tricep_extension'),
            sets: 3, reps: 15, order: 5, restSeconds: 60,
            notes: 'Squeeze at lockout. Upper arms stay still — only the forearms move.'),
      ],
    ),
    WorkoutDay(
      id: 'idf_day_4',
      name: 'Day 4',
      description: 'Lower B · Hamstrings & Glutes',
      estimatedMinutes: 40,
      exercises: [
        PlannedExercise(
            id: 'd4_1', exercise: _findExercise('band_hip_thrust'),
            sets: 4, reps: 12, order: 0, restSeconds: 90,
            notes: 'Band across hips. Drive through both heels — squeeze glutes hard at the top.'),
        PlannedExercise(
            id: 'd4_2', exercise: _findExercise('band_rdl'),
            sets: 3, reps: 12, order: 1, restSeconds: 75,
            notes: 'Lighter than Day 2. Focus on the stretch and slow eccentric.'),
        PlannedExercise(
            id: 'd4_3', exercise: _findExercise('booty_band_clamshell'),
            sets: 3, reps: 20, order: 2, restSeconds: 45,
            notes: '20 reps each side. Slow and controlled — feel the glute medius working.'),
        PlannedExercise(
            id: 'd4_4', exercise: _findExercise('band_step_up'),
            sets: 3, reps: 10, order: 3, restSeconds: 60,
            notes: '10 reps each leg. Drive through the front heel — no push-off from the back foot.'),
        PlannedExercise(
            id: 'd4_5', exercise: _findExercise('band_leg_curl'),
            sets: 3, reps: 12, order: 4, restSeconds: 60,
            notes: 'Anchor at ankle height. Squeeze hamstring at the top, slow eccentric.'),
        PlannedExercise(
            id: 'd4_6', exercise: _findExercise('band_calf_raise'),
            sets: 3, reps: 20, order: 5, restSeconds: 45,
            notes: 'Slow, full ROM. Pause at the top and bottom.'),
      ],
      warmUpStretches: const [
        StretchStep(
            name: 'Hip Circles', durationSeconds: 30,
            phase: StretchPhase.warmUp,
            instructions: 'Hands on hips, feet shoulder-width apart. Make big slow circles with your hips — 10 each direction. Loosen the hip flexors and lower back.'),
        StretchStep(
            name: 'Single-Leg Glute Bridge', durationSeconds: 60,
            phase: StretchPhase.warmUp,
            instructions: '2 × 8 each side. Drive through the heel, hold the top for 2 seconds. Keep your hips level — no rotation.'),
      ],
      coolDownStretches: const [
        StretchStep(
            name: 'Pigeon Pose', durationSeconds: 40,
            phase: StretchPhase.coolDown,
            instructions: 'From all fours, bring one shin forward across under your chest, extending the other leg straight behind you. Lower your hips toward the floor. Switch sides halfway.'),
        StretchStep(
            name: 'Standing Hip Flexor Stretch', durationSeconds: 40,
            phase: StretchPhase.coolDown,
            instructions: 'Take a long stride stance, back heel up. Tuck your pelvis and bend the front knee until you feel a stretch in the front of the rear hip. Switch sides halfway.'),
      ],
    ),
  ],
);

// ─── iDemandFitness Full Body (Home Beginner) ─────────────────────────────────

final idfFullBodyProgram = Program(
  id: 'idf_full_body',
  name: 'iDF Full Body',
  level: UserLevel.noob,
  days: [
    WorkoutDay(
      id: 'idf_fb_a',
      name: 'Day A',
      description: 'Full Body · Strength',
      estimatedMinutes: 30,
      exercises: [
        PlannedExercise(id: 'fb_a1', exercise: _findExercise('band_squat'), sets: 3, reps: 12, order: 0),
        PlannedExercise(id: 'fb_a2', exercise: _findExercise('band_chest_press'), sets: 3, reps: 12, order: 1),
        PlannedExercise(id: 'fb_a3', exercise: _findExercise('band_row'), sets: 3, reps: 12, order: 2),
        PlannedExercise(id: 'fb_a4', exercise: _findExercise('band_shoulder_press'), sets: 3, reps: 10, order: 3),
        PlannedExercise(id: 'fb_a5', exercise: _findExercise('plank'), sets: 3, reps: 1, order: 4,
            notes: 'Hold 30 seconds per set.'),
      ],
    ),
    WorkoutDay(
      id: 'idf_fb_b',
      name: 'Day B',
      description: 'Full Body · Glutes Focus',
      estimatedMinutes: 30,
      exercises: [
        PlannedExercise(id: 'fb_b1', exercise: _findExercise('band_glute_bridge'), sets: 3, reps: 15, order: 0),
        PlannedExercise(id: 'fb_b2', exercise: _findExercise('band_rdl'), sets: 3, reps: 12, order: 1),
        PlannedExercise(id: 'fb_b3', exercise: _findExercise('band_lat_pulldown'), sets: 3, reps: 12, order: 2),
        PlannedExercise(id: 'fb_b4', exercise: _findExercise('band_lunge'), sets: 3, reps: 10, order: 3),
        PlannedExercise(id: 'fb_b5', exercise: _findExercise('band_pallof_press'), sets: 3, reps: 10, order: 4,
            notes: '10 reps each side.'),
      ],
    ),
    WorkoutDay(
      id: 'idf_fb_c',
      name: 'Day C',
      description: 'Full Body · Arms & Core',
      estimatedMinutes: 30,
      exercises: [
        PlannedExercise(id: 'fb_c1', exercise: _findExercise('band_push_up'), sets: 3, reps: 12, order: 0),
        PlannedExercise(id: 'fb_c2', exercise: _findExercise('booty_band_squat'), sets: 3, reps: 12, order: 1),
        PlannedExercise(id: 'fb_c3', exercise: _findExercise('band_bicep_curl'), sets: 3, reps: 12, order: 2),
        PlannedExercise(id: 'fb_c4', exercise: _findExercise('band_tricep_pushdown'), sets: 3, reps: 12, order: 3),
        PlannedExercise(id: 'fb_c5', exercise: _findExercise('band_crunch'), sets: 3, reps: 15, order: 4),
      ],
    ),
  ],
);

// ─── iDemandFitness Advanced (Push / Pull / Legs) ─────────────────────────────

final idfAdvancedProgram = Program(
  id: 'idf_advanced',
  name: 'iDF Push / Pull / Legs',
  level: UserLevel.intermediate,
  days: [
    WorkoutDay(
      id: 'idf_adv_push',
      name: 'Day A',
      description: 'Push · Chest, Shoulders, Triceps',
      estimatedMinutes: 45,
      exercises: [
        PlannedExercise(id: 'adv_p1', exercise: _findExercise('band_chest_press'), sets: 4, reps: 10, order: 0, restSeconds: 90),
        PlannedExercise(id: 'adv_p2', exercise: _findExercise('band_incline_press'), sets: 3, reps: 12, order: 1, restSeconds: 75),
        PlannedExercise(id: 'adv_p3', exercise: _findExercise('band_shoulder_press'), sets: 3, reps: 12, order: 2, restSeconds: 75),
        PlannedExercise(id: 'adv_p4', exercise: _findExercise('band_lateral_raise'), sets: 3, reps: 15, order: 3, restSeconds: 60),
        PlannedExercise(id: 'adv_p5', exercise: _findExercise('band_chest_fly'), sets: 3, reps: 15, order: 4, restSeconds: 60),
        PlannedExercise(id: 'adv_p6', exercise: _findExercise('band_overhead_tricep_extension'), sets: 3, reps: 12, order: 5, restSeconds: 60),
        PlannedExercise(id: 'adv_p7', exercise: _findExercise('band_tricep_pushdown'), sets: 3, reps: 15, order: 6, restSeconds: 60),
      ],
    ),
    WorkoutDay(
      id: 'idf_adv_pull',
      name: 'Day B',
      description: 'Pull · Back & Biceps',
      estimatedMinutes: 45,
      exercises: [
        PlannedExercise(id: 'adv_q1', exercise: _findExercise('band_lat_pulldown'), sets: 4, reps: 10, order: 0, restSeconds: 90),
        PlannedExercise(id: 'adv_q2', exercise: _findExercise('band_row'), sets: 4, reps: 10, order: 1, restSeconds: 90),
        PlannedExercise(id: 'adv_q3', exercise: _findExercise('band_single_arm_row'), sets: 3, reps: 12, order: 2, restSeconds: 75),
        PlannedExercise(id: 'adv_q4', exercise: _findExercise('band_pull_apart'), sets: 3, reps: 20, order: 3, restSeconds: 45),
        PlannedExercise(id: 'adv_q5', exercise: _findExercise('band_face_pull'), sets: 3, reps: 15, order: 4, restSeconds: 60),
        PlannedExercise(id: 'adv_q6', exercise: _findExercise('band_bicep_curl'), sets: 3, reps: 12, order: 5, restSeconds: 60),
        PlannedExercise(id: 'adv_q7', exercise: _findExercise('band_hammer_curl'), sets: 3, reps: 12, order: 6, restSeconds: 60),
      ],
    ),
    WorkoutDay(
      id: 'idf_adv_legs',
      name: 'Day C',
      description: 'Legs · Glutes & Strength',
      estimatedMinutes: 50,
      exercises: [
        PlannedExercise(id: 'adv_l1', exercise: _findExercise('band_squat'), sets: 4, reps: 12, order: 0, restSeconds: 90),
        PlannedExercise(id: 'adv_l2', exercise: _findExercise('band_hip_thrust'), sets: 4, reps: 12, order: 1, restSeconds: 90),
        PlannedExercise(id: 'adv_l3', exercise: _findExercise('band_rdl'), sets: 3, reps: 12, order: 2, restSeconds: 90),
        PlannedExercise(id: 'adv_l4', exercise: _findExercise('booty_band_lateral_walk'), sets: 3, reps: 15, order: 3, restSeconds: 60),
        PlannedExercise(id: 'adv_l5', exercise: _findExercise('band_lunge'), sets: 3, reps: 10, order: 4, restSeconds: 75),
        PlannedExercise(id: 'adv_l6', exercise: _findExercise('band_leg_curl'), sets: 3, reps: 12, order: 5, restSeconds: 60),
        PlannedExercise(id: 'adv_l7', exercise: _findExercise('band_calf_raise'), sets: 3, reps: 20, order: 6, restSeconds: 45),
      ],
    ),
  ],
);

final samplePrograms = [idfFoundationProgram, idfFullBodyProgram, idfAdvancedProgram];
