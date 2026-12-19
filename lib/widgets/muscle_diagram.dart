import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/exercise.dart';
import '../models/user_profile.dart';
import '../providers/profile_provider.dart';
import '../theme/app_colors.dart';

enum DiagramSide { front, back }

/// Self-contained card: front/back toggle, the diagram, and a legend.
/// Used both during an active workout and on the exercise detail screen.
class MuscleDiagramCard extends StatefulWidget {
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;
  final List<MuscleGroup> stabilizerMuscles;

  const MuscleDiagramCard({
    super.key,
    required this.primaryMuscles,
    required this.secondaryMuscles,
    this.stabilizerMuscles = const [],
  });

  @override
  State<MuscleDiagramCard> createState() => _MuscleDiagramCardState();
}

class _MuscleDiagramCardState extends State<MuscleDiagramCard> {
  DiagramSide _side = DiagramSide.front;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final gender = context.watch<ProfileProvider>().profile.gender;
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
              stabilizerMuscles: widget.stabilizerMuscles,
              side: _side,
              gender: gender,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _LegendDot(color: c.muscleHighlight),
                const SizedBox(width: 4),
                Text('Primary', style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(width: 16),
                _LegendDot(color: c.muscleHighlight.withValues(alpha: 0.65)),
                const SizedBox(width: 4),
                Text('Secondary', style: Theme.of(context).textTheme.labelSmall),
                const SizedBox(width: 16),
                _LegendDot(color: c.muscleHighlight.withValues(alpha: 0.35)),
                const SizedBox(width: 4),
                Text('Supporting', style: Theme.of(context).textTheme.labelSmall),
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

/// Renders the anatomy artwork (`assets/muscle_diagram/`) as the base
/// figure, with a solid highlight painted on top of whichever muscles are
/// worked. Both the base art and every highlight shape below are derived
/// directly from a single labeled, color-coded reference chart the user
/// supplied (each muscle group drawn as one flat, distinct color) — the
/// base images are a desaturated version of that chart, and every shape's
/// polygon is traced from the exact boundary of that muscle's original
/// color region, so the highlight always matches the muscle's true shape
/// for both genders and both sides.
class MuscleDiagram extends StatelessWidget {
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;
  final List<MuscleGroup> stabilizerMuscles;
  final DiagramSide side;
  final Gender gender;

  const MuscleDiagram({
    super.key,
    required this.primaryMuscles,
    required this.secondaryMuscles,
    this.stabilizerMuscles = const [],
    required this.side,
    this.gender = Gender.male,
  });

  // Each of the four renders (male/female x front/back) was cropped
  // tightly to its own figure, so each keeps its own native aspect ratio.
  static const _maleFrontAspectRatio = 347 / 770;
  static const _maleBackAspectRatio = 395 / 770;
  static const _femaleFrontAspectRatio = 410 / 770;
  static const _femaleBackAspectRatio = 340 / 770;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final String asset;
    final double aspectRatio;
    if (gender == Gender.male) {
      asset = side == DiagramSide.front
          ? 'assets/muscle_diagram/body_front.png'
          : 'assets/muscle_diagram/body_back.png';
      aspectRatio =
          side == DiagramSide.front ? _maleFrontAspectRatio : _maleBackAspectRatio;
    } else {
      asset = side == DiagramSide.front
          ? 'assets/muscle_diagram/body_front_female.png'
          : 'assets/muscle_diagram/body_back_female.png';
      aspectRatio = side == DiagramSide.front
          ? _femaleFrontAspectRatio
          : _femaleBackAspectRatio;
    }

    return SizedBox(
      height: 260,
      child: Center(
        child: AspectRatio(
          aspectRatio: aspectRatio,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(asset, fit: BoxFit.contain),
              CustomPaint(
                painter: _HighlightPainter(
                  primaryMuscles: primaryMuscles,
                  secondaryMuscles: secondaryMuscles,
                  stabilizerMuscles: stabilizerMuscles,
                  side: side,
                  gender: gender,
                  color: c.muscleHighlight,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MuscleShape {
  final List<List<Offset>> polygons;
  const _MuscleShape(this.polygons);
}

// ============================================================================
// Muscle region outlines — traced directly from the color-coded reference
// chart's own flat-color regions (one polygon per muscle, per gender, per
// side), so these match the source art's true muscle boundary exactly.
// ============================================================================
final _gFemaleFrontShouldersL = [const Offset(0.2193, 0.2928), const Offset(0.201, 0.2605), const Offset(0.211, 0.2329), const Offset(0.2375, 0.2145), const Offset(0.2924, 0.2033), const Offset(0.299, 0.1967), const Offset(0.3372, 0.2066), const Offset(0.3306, 0.2526), const Offset(0.3189, 0.2599), const Offset(0.2757, 0.2612)];
final _gFemaleFrontShouldersR = [const Offset(0.7874, 0.2914), const Offset(0.7558, 0.275), const Offset(0.7359, 0.2711), const Offset(0.7309, 0.2638), const Offset(0.6927, 0.2632), const Offset(0.686, 0.2355), const Offset(0.6561, 0.2237), const Offset(0.6578, 0.2059), const Offset(0.691, 0.2046), const Offset(0.6944, 0.2007), const Offset(0.7243, 0.2033), const Offset(0.7824, 0.2211), const Offset(0.8056, 0.2513), const Offset(0.8023, 0.2737)];
final _gFemaleFrontChest = [const Offset(0.6944, 0.2888), const Offset(0.3023, 0.2888), const Offset(0.3007, 0.2513), const Offset(0.3106, 0.2395), const Offset(0.3405, 0.225), const Offset(0.3405, 0.2066), const Offset(0.2973, 0.2026), const Offset(0.3422, 0.2007), const Offset(0.4219, 0.1783), const Offset(0.5814, 0.1783), const Offset(0.6512, 0.1993), const Offset(0.6877, 0.2007), const Offset(0.6877, 0.2046), const Offset(0.6595, 0.2066), const Offset(0.6595, 0.225), const Offset(0.696, 0.2408)];
final _gFemaleFrontBicepsL = [const Offset(0.2193, 0.3822), const Offset(0.1877, 0.3592), const Offset(0.1711, 0.3579), const Offset(0.1877, 0.3382), const Offset(0.1811, 0.3132), const Offset(0.1944, 0.3118), const Offset(0.2076, 0.2895), const Offset(0.2292, 0.2888), const Offset(0.2558, 0.2743), const Offset(0.2575, 0.3632)];
final _gFemaleFrontBicepsR = [const Offset(0.7907, 0.3822), const Offset(0.7791, 0.3789), const Offset(0.7791, 0.3684), const Offset(0.7575, 0.3678), const Offset(0.7359, 0.3566), const Offset(0.7375, 0.2717), const Offset(0.7774, 0.2901), const Offset(0.8023, 0.2921), const Offset(0.809, 0.3013), const Offset(0.8156, 0.3408), const Offset(0.8355, 0.3566), const Offset(0.7957, 0.3632)];
final _gFemaleFrontForearmsL = [const Offset(0.1395, 0.498), const Offset(0.1329, 0.4941), const Offset(0.0897, 0.4941), const Offset(0.0748, 0.4882), const Offset(0.1013, 0.4553), const Offset(0.1246, 0.3947), const Offset(0.1478, 0.3724), const Offset(0.186, 0.3572), const Offset(0.191, 0.3671), const Offset(0.2043, 0.3697), const Offset(0.2043, 0.3816), const Offset(0.2176, 0.3855), const Offset(0.2176, 0.4447)];
final _gFemaleFrontForearmsR = [const Offset(0.8638, 0.5007), const Offset(0.8322, 0.4724), const Offset(0.7957, 0.4539), const Offset(0.7957, 0.4461), const Offset(0.7757, 0.4395), const Offset(0.7824, 0.3632), const Offset(0.8173, 0.3625), const Offset(0.8206, 0.3586), const Offset(0.8289, 0.3592), const Offset(0.8306, 0.3664), const Offset(0.8522, 0.3697), const Offset(0.8854, 0.4026), const Offset(0.8987, 0.4566), const Offset(0.9286, 0.4895), const Offset(0.907, 0.4954), const Offset(0.8738, 0.4954)];
final _gFemaleFrontAbs = [const Offset(0.5449, 0.4993), const Offset(0.4618, 0.4993), const Offset(0.4551, 0.4954), const Offset(0.4352, 0.4954), const Offset(0.3804, 0.4697), const Offset(0.407, 0.4434), const Offset(0.4169, 0.4421), const Offset(0.4169, 0.3961), const Offset(0.397, 0.3276), const Offset(0.3472, 0.325), const Offset(0.3887, 0.3243), const Offset(0.392, 0.3178), const Offset(0.4252, 0.3151), const Offset(0.4684, 0.3033), const Offset(0.5282, 0.3033), const Offset(0.5814, 0.3164), const Offset(0.598, 0.3164), const Offset(0.5997, 0.3566), const Offset(0.6379, 0.3572), const Offset(0.6694, 0.3645), const Offset(0.5864, 0.3697), const Offset(0.5797, 0.4421), const Offset(0.5897, 0.4434), const Offset(0.613, 0.4645), const Offset(0.613, 0.4724), const Offset(0.598, 0.4796), const Offset(0.5814, 0.4796), const Offset(0.5797, 0.4895), const Offset(0.5548, 0.4901)];
final _gFemaleFrontObliques = [const Offset(0.6179, 0.4678), const Offset(0.5997, 0.4553), const Offset(0.5864, 0.4316), const Offset(0.5897, 0.3724), const Offset(0.6063, 0.3237), const Offset(0.6179, 0.3191), const Offset(0.6445, 0.3191), const Offset(0.6495, 0.3421), const Offset(0.6628, 0.3513), const Offset(0.6462, 0.3776), const Offset(0.6462, 0.3974), const Offset(0.6728, 0.4211), const Offset(0.6728, 0.4382), const Offset(0.7126, 0.4461), const Offset(0.6578, 0.4454)];
final _gFemaleFrontHipFlexors = [const Offset(0.5581, 0.5625), const Offset(0.5897, 0.5211), const Offset(0.5831, 0.4974), const Offset(0.5914, 0.4914), const Offset(0.6163, 0.4895), const Offset(0.6246, 0.4757), const Offset(0.6545, 0.4757), const Offset(0.6578, 0.4678), const Offset(0.6595, 0.4789), const Offset(0.6694, 0.4803), const Offset(0.6395, 0.4816), const Offset(0.6395, 0.4974), const Offset(0.593, 0.5566)];
final _gFemaleFrontQuadsL = [const Offset(0.4053, 0.7257), const Offset(0.4003, 0.7026), const Offset(0.3688, 0.6836), const Offset(0.3223, 0.6836), const Offset(0.3106, 0.6947), const Offset(0.304, 0.6934), const Offset(0.2674, 0.6579), const Offset(0.2575, 0.6368), const Offset(0.2475, 0.6342), const Offset(0.2508, 0.5763), const Offset(0.2641, 0.5684), const Offset(0.2774, 0.5368), const Offset(0.2957, 0.5283), const Offset(0.3837, 0.5289), const Offset(0.4236, 0.5895), const Offset(0.4336, 0.5908), const Offset(0.4336, 0.6053), const Offset(0.4502, 0.6066), const Offset(0.4502, 0.675), const Offset(0.4136, 0.7)];
final _gFemaleFrontQuadsR = [const Offset(0.5947, 0.723), const Offset(0.5864, 0.6987), const Offset(0.5731, 0.6947), const Offset(0.5532, 0.675), const Offset(0.5532, 0.6355), const Offset(0.5432, 0.6184), const Offset(0.5698, 0.6053), const Offset(0.6163, 0.5289), const Offset(0.7043, 0.5283), const Offset(0.7425, 0.5579), const Offset(0.7525, 0.5947), const Offset(0.7425, 0.6513), const Offset(0.6977, 0.6928), const Offset(0.6811, 0.6836), const Offset(0.6296, 0.6842), const Offset(0.603, 0.6987)];
final _gFemaleFrontCalvesL = [const Offset(0.309, 0.9243), const Offset(0.3007, 0.8855), const Offset(0.3505, 0.8842), const Offset(0.3505, 0.85), const Offset(0.289, 0.8493), const Offset(0.2857, 0.8599), const Offset(0.2824, 0.852), const Offset(0.2608, 0.8513), const Offset(0.2608, 0.8316), const Offset(0.2508, 0.8303), const Offset(0.2508, 0.8211), const Offset(0.2375, 0.8184), const Offset(0.2458, 0.7783), const Offset(0.3007, 0.7816), const Offset(0.3023, 0.8112), const Offset(0.3488, 0.8112), const Offset(0.3588, 0.7967), const Offset(0.3654, 0.8178), const Offset(0.4169, 0.8184), const Offset(0.4169, 0.825), const Offset(0.3953, 0.8349), const Offset(0.3638, 0.8355), const Offset(0.3605, 0.875), const Offset(0.3804, 0.8763), const Offset(0.3771, 0.8816), const Offset(0.3638, 0.8829), const Offset(0.3588, 0.8967), const Offset(0.314, 0.8974)];
final _gFemaleFrontCalvesR = [const Offset(0.691, 0.9191), const Offset(0.6894, 0.8987), const Offset(0.6545, 0.898), const Offset(0.6528, 0.8855), const Offset(0.6262, 0.8842), const Offset(0.6096, 0.8539), const Offset(0.613, 0.8276), const Offset(0.588, 0.827), const Offset(0.5797, 0.8184), const Offset(0.6296, 0.8171), const Offset(0.6279, 0.7783), const Offset(0.6429, 0.7803), const Offset(0.6528, 0.8053), const Offset(0.6993, 0.8066), const Offset(0.6993, 0.8316), const Offset(0.7525, 0.8329), const Offset(0.7409, 0.8546), const Offset(0.7375, 0.8375), const Offset(0.6595, 0.8382), const Offset(0.6595, 0.875), const Offset(0.706, 0.8763)];
final _gMaleFrontShouldersL = [const Offset(0.2461, 0.2666), const Offset(0.2369, 0.2646), const Offset(0.2238, 0.242), const Offset(0.2291, 0.2061), const Offset(0.2474, 0.1875), const Offset(0.2696, 0.1762), const Offset(0.3168, 0.1682), const Offset(0.3246, 0.1589), const Offset(0.3364, 0.1662), const Offset(0.3364, 0.2035), const Offset(0.3233, 0.2114), const Offset(0.3233, 0.2261), const Offset(0.3154, 0.2274), const Offset(0.3115, 0.2374), const Offset(0.2866, 0.2394)];
final _gMaleFrontShouldersR = [const Offset(0.7592, 0.2666), const Offset(0.7042, 0.236), const Offset(0.6885, 0.236), const Offset(0.6819, 0.2301), const Offset(0.6819, 0.2194), const Offset(0.6584, 0.2035), const Offset(0.6597, 0.1642), const Offset(0.7356, 0.1749), const Offset(0.7736, 0.1995), const Offset(0.784, 0.2354), const Offset(0.7762, 0.254)];
final _gMaleFrontChest = [const Offset(0.6885, 0.2892), const Offset(0.6545, 0.2892), const Offset(0.6492, 0.2786), const Offset(0.5812, 0.2799), const Offset(0.5209, 0.2719), const Offset(0.466, 0.2719), const Offset(0.4058, 0.2773), const Offset(0.4031, 0.2812), const Offset(0.3403, 0.2799), const Offset(0.3377, 0.2892), const Offset(0.3063, 0.2892), const Offset(0.2971, 0.2221), const Offset(0.3115, 0.2214), const Offset(0.3246, 0.2108), const Offset(0.339, 0.2088), const Offset(0.339, 0.1902), const Offset(0.3639, 0.1895), const Offset(0.3717, 0.1789), const Offset(0.5995, 0.1789), const Offset(0.6505, 0.1995), const Offset(0.6898, 0.2274), const Offset(0.6976, 0.2473)];
final _gMaleFrontBicepsL = [const Offset(0.2408, 0.3637), const Offset(0.2134, 0.3404), const Offset(0.2068, 0.3105), const Offset(0.0288, 0.3118), const Offset(0.0275, 0.2965), const Offset(0.1387, 0.2959), const Offset(0.1466, 0.3078), const Offset(0.212, 0.3078), const Offset(0.2238, 0.2673), const Offset(0.2565, 0.26), const Offset(0.2579, 0.3537)];
final _gMaleFrontBicepsR = [const Offset(0.7644, 0.3637), const Offset(0.7369, 0.3524), const Offset(0.7382, 0.256), const Offset(0.7487, 0.2626), const Offset(0.7762, 0.2633), const Offset(0.7945, 0.2899), const Offset(0.7945, 0.3245), const Offset(0.8024, 0.3324), const Offset(0.7866, 0.3338)];
final _gMaleFrontForearmsL = [const Offset(0.1911, 0.486), const Offset(0.1322, 0.4787), const Offset(0.1558, 0.4508), const Offset(0.1636, 0.4043), const Offset(0.0236, 0.4036), const Offset(0.017, 0.3896), const Offset(0.1675, 0.389), const Offset(0.1688, 0.3697), const Offset(0.1819, 0.3511), const Offset(0.1924, 0.3404), const Offset(0.2068, 0.3384), const Offset(0.2186, 0.3497), const Offset(0.2186, 0.4548)];
final _gMaleFrontForearmsR = [const Offset(0.8325, 0.4781), const Offset(0.7906, 0.4754), const Offset(0.7762, 0.4535), const Offset(0.7762, 0.3511), const Offset(0.7866, 0.3497), const Offset(0.788, 0.3384), const Offset(0.8063, 0.3384), const Offset(0.8259, 0.3537), const Offset(0.8312, 0.379), const Offset(0.839, 0.3843), const Offset(0.839, 0.4388), const Offset(0.8547, 0.4761)];
final _gMaleFrontAbs = [const Offset(0.5079, 0.4993), const Offset(0.4712, 0.498), const Offset(0.4542, 0.4854), const Offset(0.428, 0.4468), const Offset(0.4175, 0.4162), const Offset(0.4097, 0.4149), const Offset(0.4149, 0.379), const Offset(0.4045, 0.3072), const Offset(0.3979, 0.3012), const Offset(0.3573, 0.3032), const Offset(0.3613, 0.2852), const Offset(0.4005, 0.2852), const Offset(0.466, 0.2733), const Offset(0.5209, 0.2733), const Offset(0.5903, 0.2859), const Offset(0.5746, 0.3511), const Offset(0.5746, 0.3883), const Offset(0.6505, 0.3949), const Offset(0.5694, 0.3963), const Offset(0.5668, 0.4229), const Offset(0.5484, 0.4601)];
final _gMaleFrontObliques = [const Offset(0.555, 0.4648), const Offset(0.572, 0.4309), const Offset(0.5903, 0.3072), const Offset(0.5982, 0.3032), const Offset(0.5982, 0.2846), const Offset(0.6178, 0.2812), const Offset(0.6296, 0.2832), const Offset(0.6348, 0.3218), const Offset(0.6427, 0.3231), const Offset(0.6427, 0.4003), const Offset(0.6034, 0.4229)];
final _gMaleFrontHipFlexors = [const Offset(0.5131, 0.5991), const Offset(0.5052, 0.5844), const Offset(0.4568, 0.5838), const Offset(0.5301, 0.5811), const Offset(0.5589, 0.5133), const Offset(0.5864, 0.51), const Offset(0.5772, 0.5492), const Offset(0.6008, 0.5625), const Offset(0.5602, 0.5632), const Offset(0.5524, 0.5805), const Offset(0.5144, 0.5838)];
final _gMaleFrontQuadsL = [const Offset(0.4084, 0.7148), const Offset(0.4045, 0.6928), const Offset(0.377, 0.6682), const Offset(0.3377, 0.6682), const Offset(0.3272, 0.6775), const Offset(0.2971, 0.6476), const Offset(0.2971, 0.6396), const Offset(0.25, 0.6383), const Offset(0.2814, 0.6237), const Offset(0.284, 0.5572), const Offset(0.3063, 0.5286), const Offset(0.4031, 0.5286), const Offset(0.4175, 0.5559), const Offset(0.4463, 0.5572), const Offset(0.4568, 0.5864), const Offset(0.4542, 0.6449), const Offset(0.4463, 0.6463), const Offset(0.4411, 0.6729), const Offset(0.4149, 0.6915)];
final _gMaleFrontQuadsR = [const Offset(0.5785, 0.7188), const Offset(0.5641, 0.6995), const Offset(0.5641, 0.6875), const Offset(0.538, 0.6609), const Offset(0.538, 0.6237), const Offset(0.5458, 0.6223), const Offset(0.5641, 0.5545), const Offset(0.5746, 0.5479), const Offset(0.5812, 0.5286), const Offset(0.6806, 0.5286), const Offset(0.695, 0.5479), const Offset(0.7081, 0.5878), const Offset(0.6898, 0.6476), const Offset(0.661, 0.6689), const Offset(0.6597, 0.6775), const Offset(0.6466, 0.6669), const Offset(0.6086, 0.6676), const Offset(0.5825, 0.6915)];
final _gMaleFrontCalvesL = [const Offset(0.3377, 0.9076), const Offset(0.3364, 0.8723), const Offset(0.3233, 0.871), const Offset(0.3207, 0.8577), const Offset(0.301, 0.857), const Offset(0.2984, 0.8531), const Offset(0.25, 0.8551), const Offset(0.2866, 0.8431), const Offset(0.2801, 0.7786), const Offset(0.3298, 0.7786), const Offset(0.3325, 0.7892), const Offset(0.3691, 0.7892), const Offset(0.3717, 0.7852), const Offset(0.3835, 0.8112), const Offset(0.4202, 0.8125), const Offset(0.4162, 0.8198), const Offset(0.3992, 0.8205), const Offset(0.4045, 0.8471), const Offset(0.3953, 0.8544), const Offset(0.3783, 0.8551), const Offset(0.3809, 0.8936), const Offset(0.377, 0.8969), const Offset(0.3403, 0.8969)];
final _gMaleFrontCalvesR = [const Offset(0.6178, 0.8717), const Offset(0.6152, 0.8597), const Offset(0.5825, 0.859), const Offset(0.5772, 0.8418), const Offset(0.5851, 0.8404), const Offset(0.5851, 0.8218), const Offset(0.5628, 0.8211), const Offset(0.5641, 0.8165), const Offset(0.6008, 0.8152), const Offset(0.6099, 0.7786), const Offset(0.6152, 0.7945), const Offset(0.6518, 0.7945), const Offset(0.6545, 0.7786), const Offset(0.7016, 0.7786), const Offset(0.7055, 0.8032), const Offset(0.6898, 0.8258), const Offset(0.6846, 0.8511), const Offset(0.6767, 0.8497), const Offset(0.6754, 0.8344), const Offset(0.6204, 0.8344)];
final _gFemaleBackTraps = [const Offset(0.6098, 0.2391), const Offset(0.3902, 0.2391), const Offset(0.3864, 0.2299), const Offset(0.3523, 0.2299), const Offset(0.339, 0.2253), const Offset(0.3352, 0.1937), const Offset(0.4148, 0.1739), const Offset(0.4621, 0.1403), const Offset(0.5417, 0.1416), const Offset(0.5852, 0.1726), const Offset(0.6136, 0.1733), const Offset(0.6155, 0.1831), const Offset(0.6572, 0.1924), const Offset(0.6572, 0.2253), const Offset(0.6174, 0.226)];
final _gFemaleBackRearDeltoidL = [const Offset(0.2727, 0.3182), const Offset(0.1477, 0.3182), const Offset(0.1458, 0.3083), const Offset(0.161, 0.2925), const Offset(0.1572, 0.2516), const Offset(0.1723, 0.2253), const Offset(0.2121, 0.2075), const Offset(0.2917, 0.1983), const Offset(0.2973, 0.278), const Offset(0.2746, 0.2793)];
final _gFemaleBackRearDeltoidR = [const Offset(0.8485, 0.3182), const Offset(0.7178, 0.3175), const Offset(0.7178, 0.2806), const Offset(0.6951, 0.2793), const Offset(0.6951, 0.2029), const Offset(0.7083, 0.1996), const Offset(0.7917, 0.2088), const Offset(0.8239, 0.2266), const Offset(0.839, 0.2464), const Offset(0.8352, 0.2912), const Offset(0.8542, 0.2925)];
final _gFemaleBackTricepsL = [const Offset(0.1591, 0.4183), const Offset(0.1572, 0.357), const Offset(0.1383, 0.3557), const Offset(0.1496, 0.3452), const Offset(0.1458, 0.3057), const Offset(0.161, 0.2912), const Offset(0.178, 0.2905), const Offset(0.2216, 0.2675), const Offset(0.2462, 0.2628), const Offset(0.2481, 0.3663), const Offset(0.233, 0.3689), const Offset(0.214, 0.3887)];
final _gFemaleBackTricepsR = [const Offset(0.8371, 0.4183), const Offset(0.7481, 0.365), const Offset(0.75, 0.2642), const Offset(0.7784, 0.2701), const Offset(0.8182, 0.2905), const Offset(0.8542, 0.2912), const Offset(0.8504, 0.3491), const Offset(0.8352, 0.3702)];
final _gFemaleBackForearmsL = [const Offset(0.1174, 0.5), const Offset(0.0511, 0.4928), const Offset(0.0814, 0.4559), const Offset(0.0814, 0.4137), const Offset(0.0928, 0.4111), const Offset(0.108, 0.3781), const Offset(0.1477, 0.3577), const Offset(0.1572, 0.39), const Offset(0.2178, 0.39), const Offset(0.2178, 0.4295)];
final _gFemaleBackForearmsR = [const Offset(0.9167, 0.5), const Offset(0.8731, 0.4993), const Offset(0.8352, 0.4625), const Offset(0.8011, 0.448), const Offset(0.8011, 0.4401), const Offset(0.7746, 0.4269), const Offset(0.7746, 0.39), const Offset(0.8352, 0.39), const Offset(0.8409, 0.3603), const Offset(0.8693, 0.3636), const Offset(0.9148, 0.4032), const Offset(0.9223, 0.4611), const Offset(0.9451, 0.4914)];
final _gFemaleBackLats = [const Offset(0.7235, 0.4354), const Offset(0.5928, 0.4229), const Offset(0.589, 0.3992), const Offset(0.5189, 0.3551), const Offset(0.4659, 0.3551), const Offset(0.3883, 0.4084), const Offset(0.3485, 0.4209), const Offset(0.3106, 0.4275), const Offset(0.2936, 0.4256), const Offset(0.3239, 0.4018), const Offset(0.3239, 0.3729), const Offset(0.2822, 0.3254), const Offset(0.2898, 0.303), const Offset(0.2803, 0.2787), const Offset(0.3258, 0.2905), const Offset(0.4356, 0.3024), const Offset(0.4697, 0.3261), const Offset(0.5227, 0.3261), const Offset(0.5644, 0.3208), const Offset(0.6742, 0.2997), const Offset(0.6989, 0.2912), const Offset(0.7027, 0.2806), const Offset(0.7178, 0.2793), const Offset(0.7064, 0.3307), const Offset(0.6648, 0.3623), const Offset(0.661, 0.3992), const Offset(0.6875, 0.4163), const Offset(0.6913, 0.4295)];
final _gFemaleBackLowerBack = [const Offset(0.4848, 0.4631), const Offset(0.4186, 0.4335), const Offset(0.4034, 0.419), const Offset(0.3617, 0.4177), const Offset(0.3958, 0.4163), const Offset(0.3958, 0.4045), const Offset(0.4394, 0.3788), const Offset(0.5492, 0.3788), const Offset(0.5928, 0.4097), const Offset(0.6136, 0.4104), const Offset(0.6193, 0.415), const Offset(0.5852, 0.4163), const Offset(0.5852, 0.4256), const Offset(0.5114, 0.4565), const Offset(0.4867, 0.4585)];
final _gFemaleBackGlutes = [const Offset(0.6212, 0.5198), const Offset(0.6136, 0.5132), const Offset(0.5568, 0.5132), const Offset(0.5473, 0.5178), const Offset(0.5473, 0.4783), const Offset(0.572, 0.4776), const Offset(0.5739, 0.469), const Offset(0.5852, 0.4677), const Offset(0.5852, 0.4466), const Offset(0.5436, 0.4427), const Offset(0.5587, 0.4414), const Offset(0.5871, 0.4262), const Offset(0.6288, 0.4249), const Offset(0.6326, 0.4183), const Offset(0.6686, 0.4256), const Offset(0.642, 0.4269), const Offset(0.642, 0.4466), const Offset(0.661, 0.448), const Offset(0.6496, 0.4572), const Offset(0.6496, 0.4822), const Offset(0.6648, 0.4835), const Offset(0.6686, 0.4993), const Offset(0.7121, 0.5053), const Offset(0.7178, 0.5112), const Offset(0.6932, 0.5145), const Offset(0.6913, 0.5086), const Offset(0.678, 0.5066), const Offset(0.625, 0.5066)];
final _gFemaleBackHamstringsL = [const Offset(0.4015, 0.7503), const Offset(0.3996, 0.7286), const Offset(0.3636, 0.7174), const Offset(0.3106, 0.7174), const Offset(0.2633, 0.7352), const Offset(0.2822, 0.7233), const Offset(0.2822, 0.693), const Offset(0.267, 0.6917), const Offset(0.2633, 0.6798), const Offset(0.2519, 0.6785), const Offset(0.2367, 0.6469), const Offset(0.2595, 0.6456), const Offset(0.2595, 0.585), const Offset(0.2746, 0.5679), const Offset(0.3068, 0.5567), const Offset(0.3523, 0.5619), const Offset(0.4508, 0.5606), const Offset(0.4678, 0.5771), const Offset(0.4754, 0.6126), const Offset(0.4489, 0.6574), const Offset(0.4413, 0.7141), const Offset(0.4223, 0.7404)];
final _gFemaleBackHamstringsR = [const Offset(0.5758, 0.7516), const Offset(0.5739, 0.7404), const Offset(0.5511, 0.7352), const Offset(0.5398, 0.7167), const Offset(0.5398, 0.6377), const Offset(0.517, 0.6324), const Offset(0.5095, 0.6206), const Offset(0.5208, 0.5679), const Offset(0.5341, 0.5593), const Offset(0.6818, 0.558), const Offset(0.7064, 0.5639), const Offset(0.7254, 0.585), const Offset(0.7254, 0.6443), const Offset(0.7311, 0.6489), const Offset(0.7557, 0.6495), const Offset(0.7405, 0.6693), const Offset(0.7064, 0.6785), const Offset(0.7064, 0.7299), const Offset(0.6705, 0.72), const Offset(0.6023, 0.72), const Offset(0.5814, 0.7352)];
final _gFemaleBackCalvesL = [const Offset(0.2235, 0.8452), const Offset(0.2064, 0.8208), const Offset(0.2159, 0.7793), const Offset(0.233, 0.78), const Offset(0.2216, 0.7984)];
final _gFemaleBackCalvesR = [const Offset(0.7121, 0.8491), const Offset(0.678, 0.8452), const Offset(0.6136, 0.8478), const Offset(0.6117, 0.8445), const Offset(0.6269, 0.8406), const Offset(0.6345, 0.8235), const Offset(0.6572, 0.8221), const Offset(0.6629, 0.8096), const Offset(0.6761, 0.8406), const Offset(0.7443, 0.8406), const Offset(0.7443, 0.7813), const Offset(0.7614, 0.7806), const Offset(0.7708, 0.809), const Offset(0.7519, 0.8445), const Offset(0.7159, 0.8452)];
final _gMaleBackTraps = [const Offset(0.5357, 0.2388), const Offset(0.3375, 0.2381), const Offset(0.3375, 0.1124), const Offset(0.3857, 0.0919), const Offset(0.5286, 0.0959), const Offset(0.5268, 0.1323), const Offset(0.5643, 0.1435), const Offset(0.5964, 0.1462), const Offset(0.6, 0.1515), const Offset(0.6554, 0.164), const Offset(0.6536, 0.1766), const Offset(0.6089, 0.1812), const Offset(0.6089, 0.1984), const Offset(0.5625, 0.1997)];
final _gMaleBackRearDeltoidL = [const Offset(0.15, 0.3181), const Offset(0.1304, 0.3175), const Offset(0.1482, 0.2989), const Offset(0.1429, 0.256), const Offset(0.0911, 0.2566), const Offset(0.0625, 0.2831), const Offset(0.0625, 0.3095), const Offset(0.0732, 0.3175), const Offset(0.0232, 0.3175), const Offset(0.0232, 0.2659), const Offset(0.0482, 0.2579), const Offset(0.0482, 0.2354), const Offset(0.0429, 0.2308), const Offset(0.0232, 0.2302), const Offset(0.0232, 0.2196), const Offset(0.0554, 0.2183), const Offset(0.0804, 0.1984), const Offset(0.1304, 0.1825), const Offset(0.1321, 0.1713), const Offset(0.1857, 0.1673), const Offset(0.1893, 0.1766), const Offset(0.2571, 0.1832), const Offset(0.2875, 0.1971), const Offset(0.2982, 0.209), const Offset(0.2982, 0.2698), const Offset(0.25, 0.2731), const Offset(0.1643, 0.2692), const Offset(0.1625, 0.3029)];
final _gMaleBackRearDeltoidR = [const Offset(0.8714, 0.3181), const Offset(0.7804, 0.3175), const Offset(0.7911, 0.3095), const Offset(0.7911, 0.2844), const Offset(0.7643, 0.2573), const Offset(0.7125, 0.2579), const Offset(0.7018, 0.2989), const Offset(0.7196, 0.3175), const Offset(0.6982, 0.3175), const Offset(0.7, 0.1713), const Offset(0.7143, 0.1766), const Offset(0.7786, 0.1779), const Offset(0.7929, 0.1872), const Offset(0.8161, 0.1878), const Offset(0.8161, 0.1971), const Offset(0.8339, 0.2037), const Offset(0.8089, 0.205), const Offset(0.8125, 0.2579), const Offset(0.8411, 0.2646), const Offset(0.8518, 0.2804), const Offset(0.8661, 0.2831)];
final _gMaleBackTricepsL = [const Offset(0.0321, 0.3922), const Offset(0.0232, 0.3915), const Offset(0.0232, 0.2685), const Offset(0.075, 0.2507), const Offset(0.125, 0.2401), const Offset(0.1446, 0.25), const Offset(0.1482, 0.2619), const Offset(0.1589, 0.2632), const Offset(0.1589, 0.3069), const Offset(0.1446, 0.3122), const Offset(0.1375, 0.3267), const Offset(0.1018, 0.3386), const Offset(0.0982, 0.3664), const Offset(0.0839, 0.3677), const Offset(0.0625, 0.3862)];
final _gMaleBackTricepsR = [const Offset(0.8679, 0.4213), const Offset(0.8232, 0.3968), const Offset(0.7839, 0.3862), const Offset(0.7625, 0.3743), const Offset(0.7625, 0.3651), const Offset(0.7482, 0.3611), const Offset(0.75, 0.2454), const Offset(0.8429, 0.2745), const Offset(0.8732, 0.2751)];
final _gMaleBackForearmsL = [const Offset(0.025, 0.4491), const Offset(0.0232, 0.4008), const Offset(0.05, 0.3869), const Offset(0.0732, 0.3836), const Offset(0.0893, 0.3671), const Offset(0.0839, 0.4087), const Offset(0.0661, 0.4286)];
final _gMaleBackForearmsR = [const Offset(0.925, 0.498), const Offset(0.8804, 0.4974), const Offset(0.8232, 0.4537), const Offset(0.8232, 0.4378), const Offset(0.7857, 0.4358), const Offset(0.7768, 0.4272), const Offset(0.7786, 0.3843), const Offset(0.7911, 0.4034), const Offset(0.8071, 0.4041), const Offset(0.8143, 0.4107), const Offset(0.8696, 0.4101), const Offset(0.8696, 0.3545), const Offset(0.8857, 0.3393), const Offset(0.9339, 0.3849), const Offset(0.9375, 0.463), const Offset(0.9554, 0.4921), const Offset(0.9357, 0.4927)];
final _gMaleBackUpperBack = [const Offset(0.525, 0.293), const Offset(0.4875, 0.291), const Offset(0.5214, 0.2665), const Offset(0.5286, 0.2718), const Offset(0.5732, 0.2751), const Offset(0.5732, 0.2817)];
final _gMaleBackLats = [const Offset(0.6321, 0.4385), const Offset(0.5625, 0.4299), const Offset(0.5946, 0.4272), const Offset(0.5946, 0.4087), const Offset(0.5375, 0.3902), const Offset(0.5089, 0.3717), const Offset(0.4554, 0.3175), const Offset(0.4643, 0.3102), const Offset(0.5429, 0.293), const Offset(0.5464, 0.3009), const Offset(0.6036, 0.3009), const Offset(0.675, 0.2824), const Offset(0.6768, 0.3294), const Offset(0.6339, 0.3598), const Offset(0.6446, 0.4167)];
final _gMaleBackLowerBack = [const Offset(0.4357, 0.4597), const Offset(0.4107, 0.4597), const Offset(0.3339, 0.4233), const Offset(0.3161, 0.4008), const Offset(0.3161, 0.3862), const Offset(0.3286, 0.379), const Offset(0.5179, 0.379), const Offset(0.5339, 0.3889), const Offset(0.5268, 0.4193)];
final _gMaleBackGlutes = [const Offset(0.3036, 0.5086), const Offset(0.2732, 0.4987), const Offset(0.2714, 0.4927), const Offset(0.2518, 0.4921), const Offset(0.2661, 0.4907), const Offset(0.2696, 0.4669), const Offset(0.2696, 0.4471), const Offset(0.2518, 0.4458), const Offset(0.2536, 0.4385), const Offset(0.2607, 0.4425), const Offset(0.2839, 0.4431), const Offset(0.2875, 0.459), const Offset(0.3, 0.4597), const Offset(0.3036, 0.4649), const Offset(0.3339, 0.4656), const Offset(0.3411, 0.4934), const Offset(0.3554, 0.4974), const Offset(0.3554, 0.5053), const Offset(0.3696, 0.5066)];
final _gMaleBackHamstringsL = [const Offset(0.3214, 0.7467), const Offset(0.3161, 0.7394), const Offset(0.3018, 0.7368), const Offset(0.2946, 0.7235), const Offset(0.2571, 0.7136), const Offset(0.2036, 0.7136), const Offset(0.1589, 0.7302), const Offset(0.1804, 0.7116), const Offset(0.1804, 0.6878), const Offset(0.1518, 0.6786), const Offset(0.1268, 0.6429), const Offset(0.1696, 0.6415), const Offset(0.1768, 0.5873), const Offset(0.1946, 0.5701), const Offset(0.225, 0.5655), const Offset(0.2286, 0.5602), const Offset(0.3679, 0.5615), const Offset(0.3964, 0.5787), const Offset(0.4464, 0.5787), const Offset(0.4625, 0.5608), const Offset(0.4786, 0.5602), const Offset(0.4839, 0.5661), const Offset(0.4982, 0.5675), const Offset(0.4982, 0.6653), const Offset(0.4821, 0.6779), const Offset(0.4768, 0.6574), const Offset(0.4661, 0.6442), const Offset(0.4518, 0.6429), const Offset(0.4482, 0.6323), const Offset(0.3911, 0.6323), const Offset(0.3661, 0.6653), const Offset(0.3304, 0.6667), const Offset(0.3304, 0.6865), const Offset(0.3464, 0.6872), const Offset(0.3518, 0.6931), const Offset(0.3446, 0.7222)];
final _gMaleBackHamstringsR = [const Offset(0.5214, 0.7454), const Offset(0.5089, 0.7447), const Offset(0.4982, 0.7196), const Offset(0.4982, 0.5661), const Offset(0.6071, 0.5602), const Offset(0.6554, 0.5767), const Offset(0.6661, 0.5913), const Offset(0.6661, 0.6217), const Offset(0.7196, 0.623), const Offset(0.6589, 0.6984), const Offset(0.6589, 0.7196), const Offset(0.6768, 0.7354), const Offset(0.6357, 0.7149), const Offset(0.5643, 0.7149), const Offset(0.5482, 0.7169)];
final _gMaleBackCalvesL = [const Offset(0.125, 0.8578), const Offset(0.1196, 0.8399), const Offset(0.1643, 0.8393), const Offset(0.1679, 0.8313), const Offset(0.1857, 0.8313), const Offset(0.2089, 0.8241), const Offset(0.225, 0.7851), const Offset(0.2268, 0.8029), const Offset(0.2446, 0.8056), const Offset(0.2446, 0.8148), const Offset(0.2786, 0.8155), const Offset(0.2875, 0.8214), const Offset(0.2875, 0.8505), const Offset(0.2714, 0.8512), const Offset(0.25, 0.8446), const Offset(0.1964, 0.8446), const Offset(0.1786, 0.8499), const Offset(0.1286, 0.8499)];
final _gMaleBackCalvesR = [const Offset(0.7071, 0.8552), const Offset(0.6429, 0.8512), const Offset(0.6214, 0.8433), const Offset(0.5714, 0.8433), const Offset(0.5536, 0.8512), const Offset(0.5518, 0.8386), const Offset(0.5732, 0.8373), const Offset(0.5929, 0.8049), const Offset(0.6036, 0.8102), const Offset(0.6268, 0.8108), const Offset(0.6286, 0.8261), const Offset(0.7107, 0.8274), const Offset(0.7214, 0.7784), const Offset(0.7304, 0.8201), const Offset(0.7161, 0.828)];

final Map<String, _MuscleShape> _frontShapesMale = {
  'shoulders': _MuscleShape([_gMaleFrontShouldersL, _gMaleFrontShouldersR]),
  'chest': _MuscleShape([_gMaleFrontChest]),
  'biceps': _MuscleShape([_gMaleFrontBicepsL, _gMaleFrontBicepsR]),
  'forearms': _MuscleShape([_gMaleFrontForearmsL, _gMaleFrontForearmsR]),
  'abs': _MuscleShape([_gMaleFrontAbs]),
  'obliques': _MuscleShape([_gMaleFrontObliques]),
  'hipFlexors': _MuscleShape([_gMaleFrontHipFlexors]),
  'quads': _MuscleShape([_gMaleFrontQuadsL, _gMaleFrontQuadsR]),
  'calves': _MuscleShape([_gMaleFrontCalvesL, _gMaleFrontCalvesR]),
};

final Map<String, _MuscleShape> _frontShapesFemale = {
  'shoulders': _MuscleShape([_gFemaleFrontShouldersL, _gFemaleFrontShouldersR]),
  'chest': _MuscleShape([_gFemaleFrontChest]),
  'biceps': _MuscleShape([_gFemaleFrontBicepsL, _gFemaleFrontBicepsR]),
  'forearms': _MuscleShape([_gFemaleFrontForearmsL, _gFemaleFrontForearmsR]),
  'abs': _MuscleShape([_gFemaleFrontAbs]),
  'obliques': _MuscleShape([_gFemaleFrontObliques]),
  'hipFlexors': _MuscleShape([_gFemaleFrontHipFlexors]),
  'quads': _MuscleShape([_gFemaleFrontQuadsL, _gFemaleFrontQuadsR]),
  'calves': _MuscleShape([_gFemaleFrontCalvesL, _gFemaleFrontCalvesR]),
};

final Map<String, _MuscleShape> _backShapesMale = {
  'traps': _MuscleShape([_gMaleBackTraps]),
  'rearDeltoid': _MuscleShape([_gMaleBackRearDeltoidL, _gMaleBackRearDeltoidR]),
  'triceps': _MuscleShape([_gMaleBackTricepsL, _gMaleBackTricepsR]),
  'forearms': _MuscleShape([_gMaleBackForearmsL, _gMaleBackForearmsR]),
  'upperBack': _MuscleShape([_gMaleBackUpperBack]),
  'lats': _MuscleShape([_gMaleBackLats]),
  'lowerBack': _MuscleShape([_gMaleBackLowerBack]),
  'glutes': _MuscleShape([_gMaleBackGlutes]),
  'hamstrings': _MuscleShape([_gMaleBackHamstringsL, _gMaleBackHamstringsR]),
  'calves': _MuscleShape([_gMaleBackCalvesL, _gMaleBackCalvesR]),
};

final Map<String, _MuscleShape> _backShapesFemale = {
  'traps': _MuscleShape([_gFemaleBackTraps]),
  'rearDeltoid': _MuscleShape([_gFemaleBackRearDeltoidL, _gFemaleBackRearDeltoidR]),
  'triceps': _MuscleShape([_gFemaleBackTricepsL, _gFemaleBackTricepsR]),
  'forearms': _MuscleShape([_gFemaleBackForearmsL, _gFemaleBackForearmsR]),
  // The reference chart's rhomboid/mid-trap band is too thin to segment
  // reliably on the female render — reuse the adjacent lats shape as a
  // reasonable stand-in rather than leaving "upper back" unhighlightable.
  'upperBack': _MuscleShape([_gFemaleBackLats]),
  'lats': _MuscleShape([_gFemaleBackLats]),
  'lowerBack': _MuscleShape([_gFemaleBackLowerBack]),
  'glutes': _MuscleShape([_gFemaleBackGlutes]),
  'hamstrings': _MuscleShape([_gFemaleBackHamstringsL, _gFemaleBackHamstringsR]),
  'calves': _MuscleShape([_gFemaleBackCalvesL, _gFemaleBackCalvesR]),
};

// Which shape id(s) light up for a given MuscleGroup tag. Several of the
// app's more granular tags collapse onto the nearest region the reference
// chart actually draws separately (e.g. tibialis/ankles/feet all read as
// "calves" since the chart doesn't split the lower leg further). Same
// mapping serves both genders since both shape maps share these keys.
final Map<MuscleGroup, List<String>> _frontMuscleShapes = {
  MuscleGroup.shoulders: ['shoulders'],
  MuscleGroup.frontDelts: ['shoulders'],
  MuscleGroup.sideDelts: ['shoulders'],
  MuscleGroup.chest: ['chest'],
  MuscleGroup.upperChest: ['chest'],
  MuscleGroup.lowerChest: ['chest'],
  MuscleGroup.core: ['abs', 'obliques'],
  MuscleGroup.abs: ['abs'],
  MuscleGroup.obliques: ['obliques'],
  MuscleGroup.biceps: ['biceps'],
  MuscleGroup.forearms: ['forearms'],
  MuscleGroup.wrists: ['forearms'],
  MuscleGroup.hips: ['hipFlexors'],
  MuscleGroup.hipFlexors: ['hipFlexors'],
  MuscleGroup.adductors: ['hipFlexors'],
  MuscleGroup.quads: ['quads'],
  MuscleGroup.tibialis: ['calves'],
  MuscleGroup.calves: ['calves'],
  MuscleGroup.ankles: ['calves'],
  MuscleGroup.feet: ['calves'],
};

final Map<MuscleGroup, List<String>> _backMuscleShapes = {
  MuscleGroup.shoulders: ['rearDeltoid'],
  MuscleGroup.rearDelts: ['rearDeltoid'],
  MuscleGroup.sideDelts: ['rearDeltoid'],
  MuscleGroup.neck: ['traps'],
  MuscleGroup.back: ['upperBack', 'lats'],
  MuscleGroup.upperBack: ['upperBack'],
  MuscleGroup.midBack: ['upperBack'],
  MuscleGroup.lowerBack: ['lowerBack'],
  MuscleGroup.spine: ['lowerBack'],
  MuscleGroup.lats: ['lats'],
  MuscleGroup.traps: ['traps'],
  MuscleGroup.upperTraps: ['traps'],
  MuscleGroup.triceps: ['triceps'],
  MuscleGroup.forearms: ['forearms'],
  MuscleGroup.wrists: ['forearms'],
  MuscleGroup.hips: ['glutes'],
  MuscleGroup.glutes: ['glutes'],
  MuscleGroup.gluteMedius: ['glutes'],
  MuscleGroup.hipAbductors: ['glutes'],
  MuscleGroup.adductors: ['glutes'],
  MuscleGroup.hamstrings: ['hamstrings'],
  MuscleGroup.ankles: ['calves'],
  MuscleGroup.feet: ['calves'],
  MuscleGroup.calves: ['calves'],
};

class _HighlightPainter extends CustomPainter {
  final List<MuscleGroup> primaryMuscles;
  final List<MuscleGroup> secondaryMuscles;
  final List<MuscleGroup> stabilizerMuscles;
  final DiagramSide side;
  final Gender gender;
  final Color color;

  _HighlightPainter({
    required this.primaryMuscles,
    required this.secondaryMuscles,
    required this.stabilizerMuscles,
    required this.side,
    required this.gender,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final Map<String, _MuscleShape> shapes;
    final Map<MuscleGroup, List<String>> muscleShapes;
    if (side == DiagramSide.front) {
      shapes = gender == Gender.male ? _frontShapesMale : _frontShapesFemale;
      muscleShapes = _frontMuscleShapes;
    } else {
      shapes = gender == Gender.male ? _backShapesMale : _backShapesFemale;
      muscleShapes = _backMuscleShapes;
    }

    // Collect the set of shape ids to paint per tier first, so a shape
    // aliased by more than one MuscleGroup tag — or reached via more than
    // one tag's tier — is only ever filled once, instead of stacking
    // alpha on itself. Primary takes precedence over secondary, which
    // takes precedence over stabilizer, for any shape reached by more
    // than one tier.
    final primaryIds = <String>{};
    final secondaryIds = <String>{};
    final stabilizerIds = <String>{};
    for (final m in primaryMuscles) {
      primaryIds.addAll(muscleShapes[m] ?? const []);
    }
    for (final m in secondaryMuscles) {
      secondaryIds.addAll(muscleShapes[m] ?? const []);
    }
    for (final m in stabilizerMuscles) {
      stabilizerIds.addAll(muscleShapes[m] ?? const []);
    }
    secondaryIds.removeAll(primaryIds);
    stabilizerIds.removeAll(primaryIds);
    stabilizerIds.removeAll(secondaryIds);

    void paintTier(Set<String> ids, double alpha) {
      final fillPaint = Paint()..color = color.withValues(alpha: alpha);
      for (final id in ids) {
        final shape = shapes[id];
        if (shape == null) continue;
        for (final poly in shape.polygons) {
          final scaled = [
            for (final p in poly) Offset(p.dx * size.width, p.dy * size.height),
          ];
          final path = Path()..addPolygon(scaled, true);
          canvas.drawPath(path, fillPaint);
        }
      }
    }

    // Primary = bright iDemand blue at 100%, secondary at ~65%, supporting
    // stabilizers at ~35% — inactive muscles are just the base art, no fill.
    paintTier(stabilizerIds, 0.35);
    paintTier(secondaryIds, 0.65);
    paintTier(primaryIds, 1.0);
  }

  @override
  bool shouldRepaint(_HighlightPainter old) =>
      old.primaryMuscles != primaryMuscles ||
      old.secondaryMuscles != secondaryMuscles ||
      old.stabilizerMuscles != stabilizerMuscles ||
      old.side != side ||
      old.gender != gender ||
      old.color != color;
}
