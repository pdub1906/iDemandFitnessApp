import '../models/exercise.dart';

final exerciseLibrary = <Exercise>[
  // ── Chest ─────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_chest_press',
    name: 'Resistance Band Chest Press',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    instructions:
        'Anchor the band behind you at chest height. Stand facing away and hold one end in each hand at chest level. '
        'Press both hands forward until your arms are fully extended. '
        'Return with control — feel the stretch across your chest. '
        'Keep your core tight and avoid flaring your elbows past 45°.',
  ),
  const Exercise(
    id: 'band_chest_fly',
    name: 'Resistance Band Chest Fly',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.shoulders],
    instructions:
        'Anchor the band behind you at shoulder height. Hold one end in each hand with arms wide and slightly bent. '
        'Bring both hands together in front of your chest in a hugging motion, squeezing the chest at the peak. '
        'Slowly open back to the start. Keep a slight bend in the elbows throughout.',
  ),
  const Exercise(
    id: 'band_push_up',
    name: 'Band-Resisted Push-Up',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    instructions:
        'Loop a band across your upper back and hold each end under your palms. '
        'Start in a high plank — hands just outside shoulder width, body in a straight line. '
        'Lower your chest to just above the floor, then push back up against the band resistance. '
        'The band adds progressive overload at the top where a standard push-up feels easiest.',
  ),
  const Exercise(
    id: 'band_incline_press',
    name: 'Band Incline Chest Press',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    instructions:
        'Anchor the band low behind you. Stand facing away and hold the ends at lower-chest height, angled upward. '
        'Press both hands up and forward at a 30–45° angle until arms are extended. '
        'Return with control. This hits the upper chest like an incline press.',
  ),

  // ── Back ──────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_row',
    name: 'Resistance Band Row',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    instructions:
        'Anchor the band at waist height in front of you. Hold one end in each hand and step back until you feel tension. '
        'Pull both hands to your lower ribs, driving elbows straight back and squeezing your shoulder blades together. '
        'Extend arms back fully before the next rep. Keep your back flat and core braced throughout.',
  ),
  const Exercise(
    id: 'band_lat_pulldown',
    name: 'Band Lat Pulldown',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    instructions:
        'Anchor the band overhead (door anchor or pull-up bar). Kneel or sit and grip the band with both hands wider than shoulder width. '
        'Pull the band down to your upper chest, squeezing your lats. '
        'Slowly return to full extension — feel the stretch at the top. '
        'Lean back slightly and keep your chest up.',
  ),
  const Exercise(
    id: 'band_pull_apart',
    name: 'Band Pull-Apart',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.shoulders],
    instructions:
        'Hold a resistance band in front of you with both hands at shoulder width, arms straight. '
        'Pull the band apart by moving both hands outward, squeezing your shoulder blades together at the end. '
        'Return to the start slowly. Keep arms nearly straight throughout.',
  ),
  const Exercise(
    id: 'band_single_arm_row',
    name: 'Band Single-Arm Row',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    instructions:
        'Anchor the band at waist height. Hold one end in one hand, step back and hinge slightly at the hips. '
        'Pull the band to your hip, driving your elbow straight back. '
        'Squeeze the lat at the top, then return to a full stretch. '
        'Complete all reps on one side before switching.',
  ),
  const Exercise(
    id: 'band_deadlift',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Resistance Band Deadlift',
    primaryMuscles: [MuscleGroup.back, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    instructions:
        'Stand on the middle of the band with feet hip-width apart. Hold one end in each hand at your sides. '
        'Hinge at the hips, sending them back and keeping your chest up and back flat. '
        'Drive through your heels and squeeze your glutes to stand tall. '
        'The band tension increases as you rise — constant load on the posterior chain.',
  ),
  const Exercise(
    id: 'assisted_pull_up',
    name: 'Band-Assisted Pull-Up',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    instructions:
        'Loop a heavy pull-up band over the bar and place one knee or foot in the loop. '
        'Hang from the bar with hands wider than shoulder width. '
        'Pull yourself up until your chin clears the bar, squeezing your lats. '
        'Lower slowly to a dead hang. The band assists at the bottom where pull-ups are hardest.',
  ),

  // ── Shoulders ─────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_shoulder_press',
    name: 'Band Shoulder Press',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.triceps],
    instructions:
        'Stand on the band with feet shoulder-width apart. Hold the ends at shoulder height with palms facing forward. '
        'Press both hands overhead until arms are fully extended. '
        'Lower back to shoulder height with control. '
        'Keep your core braced and avoid arching your lower back.',
  ),
  const Exercise(
    id: 'band_lateral_raise',
    name: 'Band Lateral Raise',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [],
    instructions:
        'Stand on the band and hold one end in each hand at your sides. '
        'Raise both arms out to the sides until they reach shoulder height, leading with your elbows. '
        'Pause briefly at the top, then lower slowly. '
        'Avoid shrugging — keep the tension on the side delts.',
  ),
  const Exercise(
    id: 'band_front_raise',
    name: 'Band Front Raise',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [],
    instructions:
        'Stand on the band and hold one end in each hand, palms facing down. '
        'Raise both arms straight in front of you to shoulder height. '
        'Lower slowly. Keep a slight bend in the elbows and avoid swinging.',
  ),
  const Exercise(
    id: 'band_face_pull',
    name: 'Band Face Pull',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.back],
    instructions:
        'Anchor the band at face height. Hold the end with both hands, arms extended. '
        'Pull the band toward your face, separating your hands as you pull. '
        'Elbows should flare out and finish higher than your hands. '
        'Squeeze the rear delts at the end, then return slowly.',
  ),
  const Exercise(
    id: 'band_rear_delt_fly',
    name: 'Band Rear Delt Fly',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.back],
    instructions:
        'Anchor the band in front of you at chest height. Cross your hands and hold each side. '
        'Hinge forward at the hips, then pull the band outward and back, squeezing your rear delts. '
        'Control the return. Go lighter than you think — this is an isolation movement.',
  ),

  // ── Biceps ────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_bicep_curl',
    name: 'Band Bicep Curl',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    instructions:
        'Stand on the middle of the band with feet shoulder-width apart. Hold one end in each hand, palms facing up. '
        'Keeping elbows pinned to your sides, curl both hands up toward your shoulders. '
        'Squeeze the biceps at the top, then lower slowly. '
        'The band tension increases as you curl for extra peak contraction.',
  ),
  const Exercise(
    id: 'band_hammer_curl',
    name: 'Band Hammer Curl',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    instructions:
        'Stand on the band with a neutral (palms-in) grip. '
        'Curl both hands up toward your shoulders keeping the neutral grip throughout. '
        'Squeeze at the top and lower with control. '
        'Keep elbows stationary — no drifting forward.',
  ),

  // ── Triceps ───────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_tricep_pushdown',
    name: 'Band Tricep Pushdown',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [],
    instructions:
        'Anchor the band overhead. Hold the end(s) with elbows tucked at your sides, arms bent at 90°. '
        'Push down until your arms are fully extended, squeezing the triceps hard. '
        'Return slowly — keep your elbows fixed throughout.',
  ),
  const Exercise(
    id: 'band_overhead_tricep_extension',
    name: 'Band Overhead Tricep Extension',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [],
    instructions:
        'Anchor the band low behind you or stand on it. Hold the band behind your head with both hands, elbows pointed up. '
        'Extend your arms overhead until fully locked out, squeezing the triceps. '
        'Lower back behind your head slowly. Keep your upper arms still — only the forearms move.',
  ),
  const Exercise(
    id: 'band_assisted_dip',
    name: 'Band-Assisted Dip',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.chest, MuscleGroup.shoulders],
    instructions:
        'Loop a heavy band over the parallel dip bars and place one knee or foot in the loop. '
        'Grip the bars and lower yourself until your upper arms are parallel to the floor. '
        'Press back up to lockout, squeezing your triceps. '
        'The band provides most assistance at the bottom.',
  ),

  // ── Core ──────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'plank',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Plank',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [],
    equipment: Equipment.bodyweight,
    instructions:
        'Start in a forearm plank — elbows under shoulders, body in a straight line. '
        'Squeeze your abs, glutes, and quads. Do not let your hips sag or rise. '
        'Breathe steadily and hold for the prescribed duration. '
        'Each "rep" counts as one hold of the target time.',
  ),
  const Exercise(
    id: 'band_pallof_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Band Pallof Press',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [],
    instructions:
        'Anchor the band at chest height beside you. Stand side-on to the anchor and hold the band with both hands at your chest. '
        'Press the band straight out in front of you, resisting rotation. Hold 1–2 seconds. '
        'Return to your chest. This is an anti-rotation core exercise — resist the urge to twist.',
  ),
  const Exercise(
    id: 'band_crunch',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Band Crunch',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [],
    instructions:
        'Anchor the band overhead. Kneel or sit and hold the ends behind your head. '
        'Crunch forward, bringing your elbows toward your knees and contracting your abs. '
        'Return slowly to the start. The band adds resistance throughout the full range.',
  ),

  // ── Legs ──────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Band Squat',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    instructions:
        'Stand on the band with feet shoulder-width apart. Hold the ends at shoulder height. '
        'Sit back and down, keeping your chest up and knees tracking over your toes. '
        'Descend until thighs are parallel to the floor. '
        'Drive through your heels to stand, squeezing your glutes at the top.',
  ),
  const Exercise(
    id: 'booty_band_squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Booty Band Squat',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    instructions:
        'Place a booty band just above your knees. Stand with feet shoulder-width apart. '
        'Push your knees outward against the band as you squat down. '
        'Descend until thighs are parallel. Drive up through your heels, maintaining outward knee pressure. '
        'The band activates the glute medius — focus on keeping knees out the whole time.',
  ),
  const Exercise(
    id: 'band_rdl',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Band Romanian Deadlift',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.back],
    instructions:
        'Stand on the band with feet hip-width apart. Hold the ends at your hips. '
        'Hinge at the hips, pushing them back as the band travels down your legs. '
        'Keep a slight bend in your knees and your back flat. '
        'Feel a strong hamstring stretch, then drive your hips forward to stand and squeeze your glutes at the top.',
  ),
  const Exercise(
    id: 'booty_band_lateral_walk',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Booty Band Lateral Walk',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.quads],
    instructions:
        'Place a booty band just above your knees. Sink into a quarter-squat. '
        'Step sideways, leading with one foot and following with the other, keeping tension on the band. '
        'Take 10–15 steps in one direction, then reverse. '
        'Keep your chest up and maintain the quarter-squat position the entire time.',
  ),
  const Exercise(
    id: 'booty_band_clamshell',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Booty Band Clamshell',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [],
    instructions:
        'Place a booty band just above your knees. Lie on your side with hips and knees bent at 45°. '
        'Keep your feet together and open your top knee upward like a clamshell, rotating at the hip. '
        'Squeeze your glute at the top, then lower slowly. '
        'Complete all reps on one side, then switch.',
  ),
  const Exercise(
    id: 'band_glute_bridge',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Band Glute Bridge',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    instructions:
        'Place a booty band just above your knees. Lie on your back, knees bent, feet flat on the floor. '
        'Drive through your heels to lift your hips until your body forms a straight line from shoulders to knees. '
        'Squeeze your glutes hard at the top. '
        'Lower slowly. Push your knees outward against the band throughout.',
  ),
  const Exercise(
    id: 'band_hip_thrust',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Band Hip Thrust',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    instructions:
        'Sit against a bench or chair, place a resistance band across your hips. '
        'Feet flat on the floor, knees bent at 90°. '
        'Drive your hips upward, squeezing your glutes hard at the top. '
        'Lower slowly until your hips are just above the floor, then drive back up.',
  ),
  const Exercise(
    id: 'band_lunge',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Band Lunge',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    instructions:
        'Stand on the band with both feet. Hold the ends at shoulder height. '
        'Step one foot forward into a lunge, lowering your back knee toward the floor. '
        'Front thigh parallel to the floor, front knee over your ankle. '
        'Push through the front heel to return to standing. Alternate legs each rep.',
  ),
  const Exercise(
    id: 'band_step_up',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Band Step-Up',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    instructions:
        'Stand on the band and hold the ends at your sides. Face a step or box. '
        'Place one full foot on the step and drive through the front heel to step up. '
        'No push-off from the back foot. '
        'Lower back down with control. Complete all reps on one leg, then switch.',
  ),
  const Exercise(
    id: 'band_calf_raise',
    name: 'Band Calf Raise',
    primaryMuscles: [MuscleGroup.calves],
    secondaryMuscles: [],
    instructions:
        'Stand on the middle of the band with the balls of your feet on a step edge. Hold the ends in your hands. '
        'Rise up onto your toes as high as possible, squeezing the calves at the top. '
        'Lower slowly until your heels drop below the step for a full stretch. '
        'Keep a slight bend in the knees throughout.',
  ),
  const Exercise(
    id: 'band_leg_curl',
    name: 'Band Leg Curl',
    primaryMuscles: [MuscleGroup.hamstrings],
    secondaryMuscles: [],
    instructions:
        'Anchor the band at ankle height in front of you. Loop the free end around one ankle and step back. '
        'Lie face down and curl your leg up against the band resistance, squeezing the hamstring at the top. '
        'Lower slowly to full extension. '
        'Complete all reps on one leg, then switch.',
  ),

  // ── Full Gym: Chest ──────────────────────────────────────────────────────────
  const Exercise(
    id: 'bench_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Bench Press',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    equipment: Equipment.barbell,
    instructions:
        'Lie flat on the bench with feet on the floor. Grip the bar just outside shoulder width. '
        'Lower the bar to your mid-chest with control, keeping elbows at roughly 45°. '
        'Press the bar back up explosively until arms are fully extended. Keep your back flat and core tight throughout.',
  ),
  const Exercise(
    id: 'db_flyes',
    name: 'DB Flies',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.shoulders],
    equipment: Equipment.dumbbell,
    instructions:
        'Lie on a flat bench holding dumbbells directly above your chest, palms facing each other. '
        'With a slight bend in your elbows, lower the dumbbells in a wide arc until you feel a stretch in your chest. '
        'Squeeze your chest to bring the dumbbells back up along the same arc. Do not lock out the elbows at the top.',
  ),
  const Exercise(
    id: 'incline_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Incline Press',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    equipment: Equipment.barbell,
    instructions:
        'Set the bench to a 30–45° incline. Grip the bar just outside shoulder width. '
        'Lower the bar to your upper chest with control. '
        'Press back up until arms are extended. Keep your feet flat and lower back against the pad.',
  ),
  const Exercise(
    id: 'smith_bench_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Smith Machine Flat Bench Press',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    equipment: Equipment.machine,
    instructions:
        'Lie flat on the bench with the bar lined up over your mid-chest. Grip just outside shoulder width. '
        'Unrack by rotating the hooks, lower the bar to your chest with a controlled eccentric, and pause briefly at the chest. '
        'Press back up until arms are fully extended. The fixed bar path lets you focus on driving through the chest.',
  ),
  const Exercise(
    id: 'smith_incline_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Smith Machine Incline Bench Press',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    equipment: Equipment.machine,
    instructions:
        'Set the bench to roughly a 30° incline under the Smith bar, lined up with your upper chest. '
        'Grip just outside shoulder width, unrack, and lower the bar to your upper chest with control. '
        'Press back up until arms are extended. Keep your feet flat and lower back against the pad.',
  ),
  const Exercise(
    id: 'pec_deck_fly',
    name: 'Pec Deck Fly',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.shoulders],
    equipment: Equipment.machine,
    instructions:
        'Sit with your back flat against the pad, forearms or hands on the handles at chest height. '
        'Squeeze your chest to bring the handles together in front of you. '
        'Hold the squeeze at the peak for a beat, then return slowly with a controlled negative. '
        'Keep your shoulders back and down throughout.',
  ),
  const Exercise(
    id: 'push_up',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Push Up',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.shoulders],
    equipment: Equipment.bodyweight,
    instructions:
        'Start in a high plank with hands slightly wider than shoulder width. '
        'Keep your body in a straight line from head to heels — no sagging hips. '
        'Lower your chest to just above the floor, then push back up. '
        'If needed, drop to your knees while keeping a straight back.',
  ),

  // ── Full Gym: Back ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'lat_pulldown',
    name: 'Lat Pulldown',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    equipment: Equipment.cable,
    instructions:
        'Sit at the cable machine and grip the bar wider than shoulder width, palms facing away. '
        'Lean back slightly and pull the bar down to your upper chest, squeezing your lats. '
        'Control the bar back up slowly until arms are fully extended. '
        'Avoid using momentum — let your back do the work.',
  ),
  const Exercise(
    id: 'bent_over_row',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Bent Over Row',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    equipment: Equipment.barbell,
    instructions:
        'Stand with feet hip-width apart, hinge at the hips until your torso is nearly parallel to the floor. '
        'Grip the bar just outside your knees. Pull the bar to your lower ribcage, driving elbows back. '
        'Squeeze your shoulder blades at the top, then lower with control. Keep your back flat throughout.',
  ),
  const Exercise(
    id: 'seated_cable_row',
    name: 'Seated Cable Row',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    equipment: Equipment.cable,
    instructions:
        'Sit upright at the cable row machine with feet on the platform and knees slightly bent. '
        'Pull the handle to your lower abdomen, driving elbows straight back. '
        'Squeeze your shoulder blades together at the end of the movement. '
        'Slowly extend arms back to the start — do not round your lower back.',
  ),
  const Exercise(
    id: 'smith_row',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Smith Machine Bent-Over Row',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    equipment: Equipment.machine,
    instructions:
        'Stand over the Smith bar with feet hip-width apart and hinge at the hips until your torso is close to parallel. '
        'Take an overhand grip just outside your knees. '
        'Pull the bar to your lower chest, driving elbows back and squeezing your shoulder blades. '
        'Lower with control. Keep your back flat the entire set.',
  ),
  const Exercise(
    id: 'db_single_arm_row',
    name: 'Dumbbell Single-Arm Row',
    primaryMuscles: [MuscleGroup.back],
    secondaryMuscles: [MuscleGroup.biceps],
    equipment: Equipment.dumbbell,
    instructions:
        'Place one knee and the same-side hand on a bench, holding a dumbbell in the other hand. '
        'Let the dumbbell hang for a full stretch at the bottom. '
        'Row the dumbbell up to your hip, driving the elbow back and keeping your torso square. '
        'Lower slowly back to the full stretch. Complete all reps, then switch sides.',
  ),
  const Exercise(
    id: 'deadlift',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Deadlift',
    primaryMuscles: [MuscleGroup.back, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.barbell,
    instructions:
        'Stand with feet hip-width apart, bar over mid-foot. Hinge down and grip the bar just outside your legs. '
        'Take a deep breath, brace your core, and drive through the floor to stand up. '
        'Keep the bar close to your body the entire way. Lock out hips and knees at the top. '
        'Lower back down by hinging at the hips first, then bending the knees.',
  ),

  // ── Full Gym: Shoulders ──────────────────────────────────────────────────────
  const Exercise(
    id: 'overhead_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Overhead Press',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.triceps],
    equipment: Equipment.barbell,
    instructions:
        'Stand with feet shoulder-width apart, bar resting on your upper chest, grip just outside shoulder width. '
        'Press the bar directly overhead, moving your head back slightly to clear your chin. '
        'Lock out your arms at the top, then lower the bar back to your chest with control. '
        'Keep your core braced and avoid arching your lower back.',
  ),
  const Exercise(
    id: 'lateral_raise',
    name: 'Lateral Raise',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [],
    equipment: Equipment.dumbbell,
    instructions:
        'Stand holding dumbbells at your sides, slight bend in your elbows. '
        'Raise both arms out to the side until they reach shoulder height, leading with your elbows. '
        'Pause briefly at the top, then lower slowly. '
        'Avoid shrugging your traps — keep tension on the side delts.',
  ),
  const Exercise(
    id: 'seated_db_press',
    name: 'Dumbbell Overhead Press (Seated)',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.triceps],
    equipment: Equipment.dumbbell,
    instructions:
        'Sit on an upright bench with dumbbells at shoulder height, palms facing forward or in a neutral grip. '
        'Press both dumbbells overhead until your arms are extended, without clanging them together. '
        'Lower back to shoulder height with control. '
        'Keep your lower back against the pad and core braced — no arching.',
  ),
  const Exercise(
    id: 'rear_delt_fly',
    name: 'DB Rear Delt Fly',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.back],
    equipment: Equipment.dumbbell,
    instructions:
        'Hinge forward at the hips with light dumbbells hanging below your chest, slight bend in the elbows. '
        'Raise the dumbbells out to the sides until they reach shoulder height, leading with your elbows. '
        'Focus on the contraction in your rear delts — not momentum. '
        'Lower slowly. Go lighter than you think; this is a contraction exercise.',
  ),
  const Exercise(
    id: 'face_pull',
    name: 'Face Pull',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.back],
    equipment: Equipment.cable,
    instructions:
        'Set a cable at face height with a rope attachment. Stand back and grip the rope with both hands. '
        'Pull the rope toward your face, separating your hands as you pull back. '
        'Elbows should flare out and finish higher than your hands. '
        'Squeeze at the end of the movement, then return slowly.',
  ),

  // ── Full Gym: Arms ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'barbell_curl',
    name: 'Barbell Curl',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.barbell,
    instructions:
        'Stand holding a barbell with an underhand grip, hands shoulder-width apart. '
        'Keeping your elbows pinned to your sides, curl the bar up toward your shoulders. '
        'Squeeze the biceps at the top, then lower slowly back to the start. '
        'Avoid swinging your body to generate momentum.',
  ),
  const Exercise(
    id: 'db_curl',
    name: 'Dumbbell Curl',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.dumbbell,
    instructions:
        'Stand holding dumbbells at your sides with an underhand grip. '
        'Keeping your elbows pinned to your sides, curl the dumbbells up toward your shoulders. '
        'Squeeze the biceps at the top, then lower slowly back to the start. '
        'No swinging — if you have to rock your body, the weight is too heavy.',
  ),
  const Exercise(
    id: 'hammer_curl',
    name: 'Hammer Curl',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.dumbbell,
    instructions:
        'Hold dumbbells at your sides with palms facing each other (neutral grip). '
        'Curl one or both dumbbells up toward your shoulder, keeping the neutral grip throughout. '
        'Squeeze at the top and lower with control. '
        'Keep elbows stationary — do not let them drift forward.',
  ),
  const Exercise(
    id: 'tricep_pushdown',
    name: 'Tricep Pushdown',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [],
    equipment: Equipment.cable,
    instructions:
        'Stand at a cable machine with a bar or rope attachment set at head height. '
        'Grip the attachment with elbows tucked at your sides. '
        'Push down until your arms are fully extended, squeezing the triceps. '
        'Return slowly to the start — keep elbows fixed throughout.',
  ),
  const Exercise(
    id: 'db_overhead_tricep_extension',
    name: 'Dumbbell Overhead Tricep Extension',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [],
    equipment: Equipment.dumbbell,
    instructions:
        'Sit or stand holding one dumbbell with both hands overhead, arms extended. '
        'Lower the dumbbell behind your head by bending only at the elbows, keeping them pointed forward. '
        'Extend back up and squeeze the triceps hard at lockout. '
        'Keep your upper arms still — only the forearms move.',
  ),
  const Exercise(
    id: 'skull_crusher',
    name: 'Skull Crusher',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [],
    equipment: Equipment.barbell,
    instructions:
        'Lie on a bench holding an EZ-bar or dumbbells directly above your chest, arms extended. '
        'Lower the weight toward your forehead by bending only at the elbows. '
        'Stop just before the weight reaches your head, then extend back up. '
        'Keep your upper arms perpendicular to the floor throughout.',
  ),

  // ── Full Gym: Legs ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Squat',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.barbell,
    instructions:
        'Stand with feet shoulder-width apart, bar across your upper traps. '
        'Brace your core, take a breath, and sit back and down, keeping your chest up. '
        'Descend until your thighs are parallel to the floor (or as low as mobility allows). '
        'Drive through your heels to stand back up. Knees should track over your toes.',
  ),
  const Exercise(
    id: 'romanian_deadlift',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Romanian Deadlift',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.back],
    equipment: Equipment.barbell,
    instructions:
        'Stand holding a barbell at hip height, feet hip-width apart. '
        'Hinge at the hips, pushing them back as you lower the bar down your legs. '
        'Keep a slight bend in your knees and your back flat. Lower until you feel a strong hamstring stretch. '
        'Drive your hips forward to return to standing — squeeze glutes at the top.',
  ),
  const Exercise(
    id: 'smith_squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Smith Machine Squat',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.machine,
    instructions:
        'Set the bar across your upper traps and place your feet slightly forward of the bar. '
        'Brace your core and sit back and down, keeping your chest up. '
        'Descend only through a pain-free range of motion — depth is earned, not forced. '
        'Drive through your heels to stand back up.',
  ),
  const Exercise(
    id: 'smith_rdl',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Smith Machine Romanian Deadlift',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.back],
    equipment: Equipment.machine,
    instructions:
        'Stand holding the Smith bar at hip height, feet hip-width apart. '
        'Hinge at the hips, pushing them back as the bar travels down your legs. '
        'Keep a slight bend in your knees and your back flat — you should feel a strong hamstring stretch. '
        'Drive your hips forward to return to standing and squeeze your glutes at the top.',
  ),
  const Exercise(
    id: 'leg_extension',
    name: 'Leg Extension',
    primaryMuscles: [MuscleGroup.quads],
    secondaryMuscles: [],
    equipment: Equipment.machine,
    instructions:
        'Sit in the machine with the pad on your shins just above the ankles. '
        'Extend your legs until they are fully straight, squeezing the quads hard at the top. '
        'Lower with control — do not let the stack slam. '
        'Keep your back against the pad and grip the handles for stability.',
  ),
  const Exercise(
    id: 'leg_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Leg Press',
    primaryMuscles: [MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings],
    equipment: Equipment.machine,
    instructions:
        'Sit in the leg press machine with feet shoulder-width apart on the platform. '
        'Lower the platform until your knees reach roughly 90°. '
        'Press through your heels to extend your legs, stopping just before locking out. '
        'Keep your lower back flat against the seat throughout.',
  ),
  const Exercise(
    id: 'leg_curl',
    name: 'Leg Curl',
    primaryMuscles: [MuscleGroup.hamstrings],
    secondaryMuscles: [],
    equipment: Equipment.machine,
    instructions:
        'Lie face down on the leg curl machine with the pad just above your heels. '
        'Curl your legs up toward your glutes as far as possible. '
        'Squeeze the hamstrings at the top, then lower slowly. '
        'Avoid lifting your hips off the pad.',
  ),
  const Exercise(
    id: 'calf_raise',
    name: 'Calf Raise',
    primaryMuscles: [MuscleGroup.calves],
    secondaryMuscles: [],
    equipment: Equipment.bodyweight,
    instructions:
        'Stand on the edge of a step or calf raise platform, heels hanging off. '
        'Rise up onto your toes as high as possible, squeezing the calves. '
        'Slowly lower your heels below the platform level for a full stretch. '
        'Keep a slight bend in your knees throughout.',
  ),
  const Exercise(
    id: 'smith_calf_raise',
    name: 'Standing Calf Raise (Smith)',
    primaryMuscles: [MuscleGroup.calves],
    secondaryMuscles: [],
    equipment: Equipment.machine,
    instructions:
        'Stand under the Smith bar with the balls of your feet on a block or plate, heels hanging off. '
        'Rise up onto your toes as high as possible, squeezing the calves at the top. '
        'Lower slowly until your heels drop below the platform for a full stretch at the bottom. '
        'Keep your knees nearly straight throughout.',
  ),
  const Exercise(
    id: 'db_walking_lunge',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Dumbbell Walking Lunge',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    equipment: Equipment.dumbbell,
    instructions:
        'Hold dumbbells at your sides and step forward into a lunge, lowering your back knee toward the floor. '
        'Front thigh parallel to the floor, front knee over your ankle. '
        'Push through the front heel and step straight into the next lunge with the other leg. '
        'If your hip flares up, stop and substitute a goblet squat to a box.',
  ),
  const Exercise(
    id: 'db_step_up',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Dumbbell Step-Up',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    equipment: Equipment.dumbbell,
    instructions:
        'Hold dumbbells at your sides facing a bench or box. '
        'Place one full foot on the bench and drive through the front heel to step up — '
        'no push-off from the back foot. '
        'Lower back down with control. Complete all reps on one leg, then switch.',
  ),
  const Exercise(
    id: 'lunge',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Lunge',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    equipment: Equipment.bodyweight,
    instructions:
        'Stand with feet together. Step one foot forward and lower your back knee toward the floor. '
        'Front thigh should be parallel to the floor, front knee over your ankle. '
        'Push through the front heel to return to standing. Alternate legs each rep. '
        'Keep your torso upright throughout.',
  ),

  // ── Full Gym: Core ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'crunch',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Crunch',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [],
    equipment: Equipment.bodyweight,
    instructions:
        'Lie on your back with knees bent, feet flat on the floor. '
        'Place hands lightly behind your head — do not pull on your neck. '
        'Curl your upper back off the floor by contracting your abs. '
        'Pause at the top, then lower with control. Keep your lower back on the floor throughout.',
  ),
];
