import 'dart:math' as math;

import 'package:flutter/material.dart';
import '../models/exercise.dart';
import '../theme/app_colors.dart';

enum DiagramSide { front, back }

/// Self-contained card: front/back toggle, the diagram, and a legend.
/// Used both during an active workout and on the exercise detail screen.
class MuscleDiagramCard extends StatefulWidget {
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;

  const MuscleDiagramCard({
    super.key,
    required this.primaryMuscles,
    required this.secondaryMuscles,
  });

  @override
  State<MuscleDiagramCard> createState() => _MuscleDiagramCardState();
}

class _MuscleDiagramCardState extends State<MuscleDiagramCard> {
  DiagramSide _side = DiagramSide.front;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SideToggle(
                  side: _side,
                  onChanged: (s) => setState(() => _side = s),
                ),
              ],
            ),
            const SizedBox(height: 12),
            MuscleDiagram(
              primaryMuscles: widget.primaryMuscles,
              secondaryMuscles: widget.secondaryMuscles,
              side: _side,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LegendDot(color: c.accent),
                const SizedBox(width: 4),
                Text('Primary', style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(width: 16),
                _LegendDot(color: c.faint),
                const SizedBox(width: 4),
                Text('Secondary', style: Theme.of(context).textTheme.labelSmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SideToggle extends StatelessWidget {
  final DiagramSide side;
  final ValueChanged<DiagramSide> onChanged;

  const _SideToggle({required this.side, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: context.colors.fill,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _SideBtn(
              label: 'Front',
              active: side == DiagramSide.front,
              onTap: () => onChanged(DiagramSide.front)),
          _SideBtn(
              label: 'Back',
              active: side == DiagramSide.back,
              onTap: () => onChanged(DiagramSide.back)),
        ],
      ),
    );
  }
}

class _SideBtn extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback onTap;
  const _SideBtn(
      {required this.label, required this.active, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: active ? c.card : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          boxShadow: active
              ? [
                  const BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 4,
                      offset: Offset(0, 1))
                ]
              : [],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: active ? FontWeight.w600 : FontWeight.w400,
            color: active ? c.accent : c.faint,
          ),
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  const _LegendDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class MuscleDiagram extends StatelessWidget {
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;
  final DiagramSide side;

  const MuscleDiagram({
    super.key,
    required this.primaryMuscles,
    required this.secondaryMuscles,
    required this.side,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return SizedBox(
      height: 200,
      child: CustomPaint(
        painter: _BodyPainter(
          primaryMuscles: primaryMuscles,
          secondaryMuscles: secondaryMuscles,
          side: side,
          primary: c.accent,
          secondary: c.faint,
          base: c.fill,
          outline: c.borderStrong,
          frame: c.fillDeep,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

/// Draws the figure in a Vitruvian Man pose: arms outstretched to the
/// sides, legs apart, framed by a faint circle.
class _BodyPainter extends CustomPainter {
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;
  final DiagramSide side;

  final Color _primary;
  final Color _secondary;
  final Color _base;
  final Color _outline;
  final Color _frame;

  // Limb angles (degrees from straight down; positive swings left on screen)
  static const _armAngle = 75.0;
  static const _legAngle = 14.0;

  _BodyPainter({
    required this.primaryMuscles,
    required this.secondaryMuscles,
    required this.side,
    required Color primary,
    required Color secondary,
    required Color base,
    required Color outline,
    required Color frame,
  })  : _primary = primary,
        _secondary = secondary,
        _base = base,
        _outline = outline,
        _frame = frame;

  @override
  void paint(Canvas canvas, Size size) {
    // Arms span wide, so scale on both axes.
    final s = math.min(size.height / 200.0, size.width / 170.0);
    final cx = size.width / 2;

    // Vitruvian framing circle, centered on the torso
    canvas.drawCircle(
      Offset(cx, 88 * s),
      82 * s,
      Paint()
        ..color = _frame
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0,
    );

    // Soft contact shadow grounding the figure.
    canvas.drawOval(
      Rect.fromCenter(center: Offset(cx, 182 * s), width: 86 * s, height: 7 * s),
      Paint()
        ..color = _outline.withValues(alpha: 0.18)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3),
    );

    _drawBody(canvas, cx, s);
  }

  void _drawBody(Canvas canvas, double cx, double s) {
    final isFront = side == DiagramSide.front;

    // Head + tapered neck
    _drawOval(canvas, cx, 13 * s, 9 * s, 11 * s, _base);
    _drawTrapezoid(canvas, cx, 22 * s, 10 * s, 7 * s, 9 * s, _base);

    // Torso: tapered trapezoid, wider at the shoulders than the waist, with
    // softly rounded corners so it reads as a body, not a box.
    final torsoPath = _roundedTrapezoidPath(
      top: 29 * s,
      bottom: 83 * s,
      topHalfWidth: 25 * s,
      bottomHalfWidth: 17 * s,
      cx: cx,
      radius: 8 * s,
    );
    canvas.drawPath(torsoPath, Paint()..color = _base);

    if (isFront) {
      // Chest (upper torso) — rounded top corners only, flush with the waist split.
      _drawSplitRegion(canvas, cx, 29 * s, 83 * s, 25 * s, 17 * s, 0.42,
          topRadius: 8 * s, fill: _colorFor(MuscleGroup.chest));
      // Core / abs (lower torso) — rounded bottom corners only.
      _drawSplitRegion(canvas, cx, 29 * s, 83 * s, 25 * s, 17 * s, 0.42,
          bottomRadius: 8 * s,
          lower: true,
          fill: _colorFor(MuscleGroup.core));
    } else {
      // Back / lats fill the full torso.
      canvas.drawPath(torsoPath, Paint()..color = _colorFor(MuscleGroup.back));
    }
    canvas.drawPath(
        torsoPath,
        Paint()
          ..color = _outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.6);

    // Shoulders (rounded caps blending into the torso top corners)
    _drawOval(canvas, cx - 25 * s, 33 * s, 8.5 * s, 8.5 * s,
        _colorFor(MuscleGroup.shoulders));
    _drawOval(canvas, cx + 25 * s, 33 * s, 8.5 * s, 8.5 * s,
        _colorFor(MuscleGroup.shoulders));

    // Arms — outstretched. Front shows biceps, back shows triceps.
    final upperArm =
        _colorFor(isFront ? MuscleGroup.biceps : MuscleGroup.triceps);
    final forearm = _colorFor(MuscleGroup.forearms);

    // Left arm
    final lForearmPivot = _drawTaperedLimb(
        canvas, cx - 29 * s, 35 * s, 10 * s, 7 * s, 24 * s, _armAngle, upperArm);
    _drawTaperedLimb(canvas, lForearmPivot.dx, lForearmPivot.dy, 7 * s, 5 * s,
        22 * s, _armAngle, forearm);

    // Right arm (mirrored)
    final rForearmPivot = _drawTaperedLimb(
        canvas, cx + 29 * s, 35 * s, 10 * s, 7 * s, 24 * s, -_armAngle, upperArm);
    _drawTaperedLimb(canvas, rForearmPivot.dx, rForearmPivot.dy, 7 * s, 5 * s,
        22 * s, -_armAngle, forearm);

    // Glutes (back view only)
    if (!isFront) {
      _drawSplitRegion(canvas, cx, 76 * s, 96 * s, 19 * s, 17 * s, 1.0,
          topRadius: 6 * s, bottomRadius: 6 * s,
          fill: _colorFor(MuscleGroup.glutes));
    }

    // Legs — apart. Front shows quads, back shows hamstrings.
    final thigh =
        _colorFor(isFront ? MuscleGroup.quads : MuscleGroup.hamstrings);
    final calf = _colorFor(MuscleGroup.calves);
    final thighTop = (isFront ? 83 : 98) * s;
    final thighLen = (isFront ? 44 : 30) * s;

    // Left leg
    final lCalfPivot = _drawTaperedLimb(canvas, cx - 11 * s, thighTop, 17 * s,
        12 * s, thighLen, _legAngle, thigh);
    _drawTaperedLimb(canvas, lCalfPivot.dx, lCalfPivot.dy, 11 * s, 7 * s,
        32 * s, _legAngle, calf);

    // Right leg (mirrored)
    final rCalfPivot = _drawTaperedLimb(canvas, cx + 11 * s, thighTop, 17 * s,
        12 * s, thighLen, -_legAngle, thigh);
    _drawTaperedLimb(canvas, rCalfPivot.dx, rCalfPivot.dy, 11 * s, 7 * s,
        32 * s, -_legAngle, calf);
  }

  Color _colorFor(MuscleGroup group) {
    if (primaryMuscles.contains(group)) return _primary;
    if (secondaryMuscles.contains(group)) return _secondary;
    return _base;
  }

  /// Draws a tapered limb segment (wide end [w0] at the pivot, narrower end
  /// [w1] at the far tip) of length [h], hanging from (x, y) rotated
  /// [angleDeg] from straight down. Capped with a rounded tip so segments
  /// read as one continuous limb at the joints. Returns the far-end pivot.
  Offset _drawTaperedLimb(Canvas canvas, double x, double y, double w0,
      double w1, double h, double angleDeg, Color fill) {
    final a = angleDeg * math.pi / 180.0;
    canvas.save();
    canvas.translate(x, y);
    canvas.rotate(a);

    final path = Path()
      ..moveTo(-w0 / 2, 0)
      ..lineTo(w0 / 2, 0)
      ..lineTo(w1 / 2, h)
      ..arcToPoint(Offset(-w1 / 2, h),
          radius: Radius.circular(w1 / 2), clockwise: true)
      ..close();
    canvas.drawPath(path, Paint()..color = fill);
    canvas.drawPath(
        path,
        Paint()
          ..color = _outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.6);
    canvas.restore();
    return Offset(x - h * math.sin(a), y + h * math.cos(a));
  }

  /// Builds a rounded trapezoid path (used for the torso silhouette).
  Path _roundedTrapezoidPath({
    required double top,
    required double bottom,
    required double topHalfWidth,
    required double bottomHalfWidth,
    required double cx,
    required double radius,
  }) {
    final r = radius;
    return Path()
      ..moveTo(cx - topHalfWidth + r, top)
      ..lineTo(cx + topHalfWidth - r, top)
      ..arcToPoint(Offset(cx + topHalfWidth, top + r), radius: Radius.circular(r))
      ..lineTo(cx + bottomHalfWidth, bottom - r)
      ..arcToPoint(Offset(cx + bottomHalfWidth - r, bottom), radius: Radius.circular(r))
      ..lineTo(cx - bottomHalfWidth + r, bottom)
      ..arcToPoint(Offset(cx - bottomHalfWidth, bottom - r), radius: Radius.circular(r))
      ..lineTo(cx - topHalfWidth, top + r)
      ..arcToPoint(Offset(cx - topHalfWidth + r, top), radius: Radius.circular(r))
      ..close();
  }

  /// Fills the upper or lower fraction of the torso trapezoid (used to
  /// split chest/abs and to draw the glutes) without an internal seam line.
  void _drawSplitRegion(Canvas canvas, double cx, double top, double bottom,
      double topHalfWidth, double bottomHalfWidth, double splitFraction,
      {double topRadius = 0, double bottomRadius = 0, bool lower = false, required Color fill}) {
    final splitY = top + (bottom - top) * splitFraction;
    // Linearly interpolate the half-width at the split line.
    final splitHalfWidth =
        topHalfWidth + (bottomHalfWidth - topHalfWidth) * splitFraction;
    final path = lower
        ? _roundedTrapezoidPath(
            top: splitY,
            bottom: bottom,
            topHalfWidth: splitHalfWidth,
            bottomHalfWidth: bottomHalfWidth,
            cx: cx,
            radius: bottomRadius,
          )
        : _roundedTrapezoidPath(
            top: top,
            bottom: splitY,
            topHalfWidth: topHalfWidth,
            bottomHalfWidth: splitHalfWidth,
            cx: cx,
            radius: topRadius,
          );
    canvas.drawPath(path, Paint()..color = fill);
  }

  /// A small tapered rounded shape used for the neck.
  void _drawTrapezoid(Canvas canvas, double cx, double top, double topW,
      double bottomW, double height, Color fill) {
    final path = Path()
      ..moveTo(cx - topW / 2, top)
      ..lineTo(cx + topW / 2, top)
      ..lineTo(cx + bottomW / 2, top + height)
      ..lineTo(cx - bottomW / 2, top + height)
      ..close();
    canvas.drawPath(path, Paint()..color = fill);
  }

  void _drawOval(Canvas canvas, double cx, double cy, double rx, double ry,
      Color fill) {
    final rect = Rect.fromCenter(
        center: Offset(cx, cy), width: rx * 2, height: ry * 2);
    canvas.drawOval(rect, Paint()..color = fill);
    canvas.drawOval(
        rect,
        Paint()
          ..color = _outline
          ..style = PaintingStyle.stroke
          ..strokeWidth = 0.6);
  }

  @override
  bool shouldRepaint(_BodyPainter old) =>
      old.primaryMuscles != primaryMuscles ||
      old.secondaryMuscles != secondaryMuscles ||
      old.side != side ||
      old._primary != _primary ||
      old._secondary != _secondary ||
      old._base != _base ||
      old._outline != _outline ||
      old._frame != _frame;
}
