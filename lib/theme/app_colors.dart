import 'package:flutter/material.dart';

/// Semantic color palette for the app, exposed as a [ThemeExtension] so
/// widgets resolve colors through the active theme.
///
/// Two palettes exist:
///  - [cream]: light neutral gray/cream with orange accents (soft edges)
///  - [royal]: black/navy background, royal blue accents, white text
class AppColors extends ThemeExtension<AppColors> {
  /// Scaffold background.
  final Color bg;

  /// Card / dialog surfaces.
  final Color card;

  /// Inset fills (progress track, chips, input fills).
  final Color fill;

  /// Slightly deeper fill variant.
  final Color fillDeep;

  /// Hairline borders.
  final Color border;

  /// Stronger borders.
  final Color borderStrong;

  /// Primary text / icons.
  final Color ink;

  /// Secondary text.
  final Color muted;

  /// Tertiary text / placeholders.
  final Color faint;

  /// Buttons, selected chips, timers — the "dark" accent.
  final Color accent;

  /// Text/icons rendered on [accent].
  final Color onAccent;

  /// Data emphasis: chart line, deltas, Log buttons, range pills.
  final Color data;

  /// Warm progress color (under-target bars, chart glow).
  final Color warm;

  /// In-zone / success.
  final Color green;

  /// Card outline (transparent in cream, blue in royal).
  final Color cardOutline;

  /// Muscle-diagram highlight color — fixed "iDemand Blue" brand color
  /// regardless of theme, so highlighted muscles read the same in both
  /// palettes instead of shifting with the accent. The diagram's
  /// primary/secondary/stabilizer tiers are this one color at decreasing
  /// opacity (100%/65%/35%), not three separate hues.
  final Color muscleHighlight;

  const AppColors({
    required this.bg,
    required this.card,
    required this.fill,
    required this.fillDeep,
    required this.border,
    required this.borderStrong,
    required this.ink,
    required this.muted,
    required this.faint,
    required this.accent,
    required this.onAccent,
    required this.data,
    required this.warm,
    required this.green,
    required this.cardOutline,
    this.muscleHighlight = const Color(0xFF007AFF),
  });

  static const cream = AppColors(
    bg: Color(0xFFF7F5F2),
    card: Colors.white,
    fill: Color(0xFFEDEAE5),
    fillDeep: Color(0xFFE0DCD6),
    border: Color(0xFFDDDAD6),
    borderStrong: Color(0xFFCCC8C2),
    ink: Color(0xFF2C2C2C),
    muted: Color(0xFF6B6B6B),
    faint: Color(0xFF9E9E9E),
    accent: Color(0xFF1A1A1A),
    onAccent: Colors.white,
    data: Color(0xFFE8702A),
    warm: Color(0xFFE8702A),
    green: Color(0xFF4C8C4A),
    cardOutline: Colors.transparent,
  );

  // Brand spec: Matte Black #0B0F14, Dark Gray #161B22, Electric Blue
  // #1E90FF, Sky Blue #4DB8FF, White #FFFFFF, Light Gray #B0B7C3.
  static const royal = AppColors(
    bg: Color(0xFF0B0F14),
    card: Color(0xFF161B22),
    fill: Color(0xFF1C222B),
    fillDeep: Color(0xFF232A35),
    border: Color(0xFF222933),
    borderStrong: Color(0xFF323B49),
    ink: Color(0xFFFFFFFF),
    muted: Color(0xFFB0B7C3),
    faint: Color(0xFF7C8597),
    accent: Color(0xFF1E90FF),
    onAccent: Colors.white,
    data: Color(0xFF4DB8FF),
    warm: Color(0xFF4DB8FF),
    green: Color(0xFF4ADE80),
    cardOutline: Colors.transparent,
  );

  @override
  AppColors copyWith({Color? bg}) => this;

  @override
  AppColors lerp(AppColors? other, double t) => t < 0.5 ? this : (other ?? this);
}

extension AppColorsContext on BuildContext {
  AppColors get colors => Theme.of(this).extension<AppColors>()!;
}
