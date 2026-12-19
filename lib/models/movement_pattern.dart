/// Which family of movement an exercise belongs to, for the animated
/// iDemandFitness-character exercise demo. Only exercises tagged with a
/// pattern get the animation — everything else still falls back to the
/// existing video-search link. Pilot batch: one exercise per pattern,
/// covering squat/hinge/curl/press/pull, to validate the approach before
/// tagging the rest of the ~161-exercise library.
enum MovementPattern { squat, hinge, curl, press, pull }

/// A single body pose the animated figure holds — the movement loops
/// between a start and end [BodyPose] for the exercise's [MovementPattern].
/// Angles are in degrees. Arm/leg angles are measured from straight down;
/// bend angles are the elbow/knee flex relative to the upper segment.
class BodyPose {
  final double torsoLean; // forward lean, 0 = upright
  final double armAngle; // shoulder angle from vertical
  final double elbowBend; // forearm flex relative to upper arm
  final double hipAngle; // thigh angle from vertical
  final double kneeBend; // calf flex relative to thigh

  const BodyPose({
    this.torsoLean = 0,
    this.armAngle = 10,
    this.elbowBend = 0,
    this.hipAngle = 8,
    this.kneeBend = 0,
  });

  static BodyPose lerp(BodyPose a, BodyPose b, double t) => BodyPose(
        torsoLean: a.torsoLean + (b.torsoLean - a.torsoLean) * t,
        armAngle: a.armAngle + (b.armAngle - a.armAngle) * t,
        elbowBend: a.elbowBend + (b.elbowBend - a.elbowBend) * t,
        hipAngle: a.hipAngle + (b.hipAngle - a.hipAngle) * t,
        kneeBend: a.kneeBend + (b.kneeBend - a.kneeBend) * t,
      );
}

/// The start/end poses a [MovementPattern] loops between, plus a plain-
/// language cue for the form callout shown alongside the animation.
class MovementDefinition {
  final BodyPose start;
  final BodyPose end;
  final String cue;

  const MovementDefinition({
    required this.start,
    required this.end,
    required this.cue,
  });
}

const Map<MovementPattern, MovementDefinition> movementDefinitions = {
  MovementPattern.squat: MovementDefinition(
    start: BodyPose(torsoLean: 0, armAngle: 12, hipAngle: 8, kneeBend: 0),
    end: BodyPose(torsoLean: 25, armAngle: 30, hipAngle: 45, kneeBend: 85),
    cue: 'Chest up, knees tracking over your toes, hips sit back and down.',
  ),
  MovementPattern.hinge: MovementDefinition(
    start: BodyPose(torsoLean: 0, armAngle: 6, hipAngle: 8, kneeBend: 12),
    end: BodyPose(torsoLean: 58, armAngle: 6, hipAngle: 16, kneeBend: 16),
    cue: 'Flat back, hips push back first, bar stays close to your legs.',
  ),
  MovementPattern.curl: MovementDefinition(
    start: BodyPose(torsoLean: 0, armAngle: 8, elbowBend: 0),
    end: BodyPose(torsoLean: 0, armAngle: 8, elbowBend: 135),
    cue: 'Elbows pinned to your sides — only the forearm moves.',
  ),
  MovementPattern.press: MovementDefinition(
    start: BodyPose(torsoLean: 0, armAngle: 80, elbowBend: 90),
    end: BodyPose(torsoLean: 0, armAngle: 175, elbowBend: 4),
    cue: 'Press straight overhead, ribs down, avoid arching your low back.',
  ),
  MovementPattern.pull: MovementDefinition(
    start: BodyPose(torsoLean: 0, armAngle: 172, elbowBend: 2),
    end: BodyPose(torsoLean: 0, armAngle: 95, elbowBend: 95),
    cue: 'Lead with your elbows, chest toward the bar, control the descent.',
  ),
};
