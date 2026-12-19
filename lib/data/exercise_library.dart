import '../models/exercise.dart';

final exerciseLibrary = <Exercise>[
  // ── Chest ─────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_chest_press',
    name: 'Resistance Band Chest Press',
    videoUrl: 'https://www.youtube.com/watch?v=4B6O2dHDjBw',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    instructions:
        'Anchor the band behind you at chest height. Stand facing away and hold one end in each hand at chest level. '
        'Press both hands forward until your arms are fully extended. '
        'Return with control — feel the stretch across your chest. '
        'Keep your core tight and avoid flaring your elbows past 45°.',
  ),
  const Exercise(
    id: 'band_chest_fly',
    name: 'Resistance Band Chest Fly',
    videoUrl: 'https://www.youtube.com/watch?v=NzL2vHS6DbQ',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts],
    instructions:
        'Anchor the band behind you at shoulder height. Hold one end in each hand with arms wide and slightly bent. '
        'Bring both hands together in front of your chest in a hugging motion, squeezing the chest at the peak. '
        'Slowly open back to the start. Keep a slight bend in the elbows throughout.',
  ),
  const Exercise(
    id: 'band_push_up',
    name: 'Band-Resisted Push-Up',
    videoUrl: 'https://www.youtube.com/watch?v=8cTohcawjCM',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps, MuscleGroup.core],
    instructions:
        'Loop a band across your upper back and hold each end under your palms. '
        'Start in a high plank — hands just outside shoulder width, body in a straight line. '
        'Lower your chest to just above the floor, then push back up against the band resistance. '
        'The band adds progressive overload at the top where a standard push-up feels easiest.',
  ),
  const Exercise(
    id: 'band_incline_press',
    name: 'Band Incline Chest Press',
    videoUrl: 'https://www.youtube.com/watch?v=IImCCnc9nhU',
    primaryMuscles: [MuscleGroup.upperChest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    instructions:
        'Anchor the band low behind you. Stand facing away and hold the ends at lower-chest height, angled upward. '
        'Press both hands up and forward at a 30–45° angle until arms are extended. '
        'Return with control. This hits the upper chest like an incline press.',
  ),

  // ── Back ──────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_row',
    name: 'Resistance Band Row',
    videoUrl: 'https://www.youtube.com/watch?v=ysAjxPSFC7M',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.obliques],
    instructions:
        'Anchor the band at waist height in front of you. Hold one end in each hand and step back until you feel tension. '
        'Pull both hands to your lower ribs, driving elbows straight back and squeezing your shoulder blades together. '
        'Extend arms back fully before the next rep. Keep your back flat and core braced throughout.',
  ),
  const Exercise(
    id: 'band_lat_pulldown',
    name: 'Band Lat Pulldown',
    videoUrl: 'https://www.youtube.com/watch?v=o5bXFrdw5iI',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.biceps, MuscleGroup.midBack, MuscleGroup.rearDelts],
    instructions:
        'Anchor the band overhead (door anchor or pull-up bar). Kneel or sit and grip the band with both hands wider than shoulder width. '
        'Pull the band down to your upper chest, squeezing your lats. '
        'Slowly return to full extension — feel the stretch at the top. '
        'Lean back slightly and keep your chest up.',
  ),
  const Exercise(
    id: 'band_pull_apart',
    name: 'Band Pull-Apart',
    videoUrl: 'https://www.youtube.com/watch?v=WqdNDTTe-9g',
    primaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.upperTraps],
    instructions:
        'Hold a resistance band in front of you with both hands at shoulder width, arms straight. '
        'Pull the band apart by moving both hands outward, squeezing your shoulder blades together at the end. '
        'Return to the start slowly. Keep arms nearly straight throughout.',
  ),
  const Exercise(
    id: 'band_single_arm_row',
    name: 'Band Single-Arm Row',
    videoUrl: 'https://www.youtube.com/watch?v=WCC6YtrrPVA',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.obliques],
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
    videoUrl: 'https://www.youtube.com/watch?v=DzgMIPH9_sw',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.lowerBack, MuscleGroup.quads, MuscleGroup.forearms, MuscleGroup.upperTraps],
    stabilizerMuscles: [MuscleGroup.core],
    instructions:
        'Stand on the middle of the band with feet hip-width apart. Hold one end in each hand at your sides. '
        'Hinge at the hips, sending them back and keeping your chest up and back flat. '
        'Drive through your heels and squeeze your glutes to stand tall. '
        'The band tension increases as you rise — constant load on the posterior chain.',
  ),
  const Exercise(
    id: 'assisted_pull_up',
    name: 'Band-Assisted Pull-Up',
    videoUrl: 'https://www.youtube.com/watch?v=B_VkNQS5YLs',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.biceps, MuscleGroup.midBack, MuscleGroup.rearDelts, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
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
    videoUrl: 'https://www.youtube.com/watch?v=0rLjkQweIDg',
    primaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.upperTraps],
    stabilizerMuscles: [MuscleGroup.core],
    instructions:
        'Stand on the band with feet shoulder-width apart. Hold the ends at shoulder height with palms facing forward. '
        'Press both hands overhead until arms are fully extended. '
        'Lower back to shoulder height with control. '
        'Keep your core braced and avoid arching your lower back.',
  ),
  const Exercise(
    id: 'band_lateral_raise',
    name: 'Band Lateral Raise',
    videoUrl: 'https://www.youtube.com/watch?v=gfEyrmxbCbw',
    primaryMuscles: [MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.upperTraps],
    instructions:
        'Stand on the band and hold one end in each hand at your sides. '
        'Raise both arms out to the sides until they reach shoulder height, leading with your elbows. '
        'Pause briefly at the top, then lower slowly. '
        'Avoid shrugging — keep the tension on the side delts.',
  ),
  const Exercise(
    id: 'band_front_raise',
    name: 'Band Front Raise',
    videoUrl: 'https://www.youtube.com/watch?v=gKvsnHjpSbU',
    primaryMuscles: [MuscleGroup.frontDelts],
    secondaryMuscles: [MuscleGroup.upperChest],
    instructions:
        'Stand on the band and hold one end in each hand, palms facing down. '
        'Raise both arms straight in front of you to shoulder height. '
        'Lower slowly. Keep a slight bend in the elbows and avoid swinging.',
  ),
  const Exercise(
    id: 'band_face_pull',
    name: 'Band Face Pull',
    videoUrl: 'https://www.youtube.com/watch?v=AlTGQrDOd98',
    primaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.upperTraps, MuscleGroup.biceps],
    instructions:
        'Anchor the band at face height. Hold the end with both hands, arms extended. '
        'Pull the band toward your face, separating your hands as you pull. '
        'Elbows should flare out and finish higher than your hands. '
        'Squeeze the rear delts at the end, then return slowly.',
  ),
  const Exercise(
    id: 'band_rear_delt_fly',
    name: 'Band Rear Delt Fly',
    videoUrl: 'https://www.youtube.com/watch?v=TVTP8Q1T3K8',
    primaryMuscles: [MuscleGroup.rearDelts],
    secondaryMuscles: [MuscleGroup.midBack, MuscleGroup.upperTraps],
    instructions:
        'Anchor the band in front of you at chest height. Cross your hands and hold each side. '
        'Hinge forward at the hips, then pull the band outward and back, squeezing your rear delts. '
        'Control the return. Go lighter than you think — this is an isolation movement.',
  ),

  // ── Biceps ────────────────────────────────────────────────────────────────
  const Exercise(
    id: 'band_bicep_curl',
    name: 'Band Bicep Curl',
    videoUrl: 'https://www.youtube.com/watch?v=0Q5AxBF6f0M',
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
    videoUrl: 'https://www.youtube.com/watch?v=LZjpJ02uiyM',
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
    videoUrl: 'https://www.youtube.com/watch?v=Y3CDzx-oj3k',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.forearms],
    instructions:
        'Anchor the band overhead. Hold the end(s) with elbows tucked at your sides, arms bent at 90°. '
        'Push down until your arms are fully extended, squeezing the triceps hard. '
        'Return slowly — keep your elbows fixed throughout.',
  ),
  const Exercise(
    id: 'band_overhead_tricep_extension',
    name: 'Band Overhead Tricep Extension',
    videoUrl: 'https://www.youtube.com/watch?v=8GVCO0oklnI',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.shoulders],
    instructions:
        'Anchor the band low behind you or stand on it. Hold the band behind your head with both hands, elbows pointed up. '
        'Extend your arms overhead until fully locked out, squeezing the triceps. '
        'Lower back behind your head slowly. Keep your upper arms still — only the forearms move.',
  ),
  const Exercise(
    id: 'band_assisted_dip',
    name: 'Band-Assisted Dip',
    videoUrl: 'https://www.youtube.com/watch?v=DYscIXB54ZM',
    primaryMuscles: [MuscleGroup.triceps, MuscleGroup.lowerChest],
    secondaryMuscles: [MuscleGroup.frontDelts],
    stabilizerMuscles: [MuscleGroup.core],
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
    videoUrl: 'https://www.youtube.com/watch?v=1IJp0aPcXtg',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.glutes],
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
    videoUrl: 'https://www.youtube.com/watch?v=iBDXkpKDRy8',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.glutes],
    instructions:
        'Anchor the band at chest height beside you. Stand side-on to the anchor and hold the band with both hands at your chest. '
        'Press the band straight out in front of you, resisting rotation. Hold 1–2 seconds. '
        'Return to your chest. This is an anti-rotation core exercise — resist the urge to twist.',
  ),
  const Exercise(
    id: 'band_crunch',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Band Crunch',
    videoUrl: 'https://www.youtube.com/watch?v=SJRcceBnr84',
    primaryMuscles: [MuscleGroup.abs],
    secondaryMuscles: [MuscleGroup.obliques],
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
    videoUrl: 'https://www.youtube.com/watch?v=duP-UZsfOaQ',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    stabilizerMuscles: [MuscleGroup.obliques],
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
    videoUrl: 'https://www.youtube.com/watch?v=IfrmZliLqYs',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hipAbductors, MuscleGroup.hamstrings],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.obliques],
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
    videoUrl: 'https://www.youtube.com/watch?v=NaKsZos0bIY',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.lowerBack, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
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
    videoUrl: 'https://www.youtube.com/watch?v=y_bqFDQZSHQ',
    primaryMuscles: [MuscleGroup.hipAbductors, MuscleGroup.gluteMedius],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.quads],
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
    videoUrl: 'https://www.youtube.com/watch?v=kO2Me7E83DQ',
    primaryMuscles: [MuscleGroup.gluteMedius, MuscleGroup.hipAbductors],
    secondaryMuscles: [MuscleGroup.glutes],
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
    videoUrl: 'https://www.youtube.com/watch?v=gOOo1nmydeA',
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
    videoUrl: 'https://www.youtube.com/watch?v=1hZv0N2szAE',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.quads],
    stabilizerMuscles: [MuscleGroup.core],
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
    videoUrl: 'https://www.youtube.com/watch?v=fyMtTB2oYTs',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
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
    videoUrl: 'https://www.youtube.com/watch?v=HkmQYe7JzVs',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    instructions:
        'Stand on the band and hold the ends at your sides. Face a step or box. '
        'Place one full foot on the step and drive through the front heel to step up. '
        'No push-off from the back foot. '
        'Lower back down with control. Complete all reps on one leg, then switch.',
  ),
  const Exercise(
    id: 'band_calf_raise',
    name: 'Band Calf Raise',
    videoUrl: 'https://www.youtube.com/watch?v=3kNjhqBysrY',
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
    videoUrl: 'https://www.youtube.com/watch?v=-YGPKH3rxA4',
    primaryMuscles: [MuscleGroup.hamstrings],
    secondaryMuscles: [MuscleGroup.calves],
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
    videoUrl: 'https://www.youtube.com/watch?v=vcBig73ojpE',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    equipment: Equipment.barbell,
    instructions:
        'Lie flat on the bench with feet on the floor. Grip the bar just outside shoulder width. '
        'Lower the bar to your mid-chest with control, keeping elbows at roughly 45°. '
        'Press the bar back up explosively until arms are fully extended. Keep your back flat and core tight throughout.',
  ),
  const Exercise(
    id: 'db_flyes',
    name: 'DB Flies',
    videoUrl: 'https://www.youtube.com/watch?v=iHa_7sMa8mU',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts],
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
    videoUrl: 'https://www.youtube.com/watch?v=sK4Rvug6ufo',
    primaryMuscles: [MuscleGroup.upperChest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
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
    videoUrl: 'https://www.youtube.com/watch?v=TxPLcd2deyY',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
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
    videoUrl: 'https://www.youtube.com/watch?v=yFQshytandQ',
    primaryMuscles: [MuscleGroup.upperChest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    equipment: Equipment.machine,
    instructions:
        'Set the bench to roughly a 30° incline under the Smith bar, lined up with your upper chest. '
        'Grip just outside shoulder width, unrack, and lower the bar to your upper chest with control. '
        'Press back up until arms are extended. Keep your feet flat and lower back against the pad.',
  ),
  const Exercise(
    id: 'pec_deck_fly',
    name: 'Pec Deck Fly',
    videoUrl: 'https://www.youtube.com/watch?v=10hg4LAa7UQ',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts],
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
    videoUrl: 'https://www.youtube.com/watch?v=Zi6c09DRGxk',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    instructions:
        'Start in a high plank with hands slightly wider than shoulder width. '
        'Keep your body in a straight line from head to heels — no sagging hips. '
        'Lower your chest to just above the floor, then push back up. '
        'If needed, drop to your knees while keeping a straight back.',
  ),
  const Exercise(
    id: 'incline_db_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Incline Dumbbell Press',
    videoUrl: 'https://www.youtube.com/watch?v=oZVCBM9f8Eo',
    primaryMuscles: [MuscleGroup.upperChest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    equipment: Equipment.dumbbell,
    instructions:
        'Set the bench to a 30–45° incline. Press the dumbbells up over your upper chest, palms forward. '
        'Lower with control until your upper arms are just past parallel with the floor. '
        'Press back up without locking out. Keep your shoulder blades pulled back throughout.',
  ),
  const Exercise(
    id: 'flat_db_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Flat Dumbbell Press',
    videoUrl: 'https://www.youtube.com/watch?v=kgr3lCKx6_M',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    equipment: Equipment.dumbbell,
    instructions:
        'Lie flat on the bench holding a dumbbell in each hand at chest level, palms forward. '
        'Press both dumbbells straight up until arms are extended, without letting them drift together. '
        'Lower with control until your upper arms are roughly parallel with the floor, then press back up.',
  ),
  const Exercise(
    id: 'cable_fly',
    name: 'Cable Fly',
    videoUrl: 'https://www.youtube.com/watch?v=JUDTGZh4rhg',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts],
    equipment: Equipment.cable,
    instructions:
        'Set both pulleys to chest height and grab a handle in each hand, stepping forward until arms are wide. '
        'With a slight bend in your elbows, bring your hands together in front of your chest in an arcing motion. '
        'Squeeze your chest at the peak, then return slowly with control. Keep a slight forward lean throughout.',
  ),
  const Exercise(
    id: 'dip',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Dips',
    videoUrl: 'https://www.youtube.com/watch?v=vi1-BOcj3cQ',
    primaryMuscles: [MuscleGroup.lowerChest, MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.frontDelts],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.bodyweight,
    instructions:
        'Support yourself on parallel bars with arms locked out, leaning slightly forward to target the chest. '
        'Lower yourself until your shoulders dip just below your elbows. '
        'Press back up to full lockout. Keep your core braced and avoid flaring your elbows too wide.',
  ),

  // ── Full Gym: Back ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'lat_pulldown',
    name: 'Lat Pulldown',
    videoUrl: 'https://www.youtube.com/watch?v=SALxEARiMkw',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.biceps, MuscleGroup.midBack, MuscleGroup.rearDelts],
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
    videoUrl: 'https://www.youtube.com/watch?v=HW1tV_ilN68',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps, MuscleGroup.lowerBack],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.obliques],
    equipment: Equipment.barbell,
    instructions:
        'Stand with feet hip-width apart, hinge at the hips until your torso is nearly parallel to the floor. '
        'Grip the bar just outside your knees. Pull the bar to your lower ribcage, driving elbows back. '
        'Squeeze your shoulder blades at the top, then lower with control. Keep your back flat throughout.',
  ),
  const Exercise(
    id: 'seated_cable_row',
    name: 'Seated Cable Row',
    videoUrl: 'https://www.youtube.com/watch?v=rnnZr62A94s',
    primaryMuscles: [MuscleGroup.midBack, MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps],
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
    videoUrl: 'https://www.youtube.com/watch?v=tGGq2VZIW_M',
    primaryMuscles: [MuscleGroup.midBack, MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps, MuscleGroup.lowerBack],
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
    videoUrl: 'https://www.youtube.com/watch?v=EqEOuGFyOgc',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.obliques],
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
    videoUrl: 'https://www.youtube.com/watch?v=hCDzSR6bW10',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes, MuscleGroup.lowerBack],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.upperTraps, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.barbell,
    instructions:
        'Stand with feet hip-width apart, bar over mid-foot. Hinge down and grip the bar just outside your legs. '
        'Take a deep breath, brace your core, and drive through the floor to stand up. '
        'Keep the bar close to your body the entire way. Lock out hips and knees at the top. '
        'Lower back down by hinging at the hips first, then bending the knees.',
  ),
  const Exercise(
    id: 'pull_up',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Pull-Ups',
    videoUrl: 'https://www.youtube.com/watch?v=sIvJTfGxdFo',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.biceps, MuscleGroup.midBack, MuscleGroup.rearDelts],
    stabilizerMuscles: [MuscleGroup.forearms, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    movementPattern: MovementPattern.pull,
    movementType: 'Compound',
    mechanic: 'Strength',
    force: 'Pull',
    instructions:
        'Hang from the bar with an overhand grip, slightly wider than shoulder width. '
        'Pull yourself up by driving your elbows down until your chin clears the bar. '
        'Lower back down under control to a full hang. Avoid kipping or swinging.',
  ),
  const Exercise(
    id: 'chin_up',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Chin-Ups',
    videoUrl: 'https://www.youtube.com/watch?v=dYDJpuDiJGc',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.midBack, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.bodyweight,
    instructions:
        'Hang from the bar with an underhand grip, hands shoulder-width apart. '
        'Pull yourself up until your chin clears the bar, keeping your elbows close to your body. '
        'Lower back down under control to a full hang. This grip biases the biceps more than a pull-up.',
  ),
  const Exercise(
    id: 'close_grip_lat_pulldown',
    name: 'Close-Grip Lat Pulldown',
    videoUrl: 'https://www.youtube.com/watch?v=mUoo2l-p8Hw',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.biceps, MuscleGroup.midBack],
    equipment: Equipment.cable,
    instructions:
        'Attach a close (V-grip or straight) handle to the lat pulldown. Sit with thighs secured under the pad. '
        'Pull the handle down to your upper chest, driving your elbows down and back. '
        'Squeeze your lats at the bottom, then return with control to a full stretch.',
  ),
  const Exercise(
    id: 'single_arm_lat_pulldown',
    name: 'Single-Arm Lat Pulldown',
    videoUrl: 'https://www.youtube.com/watch?v=GJwgug4jytc',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.biceps, MuscleGroup.rearDelts],
    equipment: Equipment.cable,
    instructions:
        'Attach a single handle to the lat pulldown. Sit sideways or facing the machine, gripping with one hand overhead. '
        'Pull the handle down toward your hip, driving the elbow down and back and squeezing your lat. '
        'Return with control to a full stretch. Complete all reps on one side before switching.',
  ),
  const Exercise(
    id: 'straight_arm_pulldown',
    name: 'Straight-Arm Pulldown',
    videoUrl: 'https://www.youtube.com/watch?v=WJXtu9F9K0g',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.core],
    equipment: Equipment.cable,
    instructions:
        'Stand facing a high cable with a straight or rope attachment, arms extended overhead with a slight bend. '
        'Keeping your arms straight, pull the bar down in an arc until it reaches your thighs. '
        'Squeeze your lats at the bottom, then let it return with control to the start.',
  ),
  const Exercise(
    id: 'chest_supported_row',
    name: 'Chest-Supported Row',
    videoUrl: 'https://www.youtube.com/watch?v=_b6ch2nIchk',
    primaryMuscles: [MuscleGroup.midBack, MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps],
    equipment: Equipment.machine,
    instructions:
        'Lie chest-down on the pad, gripping the handles with arms extended. '
        'Pull both handles back, driving your elbows past your torso and squeezing your shoulder blades together. '
        'Return with control to a full stretch. The chest support removes momentum from the lower back.',
  ),
  const Exercise(
    id: 't_bar_row',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'T-Bar Row',
    videoUrl: 'https://www.youtube.com/watch?v=5foJiIVhs8Q',
    primaryMuscles: [MuscleGroup.midBack, MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps, MuscleGroup.upperTraps],
    equipment: Equipment.machine,
    instructions:
        'Straddle the T-bar with a hip hinge, chest up and back flat. Grip the handles with arms extended. '
        'Pull the weight up to your torso, driving your elbows back and squeezing your shoulder blades together. '
        'Lower with control to a full stretch without rounding your back.',
  ),

  // ── Full Gym: Shoulders ──────────────────────────────────────────────────────
  const Exercise(
    id: 'overhead_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Overhead Press',
    videoUrl: 'https://www.youtube.com/watch?v=_RlRDWO2jfg',
    primaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.upperTraps],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.barbell,
    movementPattern: MovementPattern.press,
    movementType: 'Compound',
    mechanic: 'Strength',
    force: 'Push',
    instructions:
        'Stand with feet shoulder-width apart, bar resting on your upper chest, grip just outside shoulder width. '
        'Press the bar directly overhead, moving your head back slightly to clear your chin. '
        'Lock out your arms at the top, then lower the bar back to your chest with control. '
        'Keep your core braced and avoid arching your lower back.',
  ),
  const Exercise(
    id: 'lateral_raise',
    name: 'Lateral Raise',
    videoUrl: 'https://www.youtube.com/watch?v=21lYP86dHW4',
    primaryMuscles: [MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.upperTraps],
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
    videoUrl: 'https://www.youtube.com/watch?v=C0We_bEyxlM',
    primaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.sideDelts],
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
    videoUrl: 'https://www.youtube.com/watch?v=buuYPLVXsJg',
    primaryMuscles: [MuscleGroup.rearDelts],
    secondaryMuscles: [MuscleGroup.midBack, MuscleGroup.upperTraps],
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
    videoUrl: 'https://www.youtube.com/watch?v=UMGpxwhsy_k',
    primaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.upperTraps, MuscleGroup.biceps],
    equipment: Equipment.cable,
    instructions:
        'Set a cable at face height with a rope attachment. Stand back and grip the rope with both hands. '
        'Pull the rope toward your face, separating your hands as you pull back. '
        'Elbows should flare out and finish higher than your hands. '
        'Squeeze at the end of the movement, then return slowly.',
  ),
  const Exercise(
    id: 'arnold_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Arnold Press',
    videoUrl: 'https://www.youtube.com/watch?v=ris9tKqMwgU',
    primaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.upperChest],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.dumbbell,
    instructions:
        'Sit holding dumbbells in front of your shoulders, palms facing you. '
        'Press up while rotating your palms to face forward, finishing with arms extended overhead. '
        'Reverse the rotation as you lower back to the start. The rotation adds extra work through the whole shoulder.',
  ),
  const Exercise(
    id: 'reverse_pec_deck',
    name: 'Reverse Pec Deck',
    videoUrl: 'https://www.youtube.com/watch?v=dC7jhEk-29A',
    primaryMuscles: [MuscleGroup.rearDelts],
    secondaryMuscles: [MuscleGroup.midBack, MuscleGroup.upperTraps],
    equipment: Equipment.machine,
    instructions:
        'Sit facing the pad with your chest against it, gripping the handles in front of you. '
        'Pull your arms out and back in a wide arc, squeezing your rear delts and shoulder blades together. '
        'Return with control to the start. Keep a slight bend in the elbows throughout.',
  ),

  // ── Full Gym: Arms ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'barbell_curl',
    name: 'Barbell Curl',
    videoUrl: 'https://www.youtube.com/watch?v=KS-1_r9K4XA',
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
    videoUrl: 'https://www.youtube.com/watch?v=KS-1_r9K4XA',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.dumbbell,
    movementPattern: MovementPattern.curl,
    movementType: 'Isolation',
    mechanic: 'Strength',
    force: 'Pull',
    instructions:
        'Stand holding dumbbells at your sides with an underhand grip. '
        'Keeping your elbows pinned to your sides, curl the dumbbells up toward your shoulders. '
        'Squeeze the biceps at the top, then lower slowly back to the start. '
        'No swinging — if you have to rock your body, the weight is too heavy.',
  ),
  const Exercise(
    id: 'hammer_curl',
    name: 'Hammer Curl',
    videoUrl: 'https://www.youtube.com/watch?v=j19PaQSE_Nc',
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
    videoUrl: 'https://www.youtube.com/watch?v=fIXvhr5URd4',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.forearms],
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
    videoUrl: 'https://www.youtube.com/watch?v=O7e8j8K3cJo',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.shoulders],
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
    videoUrl: 'https://www.youtube.com/watch?v=gXbSA9EKUtA',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.barbell,
    instructions:
        'Lie on a bench holding an EZ-bar or dumbbells directly above your chest, arms extended. '
        'Lower the weight toward your forehead by bending only at the elbows. '
        'Stop just before the weight reaches your head, then extend back up. '
        'Keep your upper arms perpendicular to the floor throughout.',
  ),
  const Exercise(
    id: 'ez_bar_curl',
    name: 'EZ-Bar Curl',
    videoUrl: 'https://www.youtube.com/watch?v=d2r5TCqnR4Y',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.barbell,
    instructions:
        'Grip the EZ-bar on the angled sections, hands roughly shoulder-width apart. '
        'Curl the bar up while keeping your elbows pinned to your sides. '
        'Squeeze at the top, then lower with control to a full stretch. The angled grip is easier on the wrists than a straight bar.',
  ),
  const Exercise(
    id: 'incline_curl',
    name: 'Incline Curl',
    videoUrl: 'https://www.youtube.com/watch?v=DCe8f6vMe9A',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.dumbbell,
    instructions:
        'Sit back on an incline bench with a dumbbell in each hand, arms hanging straight down. '
        'Curl both dumbbells up without letting your elbows drift forward. '
        'Squeeze at the top, then lower with control to a full stretch. The incline keeps constant tension on the biceps.',
  ),
  const Exercise(
    id: 'close_grip_bench_press',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Close-Grip Bench Press',
    videoUrl: 'https://www.youtube.com/watch?v=g4VkufehmUU',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.chest, MuscleGroup.frontDelts],
    equipment: Equipment.barbell,
    instructions:
        'Lie flat on the bench and grip the bar just inside shoulder width. '
        'Lower the bar to your lower chest, keeping your elbows tucked close to your body. '
        'Press back up by driving through your triceps until arms are extended.',
  ),

  // ── Full Gym: Legs ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Squat',
    videoUrl: 'https://www.youtube.com/watch?v=nEQQle9-0NA',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.obliques],
    equipment: Equipment.barbell,
    movementPattern: MovementPattern.squat,
    movementType: 'Compound',
    mechanic: 'Strength',
    force: 'Push',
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
    videoUrl: 'https://www.youtube.com/watch?v=_oyxCn2iSjU',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.lowerBack, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.barbell,
    movementPattern: MovementPattern.hinge,
    movementType: 'Compound',
    mechanic: 'Strength',
    force: 'Pull',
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
    videoUrl: 'https://www.youtube.com/watch?v=vlEWja5L-g8',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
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
    videoUrl: 'https://www.youtube.com/watch?v=pwGLw2xJCGw',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.lowerBack],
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
    videoUrl: 'https://www.youtube.com/watch?v=d3d2yz7V26c',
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
    videoUrl: 'https://www.youtube.com/watch?v=B6rGDcfyPto',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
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
    videoUrl: 'https://www.youtube.com/watch?v=3gZm9wGTsEo',
    primaryMuscles: [MuscleGroup.hamstrings],
    secondaryMuscles: [MuscleGroup.calves],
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
    videoUrl: 'https://www.youtube.com/watch?v=4HQ8Am9IuME',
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
    videoUrl: 'https://www.youtube.com/watch?v=FNdI5TynYxs',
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
    videoUrl: 'https://www.youtube.com/watch?v=_DLIS8SySzs',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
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
    videoUrl: 'https://www.youtube.com/watch?v=hgkk12L_Umk',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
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
    videoUrl: 'https://www.youtube.com/watch?v=Pwsn3HR4L90',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    instructions:
        'Stand with feet together. Step one foot forward and lower your back knee toward the floor. '
        'Front thigh should be parallel to the floor, front knee over your ankle. '
        'Push through the front heel to return to standing. Alternate legs each rep. '
        'Keep your torso upright throughout.',
  ),
  const Exercise(
    id: 'front_squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Front Squat',
    videoUrl: 'https://www.youtube.com/watch?v=v-mQm_droHg',
    primaryMuscles: [MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.core, MuscleGroup.upperBack],
    stabilizerMuscles: [MuscleGroup.obliques],
    equipment: Equipment.barbell,
    instructions:
        'Rack the bar across the front of your shoulders, elbows high, fingertips lightly under the bar. '
        'Squat down keeping your torso as upright as possible, hips below your knees at the bottom. '
        'Drive through your heels to stand back up. The front-loaded bar demands more core and upper-back tightness than a back squat.',
  ),
  const Exercise(
    id: 'hack_squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Hack Squat',
    videoUrl: 'https://www.youtube.com/watch?v=-lAnEGH2blE',
    primaryMuscles: [MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings],
    equipment: Equipment.machine,
    instructions:
        'Set your back and shoulders against the pads, feet shoulder-width on the platform. '
        'Release the safety handles and lower until your knees reach about 90°. '
        'Drive through your heels to press back up. The fixed path lets you push quads hard with less balance demand.',
  ),
  const Exercise(
    id: 'bulgarian_split_squat',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Bulgarian Split Squat',
    videoUrl: 'https://www.youtube.com/watch?v=kkdmHTASZg8',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles, MuscleGroup.core, MuscleGroup.obliques],
    equipment: Equipment.dumbbell,
    instructions:
        'Rest the top of one foot on a bench behind you, holding a dumbbell in each hand. '
        'Lower straight down until your back knee nearly touches the floor. '
        'Drive through your front heel to stand back up. Complete all reps on one leg before switching.',
  ),
  const Exercise(
    id: 'trap_bar_deadlift',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Trap Bar Deadlift',
    videoUrl: 'https://www.youtube.com/watch?v=EsqwERaSTMI',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes, MuscleGroup.hamstrings],
    secondaryMuscles: [MuscleGroup.lowerBack, MuscleGroup.upperTraps, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.barbell,
    instructions:
        'Stand inside the trap bar with feet hip-width apart, gripping the handles at your sides. '
        'Brace your core and drive through the floor to stand up, keeping the bar close to your body. '
        'Lock out hips and knees at the top, then lower back down by hinging at the hips first. '
        'The neutral grip and centered load make this friendlier on the lower back than a straight-bar deadlift.',
  ),
  const Exercise(
    id: 'seated_calf_raise',
    name: 'Seated Calf Raise',
    videoUrl: 'https://www.youtube.com/watch?v=ORY-ke6vcgk',
    primaryMuscles: [MuscleGroup.calves],
    secondaryMuscles: [],
    equipment: Equipment.machine,
    instructions:
        'Sit with the balls of your feet on the platform and the pad resting across your lower thighs. '
        'Lower your heels as far as comfortable for a full stretch. '
        'Press through the balls of your feet to raise your heels as high as possible, squeezing at the top.',
  ),

  // ── Full Gym: Core ───────────────────────────────────────────────────────────
  const Exercise(
    id: 'crunch',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Crunch',
    videoUrl: 'https://www.youtube.com/watch?v=GWIEON0VSaY',
    primaryMuscles: [MuscleGroup.abs],
    secondaryMuscles: [MuscleGroup.obliques],
    equipment: Equipment.bodyweight,
    instructions:
        'Lie on your back with knees bent, feet flat on the floor. '
        'Place hands lightly behind your head — do not pull on your neck. '
        'Curl your upper back off the floor by contracting your abs. '
        'Pause at the top, then lower with control. Keep your lower back on the floor throughout.',
  ),
  const Exercise(
    id: 'hanging_leg_raise',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    name: 'Hanging Leg Raise',
    videoUrl: 'https://www.youtube.com/watch?v=Pr1ieGZ5atk',
    primaryMuscles: [MuscleGroup.abs, MuscleGroup.hipFlexors],
    secondaryMuscles: [MuscleGroup.obliques, MuscleGroup.forearms],
    equipment: Equipment.bodyweight,
    instructions:
        'Hang from a pull-up bar with arms extended. '
        'Keeping your legs straight, raise them until roughly parallel with the floor, driving with your abs, not momentum. '
        'Lower with control back to a full hang. Bend the knees for an easier regression.',
  ),
  const Exercise(
    id: 'hanging_knee_raise',
    name: 'Hanging Knee Raise',
    videoUrl: 'https://www.youtube.com/watch?v=Pr1ieGZ5atk',
    primaryMuscles: [MuscleGroup.abs, MuscleGroup.hipFlexors],
    secondaryMuscles: [MuscleGroup.obliques, MuscleGroup.forearms],
    equipment: Equipment.bodyweight,
    instructions:
        'Hang from a pull-up bar with arms extended. '
        'Curl your knees up toward your chest by contracting your abs, keeping the motion controlled. '
        'Lower back to a full hang without swinging. A good regression before hanging leg raises.',
  ),
  const Exercise(
    id: 'cable_crunch',
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    name: 'Cable Crunch',
    videoUrl: 'https://www.youtube.com/watch?v=aBd6T01PBqw',
    primaryMuscles: [MuscleGroup.abs],
    secondaryMuscles: [MuscleGroup.obliques],
    equipment: Equipment.cable,
    instructions:
        'Kneel below a high cable with a rope attachment, holding the ends by your head. '
        'Crunch down by rounding your spine and bringing your elbows toward your knees, driving with your abs. '
        'Return with control to the start. Keep your hips mostly still — the movement comes from your spine.',
  ),
  const Exercise(
    id: 'side_plank',
    name: 'Side Plank',
    videoUrl: 'https://www.youtube.com/watch?v=0M-erHBl48U',
    primaryMuscles: [MuscleGroup.obliques],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.glutes, MuscleGroup.shoulders],
    equipment: Equipment.bodyweight,
    instructions:
        'Lie on your side, propped up on one forearm directly under your shoulder. '
        'Lift your hips until your body forms a straight line from head to feet. '
        'Hold the position, keeping your core braced. Switch sides after the set.',
  ),
  const Exercise(
    id: 'ab_wheel_rollout',
    goals: [FitnessGoal.generalFitness, FitnessGoal.strength],
    name: 'Ab Wheel Rollout',
    videoUrl: 'https://www.youtube.com/watch?v=5I3LgiumTJM',
    primaryMuscles: [MuscleGroup.abs],
    secondaryMuscles: [MuscleGroup.lats, MuscleGroup.shoulders, MuscleGroup.triceps],
    equipment: Equipment.bodyweight,
    instructions:
        'Kneel on the floor holding the ab wheel with both hands, wheel on the ground in front of you. '
        'Slowly roll forward, extending your body as far as you can without your hips sagging. '
        'Brace your core and pull back to the start. Reduce the range of motion if needed to keep your back flat.',
  ),

  // ── Full Gym: Athletic & Conditioning ─────────────────────────────────────────
  const Exercise(
    id: 'sled_push',
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss],
    name: 'Sled Push',
    videoUrl: 'https://www.youtube.com/watch?v=YJbKlXj4WhI',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves, MuscleGroup.core, MuscleGroup.shoulders],
    stabilizerMuscles: [MuscleGroup.forearms],
    equipment: Equipment.machine,
    instructions:
        'Load the sled and grip the high or low handles, arms extended. '
        'Drive through the balls of your feet in short, powerful steps to push the sled forward. '
        'Keep your chest up and core braced. Push for the prescribed distance or time.',
  ),
  const Exercise(
    id: 'sled_pull',
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss],
    name: 'Sled Pull',
    videoUrl: 'https://www.youtube.com/watch?v=f6Fy-oOTFs0',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.back, MuscleGroup.biceps, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.machine,
    instructions:
        'Attach a rope or straps to the sled and face it, gripping the attachment at your sides. '
        'Walk backward, pulling the sled toward you hand-over-hand or by walking, keeping tension throughout. '
        'Keep your core braced and back flat. Pull for the prescribed distance or time.',
  ),
  const Exercise(
    id: 'farmers_carry',
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.strength],
    name: "Farmer's Carry",
    videoUrl: 'https://www.youtube.com/watch?v=u6PNjgn1ocM',
    primaryMuscles: [MuscleGroup.forearms, MuscleGroup.upperTraps],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.shoulders, MuscleGroup.glutes, MuscleGroup.calves],
    equipment: Equipment.dumbbell,
    instructions:
        'Pick up a heavy dumbbell in each hand, standing tall with shoulders back. '
        'Walk forward for the prescribed distance or time, keeping your core braced and grip tight. '
        'Avoid leaning to either side. Set the weights down with control.',
  ),
  const Exercise(
    id: 'battle_ropes',
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss],
    name: 'Battle Ropes',
    videoUrl: 'https://www.youtube.com/watch?v=FInbOExDeU0',
    primaryMuscles: [MuscleGroup.shoulders, MuscleGroup.arms],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.upperBack],
    stabilizerMuscles: [MuscleGroup.ankles],
    equipment: Equipment.machine,
    instructions:
        'Anchor the ropes and hold one end in each hand, standing with a slight knee bend. '
        'Alternate whipping each arm up and down as hard as possible, keeping the waves consistent. '
        'Keep your core braced throughout. Work for the prescribed time.',
  ),
  const Exercise(
    id: 'box_jumps',
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss],
    name: 'Box Jumps',
    videoUrl: 'https://www.youtube.com/watch?v=IgB8NkJ5Xpc',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves, MuscleGroup.core],
    stabilizerMuscles: [MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    instructions:
        'Stand facing the box with feet shoulder-width apart. '
        'Swing your arms and jump explosively onto the box, landing softly with knees bent. '
        'Stand fully upright on top, then step back down — do not jump down. Reset before each rep.',
  ),
  const Exercise(
    id: 'broad_jumps',
    name: 'Broad Jumps',
    videoUrl: 'https://www.youtube.com/watch?v=CpmTk9kmdm8',
    primaryMuscles: [MuscleGroup.glutes, MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves, MuscleGroup.core],
    stabilizerMuscles: [MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.endurance],
    instructions:
        'Stand with feet shoulder-width apart, arms back to load the jump. '
        'Swing your arms forward and jump as far horizontally as possible, landing softly with knees bent. '
        'Stick the landing before resetting for the next rep.',
  ),
  const Exercise(
    id: 'agility_ladder',
    name: 'Agility Ladder',
    videoUrl: 'https://www.youtube.com/watch?v=z1OhMhCZa8I',
    primaryMuscles: [MuscleGroup.calves, MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings, MuscleGroup.core],
    stabilizerMuscles: [MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.endurance],
    instructions:
        'Lay the ladder flat on the ground. Run through it using quick, light footwork patterns '
        '(e.g. two-feet-in-each-box, lateral shuffles, in-and-outs). '
        'Stay on the balls of your feet and keep your steps quick and precise rather than fast and sloppy.',
  ),
  const Exercise(
    id: 'med_ball_slams',
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss],
    name: 'Medicine Ball Slams',
    videoUrl: 'https://www.youtube.com/watch?v=lsMGmkvzFsE',
    primaryMuscles: [MuscleGroup.core, MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.triceps, MuscleGroup.glutes],
    stabilizerMuscles: [MuscleGroup.ankles],
    equipment: Equipment.dumbbell,
    instructions:
        'Stand with feet shoulder-width apart, holding the medicine ball overhead. '
        'Slam the ball down into the floor as hard as possible by driving through your core. '
        'Catch the bounce (or pick it back up) and reset for the next rep.',
  ),
  const Exercise(
    id: 'med_ball_throws',
    name: 'Medicine Ball Throws',
    videoUrl: 'https://www.youtube.com/watch?v=c7fB-K8Ih54',
    primaryMuscles: [MuscleGroup.chest, MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.core, MuscleGroup.glutes],
    stabilizerMuscles: [MuscleGroup.ankles],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.endurance],
    instructions:
        'Stand facing a solid wall, holding the medicine ball at chest height. '
        'Explosively throw the ball into the wall by extending through your chest and arms, then catch the rebound. '
        'Reset your stance between reps and keep the throws powerful and controlled.',
  ),

  // ─── Mobility & Movement Prep ─────────────────────────────────────────────
  const Exercise(
    id: 'ankle_rocks',
    name: 'Ankle Rocks (Knee Over Toe)',
    videoUrl: 'https://www.youtube.com/watch?v=CU20QgyjHUs',
    primaryMuscles: [MuscleGroup.ankles],
    secondaryMuscles: [MuscleGroup.calves],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Kneel with one foot planted flat in front of you. Rock your knee forward over your toes, '
        'keeping your heel glued to the floor. Move through as much range as you can without the heel lifting.',
  ),
  const Exercise(
    id: 'banded_ankle_distraction',
    name: 'Banded Ankle Distraction',
    videoUrl: 'https://www.youtube.com/watch?v=iQqwpln_aEo',
    primaryMuscles: [MuscleGroup.ankles],
    secondaryMuscles: [MuscleGroup.calves],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Loop a band around a low anchor and your ankle so it pulls the joint backward. '
        'Rock your knee forward over your toes for reps, letting the band open up the front of the ankle.',
  ),
  const Exercise(
    id: 'tibialis_raise',
    name: 'Tibialis Raise',
    videoUrl: 'https://www.youtube.com/watch?v=jJoeXumQUNU',
    primaryMuscles: [MuscleGroup.tibialis],
    secondaryMuscles: [MuscleGroup.calves],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lean your back against a wall with heels a foot or two out in front of you. '
        'Lift your toes and forefoot toward your shins as high as possible, then lower with control.',
  ),
  const Exercise(
    id: 'single_leg_calf_raise',
    name: 'Single Leg Calf Raise',
    videoUrl: 'https://www.youtube.com/watch?v=ElcvJ0kjt6c',
    primaryMuscles: [MuscleGroup.calves],
    secondaryMuscles: [MuscleGroup.ankles, MuscleGroup.feet],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Balance on one foot, ideally with your heel hanging off a step for full range. '
        'Rise onto your toes, pause at the top, then lower under control until you feel a stretch in the calf.',
  ),
  const Exercise(
    id: 'toe_yoga',
    name: 'Toe Yoga',
    videoUrl: 'https://www.youtube.com/watch?v=QkrwfbtUzyU',
    primaryMuscles: [MuscleGroup.feet],
    secondaryMuscles: [MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Sitting or standing barefoot, practice lifting just your big toe while the other four stay down, '
        'then reverse it. Work on spreading your toes apart and controlling each one independently.',
  ),
  const Exercise(
    id: 'short_foot_exercise',
    name: 'Short Foot Exercise',
    videoUrl: 'https://www.youtube.com/watch?v=mRC_3U2XBP0',
    primaryMuscles: [MuscleGroup.feet],
    secondaryMuscles: [MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Standing barefoot, without curling your toes, draw the ball of your foot toward your heel to '
        'create a short dome under your arch. Hold for a few seconds, release, and repeat.',
  ),
  const Exercise(
    id: 'single_leg_balance',
    name: 'Single Leg Balance',
    videoUrl: 'https://www.youtube.com/watch?v=IF1PymZNN0k',
    primaryMuscles: [MuscleGroup.ankles, MuscleGroup.feet],
    secondaryMuscles: [MuscleGroup.calves, MuscleGroup.glutes, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Stand on one foot with a soft bend in the knee, arms relaxed at your sides. '
        'Hold as long as you can with good posture; progress by closing your eyes once it gets easy.',
  ),
  const Exercise(
    id: 'atg_split_squat',
    name: 'ATG Split Squat',
    videoUrl: 'https://www.youtube.com/watch?v=bHoCPnoHVLk',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hipFlexors, MuscleGroup.calves, MuscleGroup.ankles],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.core, MuscleGroup.obliques],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'From a rear-foot-elevated split stance, sink straight down letting your front knee travel well past your toes. '
        'Keep your heel down and torso tall, going as deep as your ankle and knee comfortably allow.',
  ),
  const Exercise(
    id: 'spanish_squat',
    name: 'Spanish Squat',
    videoUrl: 'https://www.youtube.com/watch?v=hgFxm5KIF7M',
    primaryMuscles: [MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.core],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Loop a band around a low anchor and behind both knees, standing tall so the band pulls you back. '
        'Sit down and back against the band tension with shins staying near vertical, then rise back up.',
  ),
  const Exercise(
    id: 'reverse_nordic_curl',
    name: 'Reverse Nordic Curl',
    videoUrl: 'https://www.youtube.com/watch?v=PvJDjcfZe1c',
    primaryMuscles: [MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.hipFlexors, MuscleGroup.core],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Kneel with hips locked long and a partner or anchor pinning your feet down. '
        'Lean straight back from the knees as far as you can control, then pull yourself back up.',
  ),
  const Exercise(
    id: 'terminal_knee_extension',
    name: 'Terminal Knee Extension',
    videoUrl: 'https://www.youtube.com/watch?v=n2l7LAgz7-E',
    primaryMuscles: [MuscleGroup.quads],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Anchor a band at knee height behind you and loop it around the back of your knee, standing with a slight bend. '
        'Straighten the knee fully against the band resistance, squeezing the quad at lockout, then return.',
  ),
  const Exercise(
    id: 'peterson_step_up',
    name: 'Peterson Step Up',
    videoUrl: 'https://www.youtube.com/watch?v=jigz-YF1dzU',
    primaryMuscles: [MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.calves],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Stand facing a step with one foot planted on it. Drive through the elevated heel to lift up, '
        'leading with the knee traveling forward, then lower back down slowly and under control.',
  ),
  const Exercise(
    id: 'hip_cars',
    name: 'Hip CARs (Controlled Articular Rotations)',
    videoUrl: 'https://www.youtube.com/watch?v=zbH4XmSREoc',
    primaryMuscles: [MuscleGroup.hips],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.hipFlexors, MuscleGroup.adductors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Standing tall holding something for balance, brace your core and slowly circle one knee through '
        'the largest pain-free range you can — out, up, back, and around. Move as slowly as possible.',
  ),
  const Exercise(
    id: 'hip_90_90_switch',
    name: '90/90 Hip Switches',
    videoUrl: 'https://www.youtube.com/watch?v=HUZimFZJZWU',
    primaryMuscles: [MuscleGroup.hips],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.adductors, MuscleGroup.hipFlexors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Sit with both knees bent at 90 degrees, one in front and one out to the side. '
        'Lift both knees and rotate to switch which leg is in front, staying tall through the torso.',
  ),
  const Exercise(
    id: 'worlds_greatest_stretch',
    name: "World's Greatest Stretch",
    videoUrl: 'https://www.youtube.com/watch?v=-CiWQ2IvY34',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'From a deep lunge, plant both hands inside your front foot. Rotate your torso and reach the same-side arm '
        'up toward the ceiling, then return the hand down and straighten the front leg for a hamstring stretch.',
  ),
  const Exercise(
    id: 'couch_stretch',
    name: 'Couch Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=vvujcKWSpDM',
    primaryMuscles: [MuscleGroup.hipFlexors],
    secondaryMuscles: [MuscleGroup.quads],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Kneel with your back foot up against a wall or couch, shin vertical, front foot planted ahead of you. '
        'Squeeze the glute on the back leg and drive your hips forward until you feel a stretch through the quad and hip flexor.',
  ),
  const Exercise(
    id: 'deep_squat_hold',
    name: 'Deep Squat Hold',
    videoUrl: 'https://www.youtube.com/watch?v=jh48DEB6XI0',
    primaryMuscles: [MuscleGroup.hips, MuscleGroup.ankles],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes, MuscleGroup.adductors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Sink into the bottom of a bodyweight squat with feet flat and chest tall, using your elbows to gently '
        'press your knees outward. Hold and breathe, working to relax deeper into the position over time.',
  ),
  const Exercise(
    id: 'pigeon_stretch',
    name: 'Pigeon Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=op-eDU9eNqM',
    primaryMuscles: [MuscleGroup.glutes, MuscleGroup.hips],
    secondaryMuscles: [MuscleGroup.hipFlexors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'From all fours, bring one knee forward behind your wrist with the shin angled across your body, '
        'and extend the back leg straight behind you. Fold forward over the front leg to deepen the glute stretch.',
  ),
  const Exercise(
    id: 'hip_airplane',
    name: 'Hip Airplane',
    videoUrl: 'https://www.youtube.com/watch?v=RQyUBAr0LzI',
    primaryMuscles: [MuscleGroup.gluteMedius, MuscleGroup.hips],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Balance on one leg with a slight hinge at the hip, arms out for balance. '
        'Rotate your torso and free hip open and closed over the standing leg, keeping the standing knee stable.',
  ),
  const Exercise(
    id: 'cossack_squat',
    name: 'Cossack Squat',
    videoUrl: 'https://www.youtube.com/watch?v=shYSWbqBJPM',
    primaryMuscles: [MuscleGroup.adductors, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.hamstrings, MuscleGroup.ankles],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.core, MuscleGroup.obliques],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Take a wide stance and shift your weight into one bent leg, sinking your hips down and back '
        'while the other leg stays straight with the heel down. Push back to center and repeat on the other side.',
  ),
  const Exercise(
    id: 'jefferson_curl',
    name: 'Jefferson Curl',
    videoUrl: 'https://www.youtube.com/watch?v=_C9CdHrXmww',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.lowerBack],
    secondaryMuscles: [MuscleGroup.calves, MuscleGroup.upperBack],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Standing on a raised platform holding a light weight, slowly round your spine forward one vertebra at a time, '
        'letting the weight pull you toward your toes. Reverse the curl to stand back up, rebuilding the spine from the bottom up.',
  ),
  const Exercise(
    id: 'single_leg_rdl_reach',
    name: 'Single Leg RDL Reach',
    videoUrl: 'https://www.youtube.com/watch?v=clrwEZ7HX28',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.calves],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Balance on one leg with a soft knee bend. Hinge at the hip, reaching your hands toward the floor '
        'as your back leg extends behind you in a straight line, then return to standing with control.',
  ),
  const Exercise(
    id: 'standing_hamstring_stretch',
    name: 'Standing Hamstring Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=B0jl9k3ImKU',
    primaryMuscles: [MuscleGroup.hamstrings],
    secondaryMuscles: [MuscleGroup.calves, MuscleGroup.lowerBack],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Prop one heel up on a low surface with the leg straight and toes pulled back. '
        'Hinge forward from the hips with a flat back until you feel a stretch through the back of the leg.',
  ),
  const Exercise(
    id: 'fire_hydrant',
    name: 'Fire Hydrant',
    videoUrl: 'https://www.youtube.com/watch?v=IRkRgk2Gc1E',
    primaryMuscles: [MuscleGroup.gluteMedius, MuscleGroup.hipAbductors],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'On all fours, keep your knee bent at 90 degrees and lift it out to the side to hip height, '
        'without rotating your torso. Lower with control and repeat for reps before switching sides.',
  ),
  const Exercise(
    id: 'frog_pump',
    name: 'Frog Pump',
    videoUrl: 'https://www.youtube.com/watch?v=x0cC09aPeq0',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.adductors, MuscleGroup.hamstrings],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lying on your back, bring the soles of your feet together with knees dropped open wide. '
        'Drive your hips up by squeezing your glutes, pause at the top, then lower with control.',
  ),
  const Exercise(
    id: 'single_leg_glute_bridge',
    name: 'Single Leg Glute Bridge',
    videoUrl: 'https://www.youtube.com/watch?v=p-XVfkvtUPY',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lying on your back with one foot planted and the other leg extended straight, drive through the planted heel '
        'to lift your hips until your body forms a straight line, then lower with control.',
  ),
  const Exercise(
    id: 'cat_cow',
    name: 'Cat Cow',
    videoUrl: 'https://www.youtube.com/watch?v=hPwscw6O6MA',
    primaryMuscles: [MuscleGroup.lowerBack],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.upperBack],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'On all fours, alternate between arching your back and dropping your belly toward the floor while lifting your gaze (cow), '
        'and rounding your spine toward the ceiling while tucking your chin (cat). Move slowly with your breath.',
  ),
  const Exercise(
    id: 'thread_the_needle',
    name: 'Thread The Needle',
    videoUrl: 'https://www.youtube.com/watch?v=SkQhKf74nZk',
    primaryMuscles: [MuscleGroup.upperBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.chest],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'From all fours, slide one arm underneath your body and rotate your chest down toward the floor. '
        'Feel the stretch through your upper back and shoulder, then rotate back and reach that arm toward the ceiling.',
  ),
  const Exercise(
    id: 'thoracic_rotation',
    name: 'Thoracic Rotation',
    videoUrl: 'https://www.youtube.com/watch?v=76TrGccD9r4',
    primaryMuscles: [MuscleGroup.upperBack],
    secondaryMuscles: [MuscleGroup.obliques],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'On all fours or side-lying with knees stacked, place one hand behind your head and rotate your elbow '
        'up toward the ceiling, following it with your eyes. Rotate only through your upper back, not your hips.',
  ),
  const Exercise(
    id: 'thoracic_extension_foam_roller',
    name: 'Thoracic Extension Over Foam Roller',
    videoUrl: 'https://www.youtube.com/watch?v=bFceickJ6xM',
    primaryMuscles: [MuscleGroup.upperBack],
    secondaryMuscles: [MuscleGroup.chest],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lie back over a foam roller placed horizontally under your upper back, feet flat and hands behind your head. '
        'Let your upper back extend gently over the roller, then curl back up. Keep your low back neutral throughout.',
  ),
  const Exercise(
    id: 'childs_pose',
    name: "Child's Pose",
    videoUrl: 'https://www.youtube.com/watch?v=6USdGiJ1BaA',
    primaryMuscles: [MuscleGroup.back],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Kneel and sit your hips back toward your heels, folding your torso forward and reaching your arms out in front. '
        'Relax into the stretch through your low back, lats, and shoulders, breathing deeply.',
  ),
  const Exercise(
    id: 'shoulder_cars',
    name: 'Shoulder CARs (Controlled Articular Rotations)',
    videoUrl: 'https://www.youtube.com/watch?v=2hyNG1U5wYs',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.upperBack, MuscleGroup.chest],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Standing tall with your core braced, slowly circle one arm through the largest pain-free range possible — '
        'keeping the rest of your body still so all the motion comes from the shoulder joint itself.',
  ),
  const Exercise(
    id: 'shoulder_dislocates',
    name: 'Shoulder Dislocates',
    videoUrl: 'https://www.youtube.com/watch?v=WXP05GGFkrU',
    primaryMuscles: [MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.chest, MuscleGroup.upperBack],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Hold a band or PVC pipe with a wide overhand grip in front of your thighs. '
        'Keeping your arms straight, raise it overhead and continue the arc down behind your body, then reverse back to the front.',
  ),
  const Exercise(
    id: 'wall_slide',
    name: 'Wall Slide',
    videoUrl: 'https://www.youtube.com/watch?v=eI7IHxvhA3k',
    primaryMuscles: [MuscleGroup.shoulders, MuscleGroup.upperBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.upperTraps],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Stand with your back, head, forearms, and hands against a wall in a goalpost position. '
        'Slide your arms up overhead while keeping contact with the wall, then slide back down with control.',
  ),
  const Exercise(
    id: 'dead_hang',
    name: 'Dead Hang',
    videoUrl: 'https://www.youtube.com/watch?v=g0I7Jv3oqKw',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.forearms],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.upperBack],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Hang from a pull-up bar with a relaxed grip, letting your shoulders and spine fully decompress. '
        'Keep breathing steadily and hold for time, building up duration as your grip and shoulders adapt.',
  ),
  const Exercise(
    id: 'scapular_pull_up',
    name: 'Scapular Pull Up',
    videoUrl: 'https://www.youtube.com/watch?v=-ZIpSoTRsuE',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.upperTraps, MuscleGroup.rearDelts],
    stabilizerMuscles: [MuscleGroup.forearms, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Hang from a pull-up bar with straight arms. Without bending your elbows, pull your shoulder blades '
        'down and together to lift your body slightly, then relax back to a full hang.',
  ),
  const Exercise(
    id: 'doorway_stretch',
    name: 'Doorway Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=h4M4XmCBFd8',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.biceps],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Place your forearm on a doorframe with your elbow bent to 90 degrees. '
        'Step through the doorway until you feel a stretch across your chest and front shoulder, then switch sides.',
  ),
  const Exercise(
    id: 'pec_minor_stretch',
    name: 'Foam Roller Pec Opener',
    videoUrl: 'https://www.youtube.com/watch?v=18PAHiETs50',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lie lengthwise along a foam roller with your head and hips supported, feet flat on the floor. '
        'Let your arms fall open out to the sides, allowing gravity to open up your chest and front shoulders.',
  ),
  const Exercise(
    id: 'wrist_cars',
    name: 'Wrist CARs (Controlled Articular Rotations)',
    videoUrl: 'https://www.youtube.com/watch?v=KdM1KlmVgek',
    primaryMuscles: [MuscleGroup.wrists],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Extend one arm out and slowly circle your wrist through its full range — flexion, deviation, extension, '
        'and back — moving as slowly as possible through any tight or restricted spots.',
  ),
  const Exercise(
    id: 'wrist_flexor_stretch',
    name: 'Wrist Flexor Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=NR2ZjOqiHz8',
    primaryMuscles: [MuscleGroup.forearms],
    secondaryMuscles: [MuscleGroup.wrists],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Extend one arm in front of you, palm up, fingers pointing down. '
        'Use your other hand to gently pull your fingers back toward your body until you feel a stretch along the inside of your forearm.',
  ),
  const Exercise(
    id: 'wrist_extensor_stretch',
    name: 'Wrist Extensor Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=_uINTR_7X-g',
    primaryMuscles: [MuscleGroup.forearms],
    secondaryMuscles: [MuscleGroup.wrists],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Extend one arm in front of you, palm down, fingers pointing down. '
        'Use your other hand to gently press the back of your hand toward you until you feel a stretch along the top of your forearm.',
  ),
  const Exercise(
    id: 'neck_cars',
    name: 'Neck CARs (Controlled Articular Rotations)',
    videoUrl: 'https://www.youtube.com/watch?v=tMOv18DZt9k',
    primaryMuscles: [MuscleGroup.neck],
    secondaryMuscles: [MuscleGroup.upperTraps],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Sitting tall, slowly circle your head through its full pain-free range — chin to chest, ear to shoulder, '
        'looking up, ear to other shoulder — moving deliberately and stopping short of any sharp discomfort.',
  ),
  const Exercise(
    id: 'chin_tuck',
    name: 'Chin Tuck',
    videoUrl: 'https://www.youtube.com/watch?v=gIBoxQ6AlS0',
    primaryMuscles: [MuscleGroup.neck],
    secondaryMuscles: [MuscleGroup.upperBack],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Sitting or standing tall, glide your chin straight back to create a "double chin" without tilting your head down. '
        'Hold briefly, then release. This trains the deep neck flexors that support good posture.',
  ),
  const Exercise(
    id: 'upper_trap_stretch',
    name: 'Upper Trap Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=-r0eoFS7_5Q',
    primaryMuscles: [MuscleGroup.upperTraps],
    secondaryMuscles: [MuscleGroup.neck],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Sitting tall, gently tilt your ear toward your shoulder while your opposite hand reaches down toward the floor. '
        'Hold the stretch along the side of your neck, then switch sides.',
  ),
  const Exercise(
    id: 'bear_crawl',
    name: 'Bear Crawl',
    videoUrl: 'https://www.youtube.com/watch?v=lRolga8vTyc',
    primaryMuscles: [MuscleGroup.core, MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes, MuscleGroup.triceps],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Start on hands and feet with knees hovering just off the ground. Crawl forward by moving opposite hand and foot '
        'together, keeping your hips low and back flat. Reverse the pattern to crawl backward.',
  ),
  const Exercise(
    id: 'crab_reach',
    name: 'Crab Reach',
    videoUrl: 'https://www.youtube.com/watch?v=GzeyBUJdWw0',
    primaryMuscles: [MuscleGroup.shoulders, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.triceps, MuscleGroup.upperBack],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'From a crab position (hands and feet on the floor, chest facing up), lift your hips and reach one arm '
        'up and back overhead, rotating your chest toward the ceiling. Return and repeat on the other side.',
  ),
  const Exercise(
    id: 'inchworm',
    name: 'Inchworm',
    videoUrl: 'https://www.youtube.com/watch?v=aFkv2m9FTGs',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.chest, MuscleGroup.calves],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Standing tall, hinge forward and walk your hands out to a plank position. Walk your feet up to meet your hands, '
        'keeping your legs as straight as comfortable, then stand back up and repeat.',
  ),
  const Exercise(
    id: 'spiderman_stretch',
    name: 'Spiderman Stretch',
    videoUrl: 'https://www.youtube.com/watch?v=Uhfw9mepp9M',
    primaryMuscles: [MuscleGroup.hips, MuscleGroup.hipFlexors],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes, MuscleGroup.upperBack],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'From a plank position, step one foot outside the same-side hand, sinking your hips low. '
        'Hold to feel the stretch through the hip, then step back to plank and switch sides.',
  ),
  const Exercise(
    id: 'scorpion_reach',
    name: 'Scorpion Reach',
    videoUrl: 'https://www.youtube.com/watch?v=LDBfgQlw0CE',
    primaryMuscles: [MuscleGroup.hips, MuscleGroup.lowerBack],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.chest, MuscleGroup.obliques],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lie face down with arms out to the sides. Lift one leg and rotate it across your body toward the opposite hand, '
        'keeping both shoulders on the floor, then return and repeat on the other side.',
  ),
  const Exercise(
    id: 'dead_bug',
    name: 'Dead Bug',
    videoUrl: 'https://www.youtube.com/watch?v=bxn9FBrt4-A',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [MuscleGroup.hipFlexors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lie on your back with arms reaching toward the ceiling and knees bent at 90 degrees. '
        'Slowly lower one arm and the opposite leg toward the floor while keeping your low back pressed down, then return and switch.',
  ),
  const Exercise(
    id: 'bird_dog',
    name: 'Bird Dog',
    videoUrl: 'https://www.youtube.com/watch?v=ZdAHe9_HeEw',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.lowerBack, MuscleGroup.shoulders],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'On all fours, extend one arm forward and the opposite leg back until both are in line with your torso. '
        'Hold briefly without letting your hips rotate, then return and switch sides.',
  ),
  const Exercise(
    id: 'hollow_hold',
    name: 'Hollow Hold',
    videoUrl: 'https://www.youtube.com/watch?v=ytenqCqCIyU',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [MuscleGroup.hipFlexors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Lie on your back, press your low back into the floor, and lift your shoulders and legs slightly off the ground '
        'into a shallow "banana" shape. Hold, keeping your low back pinned down the entire time.',
  ),
  const Exercise(
    id: 'copenhagen_plank',
    name: 'Copenhagen Plank',
    videoUrl: 'https://www.youtube.com/watch?v=o053rmFZZ-I',
    primaryMuscles: [MuscleGroup.adductors, MuscleGroup.obliques],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.glutes],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness],
    instructions:
        'Prop your top foot on a bench with your body sideways, supporting yourself on your forearm. '
        'Lift your hips so your body forms a straight line, using your inner-thigh and core to hold the position.',
  ),
  const Exercise(
    id: 'suitcase_carry',
    name: 'Suitcase Carry',
    videoUrl: 'https://www.youtube.com/watch?v=1-mhFBfrbCw',
    primaryMuscles: [MuscleGroup.obliques, MuscleGroup.forearms],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.upperTraps, MuscleGroup.shoulders],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.strength],
    instructions:
        'Hold a single heavy dumbbell in one hand at your side, standing tall. '
        'Walk forward for the prescribed distance without letting your torso lean toward the loaded side.',
  ),

  // ── Cardio Equipment ────────────────────────────────────────────────────────
  const Exercise(
    id: 'assault_bike',
    name: 'Assault Bike',
    videoUrl: 'https://www.youtube.com/watch?v=RPY7HTGfOiU',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves, MuscleGroup.triceps, MuscleGroup.shoulders],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.generalFitness],
    instructions:
        'Adjust the seat so your knee has a slight bend at the bottom of the pedal stroke. '
        'Grip the handles and push and pull with your arms while pedaling with your legs, driving the effort through your whole body. '
        'Keep your chest up and your breathing steady; the fan makes resistance rise the harder you go. '
        'Use short hard intervals or a steady pace depending on the session.',
  ),
  const Exercise(
    id: 'rowing_machine',
    name: 'Rowing Machine',
    videoUrl: 'https://www.youtube.com/watch?v=4zWu1yuJ0_g',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings, MuscleGroup.midBack, MuscleGroup.biceps, MuscleGroup.core],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.generalFitness],
    instructions:
        'Strap your feet in and grip the handle with your arms straight. '
        'Drive through your legs first, then lean back slightly and pull the handle to your lower ribs. '
        'Reverse the order to return: arms out, hinge forward, then bend the knees. '
        'Keep a flat back and a smooth, controlled rhythm.',
  ),
  const Exercise(
    id: 'stationary_cycling',
    name: 'Stationary Bike',
    videoUrl: 'https://www.youtube.com/watch?v=csNeUKYBW0E',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.generalFitness],
    instructions:
        'Set the seat to hip height so your knee is slightly bent at the bottom of the pedal stroke. '
        'Sit tall with a relaxed grip and pedal smoothly, pushing through the ball of the foot. '
        'Adjust resistance to hold the effort you want: easy for recovery, harder for intervals.',
  ),
  const Exercise(
    id: 'treadmill_running',
    name: 'Treadmill Running',
    videoUrl: 'https://www.youtube.com/watch?v=56hogeADi5U',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.calves],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings, MuscleGroup.hipFlexors, MuscleGroup.core],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.generalFitness],
    instructions:
        'Start with a few minutes of walking, then build to your running pace. '
        'Run tall with a slight forward lean from the ankles, eyes ahead and shoulders relaxed. '
        'Land with your foot under your body rather than reaching out, and keep your arms swinging at about 90 degrees without crossing your midline. '
        'Hold the rails only to start and stop.',
  ),
  const Exercise(
    id: 'treadmill_walking',
    name: 'Treadmill Walking',
    primaryMuscles: [MuscleGroup.calves, MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.generalFitness],
    instructions:
        'Stand tall with your shoulders back and walk with a natural stride at a pace where you could still hold a conversation. '
        'Let your arms swing and avoid gripping the rails. '
        'Look ahead, not down at your feet.',
  ),
  const Exercise(
    id: 'incline_treadmill_walking',
    name: 'Incline Treadmill Walking',
    videoUrl: 'https://www.youtube.com/watch?v=NAsObfFJXvE',
    primaryMuscles: [MuscleGroup.glutes, MuscleGroup.calves],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.hamstrings],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.generalFitness],
    instructions:
        'Set a steep incline (many people use 8 to 15 percent) and a pace of about 2.5 to 3.5 mph. '
        'Walk with an upright posture and let your arms swing; do not lean on or hold the handrails, which reduces the work your legs do. '
        'Build time gradually, and lower the incline if your form starts to break down.',
  ),
  const Exercise(
    id: 'stairmaster',
    name: 'StairMaster',
    videoUrl: 'https://www.youtube.com/watch?v=Ic5vhDNJM04',
    primaryMuscles: [MuscleGroup.glutes, MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.calves, MuscleGroup.hamstrings],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.endurance, FitnessGoal.fatLoss, FitnessGoal.generalFitness],
    instructions:
        'Stand tall and place your whole foot on each step, pressing through your heels. '
        'Keep your hips under you and your chest up; light fingertip contact with the rails is fine, but do not lean on them. '
        'Start at a moderate speed and build up so you can keep an even rhythm.',
  ),
  const Exercise(
    id: 'jump_rope',
    name: 'Jump Rope',
    videoUrl: 'https://www.youtube.com/watch?v=sItjsiyzTAM',
    primaryMuscles: [MuscleGroup.calves],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.forearms, MuscleGroup.shoulders],
    stabilizerMuscles: [MuscleGroup.ankles],
    equipment: Equipment.cardio,
    goals: [FitnessGoal.fatLoss, FitnessGoal.endurance, FitnessGoal.generalFitness],
    instructions:
        'Hold the handles at hip height with your elbows close to your sides. '
        'Turn the rope with your wrists, not your whole arms, and hop just high enough to clear it, landing softly on the balls of your feet. '
        'Keep your core tight and your gaze forward. '
        'Start with short sets and rest as needed.',
  ),
  // ── HIIT & Kettlebell ───────────────────────────────────────────────────────
  const Exercise(
    id: 'kettlebell_swing',
    name: 'Kettlebell Swing',
    videoUrl: 'https://www.youtube.com/watch?v=nKUwxf49a_8',
    primaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings],
    secondaryMuscles: [MuscleGroup.lowerBack, MuscleGroup.core, MuscleGroup.shoulders, MuscleGroup.forearms],
    equipment: Equipment.kettlebell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.strength, FitnessGoal.fatLoss],
    instructions:
        'Stand with your feet slightly wider than shoulder width and the kettlebell a foot in front of you. '
        'Hinge at the hips, grip the handle, and hike the bell back between your legs. '
        'Snap your hips forward powerfully to swing the bell to chest height with your arms relaxed. '
        'Let it fall back and hinge again, keeping your back flat. '
        'The power comes from the hips, not the arms.',
  ),
  const Exercise(
    id: 'goblet_squat',
    name: 'Goblet Squat',
    videoUrl: 'https://www.youtube.com/watch?v=6mf0oa2GGUc',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.core, MuscleGroup.hamstrings, MuscleGroup.adductors],
    equipment: Equipment.kettlebell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    instructions:
        'Hold a kettlebell or dumbbell close to your chest with both hands and your elbows pointing down. '
        'Stand with your feet slightly wider than shoulder width and toes turned out a little. '
        'Sit down between your hips, keeping your chest tall, until your thighs are at least parallel, then drive through your whole foot to stand.',
  ),
  const Exercise(
    id: 'burpee',
    name: 'Burpee',
    videoUrl: 'https://www.youtube.com/watch?v=fZx6nxKMq4E',
    primaryMuscles: [MuscleGroup.chest, MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.triceps, MuscleGroup.core, MuscleGroup.glutes],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.fatLoss, FitnessGoal.endurance, FitnessGoal.generalFitness],
    instructions:
        'Stand tall, then squat down and place your hands on the floor. '
        'Jump or step your feet back into a high plank and lower your chest to the floor. '
        'Press back up, jump your feet in under your hips, and explode into a jump with your arms overhead. '
        'Land softly and move straight into the next rep.',
  ),
  const Exercise(
    id: 'jumping_jack',
    name: 'Jumping Jacks',
    videoUrl: 'https://www.youtube.com/watch?v=nGaXj3kkmrU',
    primaryMuscles: [MuscleGroup.calves, MuscleGroup.shoulders],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes, MuscleGroup.hipAbductors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.fatLoss, FitnessGoal.endurance, FitnessGoal.generalFitness],
    instructions:
        'Start standing with your feet together and your arms at your sides. '
        'Jump your feet out wide while raising your arms overhead, then jump back to the start. '
        'Land softly on the balls of your feet and keep a steady rhythm.',
  ),
  const Exercise(
    id: 'high_knees',
    name: 'High Knees',
    videoUrl: 'https://www.youtube.com/watch?v=hfzdvWC_ZTw',
    primaryMuscles: [MuscleGroup.hipFlexors, MuscleGroup.quads],
    secondaryMuscles: [MuscleGroup.calves, MuscleGroup.core, MuscleGroup.glutes],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.fatLoss, FitnessGoal.endurance, FitnessGoal.generalFitness],
    instructions:
        'Run in place, driving each knee up to hip height. '
        'Stay tall, pump your arms, and land on the balls of your feet. '
        'Move quickly but keep your core braced and your posture upright.',
  ),
  const Exercise(
    id: 'jump_squat',
    name: 'Jump Squat',
    videoUrl: 'https://www.youtube.com/watch?v=8Sl9h44XNJA',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.calves, MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.fatLoss, FitnessGoal.endurance, FitnessGoal.generalFitness],
    instructions:
        'Stand with your feet shoulder-width apart and lower into a squat with your chest up. '
        'Explode upward, jumping as high as you can and swinging your arms for momentum. '
        'Land softly with bent knees and go straight into the next squat. '
        'Keep your knees tracking over your toes.',
  ),
  const Exercise(
    id: 'dumbbell_thruster',
    name: 'Dumbbell Thruster',
    videoUrl: 'https://www.youtube.com/watch?v=1KYPZ-Jzo3w',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.frontDelts],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.triceps, MuscleGroup.core, MuscleGroup.hamstrings],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.strength, FitnessGoal.fatLoss],
    instructions:
        'Hold a dumbbell in each hand at shoulder height. '
        'Squat down with your chest up, then drive up powerfully and use that momentum to press the dumbbells overhead in one fluid motion. '
        'Lower them back to your shoulders as you descend into the next squat.',
  ),
  const Exercise(
    id: 'dumbbell_snatch',
    name: 'Dumbbell Snatch',
    videoUrl: 'https://www.youtube.com/watch?v=IH1Ms50x9Bg',
    primaryMuscles: [MuscleGroup.glutes, MuscleGroup.hamstrings, MuscleGroup.frontDelts],
    secondaryMuscles: [MuscleGroup.upperTraps, MuscleGroup.quads, MuscleGroup.core, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.obliques],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.strength, FitnessGoal.fatLoss],
    instructions:
        'Stand over a dumbbell on the floor with your feet shoulder-width apart. '
        'Hinge down and grip it with one hand, then drive up through your hips and pull the dumbbell straight up close to your body. '
        'Punch your hand under the weight and finish with it locked out overhead. '
        'Lower it under control to the floor and switch sides.',
  ),
  const Exercise(
    id: 'mountain_climber',
    name: 'Mountain Climbers',
    videoUrl: 'https://www.youtube.com/watch?v=gW-q50V6Z_0',
    primaryMuscles: [MuscleGroup.core, MuscleGroup.hipFlexors],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.quads, MuscleGroup.chest],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.fatLoss, FitnessGoal.endurance, FitnessGoal.generalFitness],
    instructions:
        'Start in a high plank with your hands under your shoulders and your body in a straight line. '
        'Drive one knee toward your chest, then quickly switch legs in a running motion. '
        'Keep your hips low and your core tight, and do not let your hips bounce up.',
  ),
  // ── Core Sliders ────────────────────────────────────────────────────────────
  const Exercise(
    id: 'slider_hamstring_curl',
    name: 'Slider Hamstring Curl',
    videoUrl: 'https://www.youtube.com/watch?v=HAQpsaX3s2o',
    primaryMuscles: [MuscleGroup.hamstrings],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.core, MuscleGroup.calves],
    equipment: Equipment.sliders,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Lie on your back with your heels on sliders and your knees bent, then lift your hips into a bridge. '
        'Slide your heels away until your legs are nearly straight, keeping your hips high. '
        'Pull your heels back in by bending your knees, then repeat without letting your hips drop.',
  ),
  const Exercise(
    id: 'slider_mountain_climber',
    name: 'Slider Mountain Climber',
    videoUrl: 'https://www.youtube.com/watch?v=Ck_hRt6HMC8',
    primaryMuscles: [MuscleGroup.core, MuscleGroup.hipFlexors],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.quads, MuscleGroup.chest],
    equipment: Equipment.sliders,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Place your toes on sliders in a high plank. '
        'Slide one knee in toward your chest and back out, then alternate legs in a smooth rhythm. '
        'Keep your hips level and your core braced throughout.',
  ),
  const Exercise(
    id: 'slider_pike',
    name: 'Slider Pike',
    videoUrl: 'https://www.youtube.com/watch?v=uu4F8OYSUlo',
    primaryMuscles: [MuscleGroup.abs, MuscleGroup.core],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.hipFlexors],
    equipment: Equipment.sliders,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Start in a high plank with your toes on sliders. '
        'Keeping your legs straight, slide your feet toward your hands while raising your hips into an inverted V. '
        'Slowly slide back to plank, keeping your core tight so your back does not sag.',
  ),
  const Exercise(
    id: 'slider_plank_knee_tuck',
    name: 'Slider Plank Knee Tuck',
    videoUrl: 'https://www.youtube.com/watch?v=5KyTzm6VM_I',
    primaryMuscles: [MuscleGroup.abs, MuscleGroup.core],
    secondaryMuscles: [MuscleGroup.hipFlexors, MuscleGroup.shoulders],
    equipment: Equipment.sliders,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Hold a high plank with your toes on sliders. '
        'Bend your knees and slide both feet toward your chest, then slide them back out to plank. '
        'Keep your hips low and move with control.',
  ),
  const Exercise(
    id: 'slider_reverse_lunge',
    name: 'Slider Reverse Lunge',
    videoUrl: 'https://www.youtube.com/watch?v=FFnWjKP7bMI',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core, MuscleGroup.adductors],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.sliders,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Stand with one foot on a slider. '
        'Slide that leg straight back as you bend your front knee into a lunge, lowering your back knee toward the floor. '
        'Push through your front heel to pull the slider back in and stand. '
        'Complete all reps on one side, then switch.',
  ),
  // ── Abs & Core Additions ────────────────────────────────────────────────────
  const Exercise(
    id: 'bicycle_crunch',
    name: 'Bicycle Crunch',
    videoUrl: 'https://www.youtube.com/watch?v=VaL7XWK3MVE',
    primaryMuscles: [MuscleGroup.abs, MuscleGroup.obliques],
    secondaryMuscles: [MuscleGroup.hipFlexors],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Lie on your back with your hands lightly behind your head and your legs raised. '
        'Bring one elbow toward the opposite knee as you extend the other leg, then switch sides in a pedaling motion. '
        'Rotate through your torso rather than pulling on your neck.',
  ),
  const Exercise(
    id: 'reverse_crunch',
    name: 'Reverse Crunch',
    videoUrl: 'https://www.youtube.com/watch?v=nYcE7-Dhpzk',
    primaryMuscles: [MuscleGroup.abs],
    secondaryMuscles: [MuscleGroup.hipFlexors, MuscleGroup.obliques],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Lie on your back with your knees bent and raised over your hips. '
        'Use your lower abs to curl your hips off the floor, bringing your knees toward your chest. '
        'Lower back down slowly without swinging.',
  ),
  const Exercise(
    id: 'flutter_kicks',
    name: 'Flutter Kicks',
    videoUrl: 'https://www.youtube.com/watch?v=6D23AyECRGQ',
    primaryMuscles: [MuscleGroup.abs, MuscleGroup.hipFlexors],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.obliques],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Lie on your back with your legs straight and your lower back pressed into the floor. '
        'Lift your feet a few inches off the ground and alternate small up-and-down kicks. '
        'Keep your core tight so your lower back does not arch.',
  ),
  const Exercise(
    id: 'russian_twist',
    name: 'Russian Twist',
    videoUrl: 'https://www.youtube.com/watch?v=n_PfIjuIXNY',
    primaryMuscles: [MuscleGroup.obliques, MuscleGroup.abs],
    secondaryMuscles: [MuscleGroup.hipFlexors, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Sit with your knees bent and lean back until you feel your abs engage, keeping your back straight. '
        'Clasp your hands in front of you and rotate your torso to one side, then the other. '
        'Lift your feet for more challenge and move with control.',
  ),
  const Exercise(
    id: 'cable_woodchop',
    name: 'Cable Woodchop',
    videoUrl: 'https://www.youtube.com/watch?v=PCQCwP1Xy0g',
    primaryMuscles: [MuscleGroup.obliques],
    secondaryMuscles: [MuscleGroup.abs, MuscleGroup.shoulders, MuscleGroup.core],
    equipment: Equipment.cable,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Set the cable high or low and stand side-on with your feet shoulder-width apart. '
        'Hold the handle with both hands and pull it diagonally across your body, rotating through your torso and pivoting your back foot. '
        'Keep your arms mostly straight and return slowly.',
  ),
  const Exercise(
    id: 'cable_pallof_press',
    name: 'Cable Pallof Press',
    videoUrl: 'https://www.youtube.com/watch?v=2sW5qodcOak',
    primaryMuscles: [MuscleGroup.core, MuscleGroup.obliques],
    secondaryMuscles: [MuscleGroup.shoulders, MuscleGroup.glutes],
    equipment: Equipment.cable,
    goals: [FitnessGoal.generalFitness, FitnessGoal.fatLoss],
    instructions:
        'Set a cable at chest height and stand side-on with the handle held at your chest. '
        'Press the handle straight out in front of you, resisting the pull to rotate. '
        'Hold for a moment, then bring it back to your chest. '
        'Keep your hips and shoulders square.',
  ),
  // ── Machine & Cable Additions ───────────────────────────────────────────────
  const Exercise(
    id: 'machine_chest_press',
    name: 'Machine Chest Press',
    videoUrl: 'https://www.youtube.com/watch?v=SMiaPFf9DyI',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Adjust the seat so the handles line up with your mid-chest. '
        'Sit with your back flat against the pad and press the handles forward until your arms are almost straight. '
        'Return with control until you feel a stretch across your chest.',
  ),
  const Exercise(
    id: 'machine_seated_row',
    name: 'Machine Seated Row',
    videoUrl: 'https://www.youtube.com/watch?v=Y8yIJvSEB3U',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps, MuscleGroup.forearms],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Set the seat and chest pad so you can reach the handles comfortably. '
        'Pull the handles toward your torso, driving your elbows back and squeezing your shoulder blades together. '
        'Return slowly to a full stretch without letting your shoulders round.',
  ),
  const Exercise(
    id: 'machine_shoulder_press',
    name: 'Machine Shoulder Press',
    videoUrl: 'https://www.youtube.com/watch?v=yUPzAHvgx40',
    primaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.upperTraps],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Adjust the seat so the handles start at about shoulder height. '
        'Press up until your arms are almost straight, keeping your back against the pad. '
        'Lower slowly back to the start without letting the weight stack touch down.',
  ),
  const Exercise(
    id: 'machine_assisted_pull_up',
    name: 'Assisted Pull-Up Machine',
    videoUrl: 'https://www.youtube.com/watch?v=gx0RWT7WbmA',
    primaryMuscles: [MuscleGroup.lats],
    secondaryMuscles: [MuscleGroup.biceps, MuscleGroup.midBack, MuscleGroup.rearDelts, MuscleGroup.forearms],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Select the assistance weight and kneel or stand on the pad. '
        'Grip the handles and pull your chest up toward the bar, driving your elbows down. '
        'Lower with control to full arm extension. '
        'Use less assistance as you get stronger.',
  ),
  const Exercise(
    id: 'low_to_high_cable_fly',
    name: 'Low-to-High Cable Fly',
    videoUrl: 'https://www.youtube.com/watch?v=eQ_NBB6OBH4',
    primaryMuscles: [MuscleGroup.upperChest],
    secondaryMuscles: [MuscleGroup.chest, MuscleGroup.frontDelts],
    equipment: Equipment.cable,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Set the pulleys at the bottom of the tower and grab a handle in each hand. '
        'With a slight bend in your elbows, sweep your hands up and together in an arc to about chin height, squeezing your upper chest. '
        'Lower slowly back to the start.',
  ),
  const Exercise(
    id: 'single_arm_cable_row',
    name: 'Single-Arm Cable Row',
    videoUrl: 'https://www.youtube.com/watch?v=oDKu4Y-hQtA',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.obliques],
    equipment: Equipment.cable,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Set a cable at around waist height and grip the handle with one hand. '
        'Step back and brace your core, then pull your elbow past your torso, squeezing your shoulder blade. '
        'Return slowly to a full stretch without twisting, then switch sides.',
  ),
  const Exercise(
    id: 'decline_bench_press',
    name: 'Decline Bench Press',
    videoUrl: 'https://www.youtube.com/watch?v=wP8KlqYCgpQ',
    primaryMuscles: [MuscleGroup.lowerChest],
    secondaryMuscles: [MuscleGroup.chest, MuscleGroup.triceps, MuscleGroup.frontDelts],
    equipment: Equipment.barbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    instructions:
        'Lie on a decline bench with your legs secured. '
        'Grip the bar slightly wider than shoulder width, unrack it, and lower it to your lower chest with control. '
        'Press back up until your arms are straight. '
        'Use a spotter, since a decline is harder to bail out of.',
  ),
  const Exercise(
    id: 'hyperextension',
    name: 'Hyperextension',
    videoUrl: 'https://www.youtube.com/watch?v=uBVWJgW69GQ',
    primaryMuscles: [MuscleGroup.lowerBack, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Set the pad so it sits just below your hips and hook your heels under the rollers. '
        'With your body in a straight line, hinge forward at the hips, then raise your torso back up by squeezing your glutes and lower back. '
        'Stop when you reach a straight line and do not arch past it.',
  ),
  // ── Push-Up Variations ──────────────────────────────────────────────────────
  const Exercise(
    id: 'incline_push_up',
    name: 'Incline Push-Up',
    videoUrl: 'https://www.youtube.com/watch?v=cfns5VDVVvk',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Place your hands on a stable bench or other raised surface, slightly wider than shoulder width, with your body in a straight line. '
        'Lower your chest toward the surface, then press back up. '
        'The higher the surface, the easier it is.',
  ),
  const Exercise(
    id: 'decline_push_up',
    name: 'Decline Push-Up',
    videoUrl: 'https://www.youtube.com/watch?v=9yoySai9DuI',
    primaryMuscles: [MuscleGroup.upperChest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Place your feet on a stable bench with your hands on the floor slightly wider than your shoulders. '
        'Keep your body in a straight line and lower your chest toward the floor, then press back up. '
        'The higher your feet, the harder it gets.',
  ),
  const Exercise(
    id: 'diamond_push_up',
    name: 'Diamond Push-Up',
    videoUrl: 'https://www.youtube.com/watch?v=8_ILkbB9an8',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.chest, MuscleGroup.frontDelts, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Start in a push-up position with your hands together under your chest so your thumbs and index fingers form a diamond. '
        'Lower your chest to your hands, keeping your elbows close to your body, then press back up.',
  ),
  // ── Arms & Shoulders Additions ──────────────────────────────────────────────
  const Exercise(
    id: 'cable_biceps_curl',
    name: 'Cable Biceps Curl',
    videoUrl: 'https://www.youtube.com/watch?v=C68nhss07U8',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.cable,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Attach a straight or EZ bar to a low pulley and stand facing the stack. '
        'Curl the bar up with your elbows pinned to your sides, squeezing your biceps at the top. '
        'Lower slowly until your arms are straight.',
  ),
  const Exercise(
    id: 'concentration_curl',
    name: 'Concentration Curl',
    videoUrl: 'https://www.youtube.com/watch?v=sYv1q8AsMUc',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Sit on a bench with your legs apart and rest the back of your upper arm against your inner thigh. '
        'Curl the dumbbell up toward your shoulder, squeezing at the top, then lower slowly. '
        'Complete all reps on one arm before switching.',
  ),
  const Exercise(
    id: 'preacher_curl',
    name: 'Preacher Curl',
    videoUrl: 'https://www.youtube.com/watch?v=aE8-9RXIWCI',
    primaryMuscles: [MuscleGroup.biceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.barbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Sit at a preacher bench with your upper arms resting flat on the pad and grip an EZ-bar. '
        'Curl the bar up toward your shoulders, then lower slowly until your arms are nearly straight, without letting your elbows lift off the pad.',
  ),
  const Exercise(
    id: 'cable_lateral_raise',
    name: 'Cable Lateral Raise',
    videoUrl: 'https://www.youtube.com/watch?v=Z5FA9aq3L6A',
    primaryMuscles: [MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.upperTraps],
    equipment: Equipment.cable,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Set a low pulley and stand side-on to the stack, holding the handle in your far hand. '
        'Raise your arm out to the side to shoulder height, leading with your elbow, then lower slowly. '
        'Keep a slight bend in your elbow and avoid leaning.',
  ),
  const Exercise(
    id: 'dumbbell_front_raise',
    name: 'Dumbbell Front Raise',
    videoUrl: 'https://www.youtube.com/watch?v=h-0BU7fQl68',
    primaryMuscles: [MuscleGroup.frontDelts],
    secondaryMuscles: [MuscleGroup.upperChest],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Stand holding a dumbbell in each hand in front of your thighs. '
        'Raise your arms straight out in front to shoulder height, then lower slowly. '
        'Keep a slight bend in your elbows and avoid swinging your body.',
  ),
  const Exercise(
    id: 'dumbbell_shrug',
    name: 'Dumbbell Shrug',
    videoUrl: 'https://www.youtube.com/watch?v=xiLT85G_GuU',
    primaryMuscles: [MuscleGroup.upperTraps],
    secondaryMuscles: [MuscleGroup.traps, MuscleGroup.forearms],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Stand holding a heavy dumbbell in each hand at your sides. '
        'Lift your shoulders straight up toward your ears, pause at the top, then lower slowly. '
        'Do not roll your shoulders or bend your elbows.',
  ),
  const Exercise(
    id: 'dumbbell_triceps_kickback',
    name: 'Dumbbell Triceps Kickback',
    videoUrl: 'https://www.youtube.com/watch?v=uZae55Pfw9s',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.rearDelts],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Hinge forward at the hips with a flat back and your upper arm pinned parallel to the floor, holding a dumbbell. '
        'Extend your forearm back until your arm is straight, squeezing your triceps, then bend your elbow slowly back to 90 degrees.',
  ),
  // ── Legs & Glutes Additions ─────────────────────────────────────────────────
  const Exercise(
    id: 'bodyweight_squat',
    name: 'Bodyweight Squat',
    videoUrl: 'https://www.youtube.com/watch?v=ZLJBfYF_oO0',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Stand with your feet about shoulder-width apart and your toes turned slightly out. '
        'Sit your hips back and down, keeping your chest up and your knees tracking over your toes, until your thighs are about parallel. '
        'Drive through your whole foot to stand back up.',
  ),
  const Exercise(
    id: 'belt_squat',
    name: 'Belt Squat',
    videoUrl: 'https://www.youtube.com/watch?v=LzWYzEMbLXM',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.adductors, MuscleGroup.core],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    instructions:
        'Attach the belt around your hips and stand on the platforms. '
        'Unrack the weight, then squat down by bending your knees and hips, keeping your torso upright since the load hangs from your hips instead of your spine. '
        'Drive up through your feet to stand.',
  ),
  const Exercise(
    id: 'sumo_deadlift',
    name: 'Sumo Deadlift',
    videoUrl: 'https://www.youtube.com/watch?v=bEFGsJfHkN4',
    primaryMuscles: [MuscleGroup.glutes, MuscleGroup.adductors],
    secondaryMuscles: [MuscleGroup.quads, MuscleGroup.hamstrings, MuscleGroup.lowerBack, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.barbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    instructions:
        'Stand with a wide stance and your toes turned out, with the bar over mid-foot. '
        'Hinge down and grip the bar with your hands inside your knees, chest up and back flat. '
        'Push your knees out and drive through the floor to stand, locking out your hips at the top. '
        'Lower the bar under control.',
  ),
  const Exercise(
    id: 'dumbbell_single_leg_rdl',
    name: 'Dumbbell Single-Leg RDL',
    videoUrl: 'https://www.youtube.com/watch?v=k83AIfjDbnI',
    primaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.lowerBack, MuscleGroup.core],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Hold a dumbbell in one hand or both and stand on one leg with a soft knee. '
        'Hinge at the hip, sending the free leg straight back as your torso lowers toward parallel with the floor. '
        'Keep your back flat and hips square, then squeeze your glute to stand back up.',
  ),
  const Exercise(
    id: 'barbell_hip_thrust',
    name: 'Barbell Hip Thrust',
    videoUrl: 'https://www.youtube.com/watch?v=S_uZP4UH6J0',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.quads, MuscleGroup.core],
    equipment: Equipment.barbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    instructions:
        'Sit on the floor with your upper back against a bench and a loaded barbell across your hips, using a pad. '
        'Plant your feet about hip-width apart. '
        'Drive through your heels to lift your hips until your body is straight from shoulders to knees, squeezing your glutes hard at the top. '
        'Lower with control.',
  ),
  const Exercise(
    id: 'hip_thrust_machine',
    name: 'Hip Thrust Machine',
    videoUrl: 'https://www.youtube.com/watch?v=tztHvSLdXLA',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.quads],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Sit with your upper back against the pad and the belt across your hips. '
        'Plant your feet and drive through your heels to lift your hips until your body is straight, squeezing your glutes at the top. '
        'Lower slowly.',
  ),
  const Exercise(
    id: 'hip_abduction_machine',
    name: 'Hip Abduction Machine',
    videoUrl: 'https://www.youtube.com/watch?v=tOnkiD59rp0',
    primaryMuscles: [MuscleGroup.hipAbductors, MuscleGroup.gluteMedius],
    secondaryMuscles: [MuscleGroup.glutes],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Sit with your back against the pad and your legs against the outer pads. '
        'Press your knees outward against the resistance, pause, then bring them back slowly without letting the weight touch down.',
  ),
  const Exercise(
    id: 'hip_adduction_machine',
    name: 'Hip Adduction Machine',
    videoUrl: 'https://www.youtube.com/watch?v=SeB0Bvn9YnQ',
    primaryMuscles: [MuscleGroup.adductors],
    equipment: Equipment.machine,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Sit with your back against the pad and your legs on the inner pads, set to a comfortable starting width. '
        'Squeeze your knees together, pause, then let them open slowly.',
  ),
  const Exercise(
    id: 'banded_donkey_kick',
    name: 'Banded Donkey Kick',
    videoUrl: 'https://www.youtube.com/watch?v=oVPtWPwZZ7I',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Get on all fours with a mini loop band just above your knees. '
        'Keeping your knee bent at 90 degrees, kick one heel up toward the ceiling and squeeze your glute, then lower without letting your hips rotate. '
        'Complete all reps on one side, then switch.',
  ),
  const Exercise(
    id: 'banded_glute_kickback',
    name: 'Banded Glute Kickback',
    videoUrl: 'https://www.youtube.com/watch?v=jBmarLD4Nog',
    primaryMuscles: [MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.gluteMedius],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Stand facing a support with a loop band around your ankles or just above your knees. '
        'Keeping your torso upright, kick one leg straight back, squeezing your glute at the top, then return slowly. '
        'Do not lean forward or arch your lower back.',
  ),
  const Exercise(
    id: 'standing_band_hip_abduction',
    name: 'Standing Band Hip Abduction',
    videoUrl: 'https://www.youtube.com/watch?v=LmX4U2yWjfc',
    primaryMuscles: [MuscleGroup.hipAbductors, MuscleGroup.gluteMedius],
    secondaryMuscles: [MuscleGroup.glutes],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.ankles],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Place a loop band around your ankles or just above your knees and stand tall, holding a support if needed. '
        'Lift one leg out to the side against the band, keeping your toes forward and your torso upright, then lower slowly. '
        'Complete all reps on one side before switching.',
  ),

  // ── Variations ──────────────────────────────────────────────────────────────
  const Exercise(
    id: 'box_jump',
    name: 'Box Jump',
    videoUrl: 'https://www.youtube.com/watch?v=YLPQsdRDmB0',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.calves, MuscleGroup.hamstrings, MuscleGroup.core],
    equipment: Equipment.bodyweight,
    goals: [FitnessGoal.fatLoss, FitnessGoal.endurance, FitnessGoal.generalFitness],
    instructions:
        'Stand facing a sturdy box about an arm\'s length away with your feet shoulder-width apart. '
        'Swing your arms back and dip into a quarter squat, then explode upward, swinging your arms forward, and land softly on top of the box with both feet. '
        'Stand fully upright, then step back down instead of jumping down.',
  ),
  const Exercise(
    id: 'banded_fire_hydrant',
    name: 'Banded Fire Hydrant',
    videoUrl: 'https://www.youtube.com/watch?v=HsutIUujRo4',
    primaryMuscles: [MuscleGroup.gluteMedius, MuscleGroup.hipAbductors],
    secondaryMuscles: [MuscleGroup.glutes],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Get on all fours with a mini loop band just above your knees. '
        'Keeping your knee bent at 90 degrees, lift one leg out to the side against the band without rotating your hips or spine. '
        'Lower slowly, then complete all reps on one side before switching.',
  ),
  const Exercise(
    id: 'barbell_row',
    name: 'Barbell Row',
    videoUrl: 'https://www.youtube.com/watch?v=ML1L5ytxLMY',
    primaryMuscles: [MuscleGroup.lats, MuscleGroup.midBack],
    secondaryMuscles: [MuscleGroup.rearDelts, MuscleGroup.biceps, MuscleGroup.lowerBack, MuscleGroup.forearms],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.barbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    instructions:
        'Hold a barbell with an overhand grip just outside shoulder width and hinge at the hips until your torso is near parallel to the floor, with a flat back. '
        'Pull the bar to your lower ribs, driving your elbows back and squeezing your shoulder blades together. '
        'Lower it under control without letting your back round.',
  ),
  const Exercise(
    id: 'dumbbell_bench_press',
    name: 'Dumbbell Bench Press',
    videoUrl: 'https://www.youtube.com/watch?v=sTYWWaunX8o',
    primaryMuscles: [MuscleGroup.chest],
    secondaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.triceps],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.strength],
    instructions:
        'Lie on a flat bench holding a dumbbell in each hand at chest level with your feet flat on the floor. '
        'Press the dumbbells up until your arms are straight over your chest, then lower them slowly until you feel a stretch across your chest. '
        'Keep your shoulder blades pulled back and down throughout.',
  ),
  const Exercise(
    id: 'dumbbell_shoulder_press',
    name: 'Dumbbell Shoulder Press',
    videoUrl: 'https://www.youtube.com/watch?v=8TnV6TY2mA8',
    primaryMuscles: [MuscleGroup.frontDelts, MuscleGroup.sideDelts],
    secondaryMuscles: [MuscleGroup.triceps, MuscleGroup.upperTraps],
    stabilizerMuscles: [MuscleGroup.core],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Stand holding a dumbbell in each hand at shoulder height with your palms facing forward. '
        'Press both dumbbells overhead until your arms are straight, then lower them back to your shoulders with control. '
        'Brace your core and do not arch your lower back.',
  ),
  const Exercise(
    id: 'rope_triceps_pushdown',
    name: 'Rope Triceps Pushdown',
    videoUrl: 'https://www.youtube.com/watch?v=tev4QScR30s',
    primaryMuscles: [MuscleGroup.triceps],
    secondaryMuscles: [MuscleGroup.forearms],
    equipment: Equipment.cable,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Attach a rope to a high pulley and grip it with your palms facing each other, elbows tucked at your sides. '
        'Push the rope down until your arms are straight, spreading the ends apart at the bottom and squeezing your triceps. '
        'Return slowly without letting your elbows drift forward.',
  ),
  const Exercise(
    id: 'monster_walk',
    name: 'Monster Walk',
    videoUrl: 'https://www.youtube.com/watch?v=tK12Ja7WAWc',
    primaryMuscles: [MuscleGroup.hipAbductors, MuscleGroup.gluteMedius],
    secondaryMuscles: [MuscleGroup.glutes, MuscleGroup.quads],
    stabilizerMuscles: [MuscleGroup.core, MuscleGroup.ankles],
    equipment: Equipment.band,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain, FitnessGoal.fatLoss],
    instructions:
        'Place a loop band just above your knees or around your ankles and sink into a quarter squat. '
        'Step diagonally forward with one foot, then the other, keeping tension on the band and your knees pushed out. '
        'Take 10 to 15 steps, then walk back the other way.',
  ),
  const Exercise(
    id: 'walking_lunge',
    name: 'Walking Lunge',
    videoUrl: 'https://www.youtube.com/watch?v=YYWhkctnP2o',
    primaryMuscles: [MuscleGroup.quads, MuscleGroup.glutes],
    secondaryMuscles: [MuscleGroup.hamstrings, MuscleGroup.calves, MuscleGroup.core],
    stabilizerMuscles: [MuscleGroup.gluteMedius, MuscleGroup.ankles],
    equipment: Equipment.dumbbell,
    goals: [FitnessGoal.generalFitness, FitnessGoal.muscleGain],
    instructions:
        'Hold a dumbbell in each hand at your sides, or use no weight to start. '
        'Step forward into a lunge until both knees are bent to about 90 degrees, then push through your front foot and bring your back leg through into the next step. '
        'Keep your torso upright and your front knee over your ankle.',
  ),
];
