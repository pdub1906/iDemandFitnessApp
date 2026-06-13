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
    name: 'Plank',
    primaryMuscles: [MuscleGroup.core],
    secondaryMuscles: [],
    instructions:
        'Start in a forearm plank — elbows under shoulders, body in a straight line. '
        'Squeeze your abs, glutes, and quads. Do not let your hips sag or rise. '
        'Breathe steadily and hold for the prescribed duration. '
        'Each "rep" counts as one hold of the target time.',
  ),
  const Exercise(
    id: 'band_pallof_press',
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
];
