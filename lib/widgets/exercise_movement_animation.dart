import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../models/movement_pattern.dart';
import '../services/movement_pattern_sync.dart';
import '../theme/app_colors.dart';

/// Animated iDemandFitness character performing a movement pattern's
/// start→end→start cycle on a loop, with a brief pause at each end to read
/// like a controlled rep rather than a bouncing loop. Pilot: only exercises
/// tagged with a [MovementPattern] show this — see movement_pattern.dart.
class ExerciseMovementAnimation extends StatefulWidget {
  final MovementPattern pattern;

  const ExerciseMovementAnimation({super.key, required this.pattern});

  @override
  State<ExerciseMovementAnimation> createState() =>
      _ExerciseMovementAnimationState();
}

class _ExerciseMovementAnimationState extends State<ExerciseMovementAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  // Local hardcoded value shows instantly; swapped for the Supabase-backed
  // version once it loads (or left as-is if Supabase is unavailable).
  Map<MovementPattern, MovementDefinition> _defs = movementDefinitions;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat();
    MovementPatternSync.load().then((defs) {
      if (mounted) setState(() => _defs = defs);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Piecewise: hold at start (0-15%), ease to end (15-50%), hold at end
  /// (50-65%), ease back to start (65-100%) — reads as a controlled rep
  /// tempo instead of a bouncing back-and-forth. `easeInOutCubic` gives the
  /// transitions a snappier, more athletic feel than a plain ease.
  BodyPose _poseAt(double t, MovementDefinition def) {
    if (t < 0.15) return def.start;
    if (t < 0.50) {
      final localT = Curves.easeInOutCubic.transform((t - 0.15) / 0.35);
      return BodyPose.lerp(def.start, def.end, localT);
    }
    if (t < 0.65) return def.end;
    final localT = Curves.easeInOutCubic.transform((t - 0.65) / 0.35);
    return BodyPose.lerp(def.end, def.start, localT);
  }

  /// A small continuous vertical bob so the figure reads as alive even
  /// during the hold phases, instead of freezing solid between reps.
  double _breatheOffset(double t) => math.sin(t * 2 * math.pi * 8) * 1.2;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final def = _defs[widget.pattern]!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 200,
          width: double.infinity,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) => CustomPaint(
              painter: _FigurePainter(
                pose: _poseAt(_controller.value, def),
                breathe: _breatheOffset(_controller.value),
                accent: c.accent,
                accentSoft: c.accent.withValues(alpha: 0.6),
                outline: c.borderStrong,
                ground: c.fill,
              ),
              child: const SizedBox.expand(),
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.info_outline, size: 16, color: c.muted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(def.cue, style: Theme.of(context).textTheme.bodyMedium),
            ),
          ],
        ),
      ],
    );
  }
}

class _FigurePainter extends CustomPainter {
  final BodyPose pose;
  final double breathe;
  final Color accent;
  final Color accentSoft;
  final Color outline;
  final Color ground;

  _FigurePainter({
    required this.pose,
    required this.breathe,
    required this.accent,
    required this.accentSoft,
    required this.outline,
    required this.ground,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final s = math.min(size.height / 190.0, size.width / 120.0);
    final pelvisX = size.width / 2;
    final pelvisY = size.height * 0.62 + breathe;

    // Ground line + contact shadow.
    canvas.drawOval(
      Rect.fromCenter(
          center: Offset(pelvisX, size.height * 0.94), width: 70 * s, height: 6 * s),
      Paint()
        ..color = outline.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );

    canvas.save();
    canvas.translate(pelvisX, pelvisY);

    // Legs hang from the pelvis; hipAngle/kneeBend measured from vertical.
    _drawLimb(canvas, Offset(-9 * s, 0), _deg(pose.hipAngle), 15 * s, 9 * s,
        38 * s, accent, outline, _deg(pose.kneeBend), 9 * s, 5 * s, 34 * s);
    _drawLimb(canvas, Offset(9 * s, 0), _deg(-pose.hipAngle), 15 * s, 9 * s,
        38 * s, accent, outline, _deg(-pose.kneeBend), 9 * s, 5 * s, 34 * s);

    // Torso + head + arms rotate together around the pelvis (forward lean).
    canvas.save();
    canvas.rotate(_deg(pose.torsoLean));

    const torsoLen = 62.0;
    final torsoPath = Path()
      ..moveTo(-17 * s, 0)
      ..lineTo(17 * s, 0)
      ..lineTo(11 * s, -torsoLen * s)
      ..arcToPoint(Offset(-11 * s, -torsoLen * s),
          radius: Radius.circular(9 * s), clockwise: true)
      ..close();
    canvas.drawPath(torsoPath, Paint()..color = accentSoft);
    canvas.drawPath(
        torsoPath,
        Paint()
          ..color = outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.8);

    // Head.
    final headCenter = Offset(0, -torsoLen * s - 12 * s);
    canvas.drawOval(
      Rect.fromCenter(center: headCenter, width: 18 * s, height: 20 * s),
      Paint()..color = ground,
    );
    canvas.drawOval(
      Rect.fromCenter(center: headCenter, width: 18 * s, height: 20 * s),
      Paint()
        ..color = outline
        ..style = PaintingStyle.stroke
        ..strokeWidth = 0.8,
    );

    // Arms from the shoulders (top corners of the torso).
    final shoulderY = -torsoLen * s;
    _drawLimb(canvas, Offset(-13 * s, shoulderY), _deg(pose.armAngle), 8 * s,
        6 * s, 26 * s, accent, outline, _deg(pose.elbowBend), 6 * s, 4 * s, 24 * s);
    _drawLimb(canvas, Offset(13 * s, shoulderY), _deg(-pose.armAngle), 8 * s,
        6 * s, 26 * s, accent, outline, _deg(-pose.elbowBend), 6 * s, 4 * s, 24 * s);

    canvas.restore(); // torso rotation
    canvas.restore(); // pelvis translate
  }

  double _deg(double d) => d * math.pi / 180.0;

  /// Draws a two-segment limb (e.g. upper arm + forearm) as a forward-
  /// kinematic chain: the first segment rotates by [angle1] from the local
  /// +y-down axis, the second by [angle2] *relative to the first segment's
  /// direction* — so `angle2` models elbow/knee flex, not an absolute angle.
  void _drawLimb(
    Canvas canvas,
    Offset origin,
    double angle1,
    double w0a,
    double w1a,
    double lenA,
    Color colorA,
    Color outline,
    double angle2,
    double w0b,
    double w1b,
    double lenB,
  ) {
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    // Joint cap at the pivot so the limb reads as rounded from its origin
    // rather than showing a hard corner against the torso/pelvis.
    canvas.drawCircle(Offset.zero, w0a / 2, Paint()..color = colorA);
    canvas.rotate(angle1);
    _drawTaperedSegment(canvas, w0a, w1a, lenA, colorA, outline);
    canvas.translate(0, lenA);
    // Joint cap at the elbow/knee, blending the two segments smoothly.
    final segmentB = Color.lerp(colorA, Colors.white, 0.16)!;
    canvas.drawCircle(Offset.zero, w0b / 2, Paint()..color = segmentB);
    canvas.rotate(angle2);
    _drawTaperedSegment(canvas, w0b, w1b, lenB, segmentB, outline);
    canvas.restore();
  }

  void _drawTaperedSegment(
      Canvas canvas, double w0, double w1, double len, Color fill, Color outline) {
    final path = Path()
      ..moveTo(-w0 / 2, 0)
      ..lineTo(w0 / 2, 0)
      ..lineTo(w1 / 2, len)
      ..arcToPoint(Offset(-w1 / 2, len), radius: Radius.circular(w1 / 2), clockwise: true)
      ..close();
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
        path,
        Paint()
          ..color = outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.7);
  }

  @override
  bool shouldRepaint(_FigurePainter old) => true;
}
