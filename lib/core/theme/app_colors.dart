import 'package:flutter/material.dart';

/// Christmas Countdown 2026 brand palette.
///
/// Kept as raw [Color] constants (not a ColorScheme) so both the Material 3
/// Expressive (Android) and Liquid Glass (iOS) theme builders can derive
/// their own scheme from the same source values.
abstract final class AppColors {
  static const Color christmasRed = Color(0xFFC41E3A);
  static const Color pineGreen = Color(0xFF0B4F3E);
  static const Color warmGold = Color(0xFFD4AF37);

  /// A brighter, more saturated green than [pineGreen] — legible as a
  /// countdown-digit accent color on the dark night-sky background, where
  /// pineGreen's low luminance reads as nearly invisible text.
  static const Color hollyGreen = Color(0xFF3FA34D);
  static const Color snowWhite = Color(0xFFFFFFFF);
  static const Color nightBlue = Color(0xFF0A1128);

  /// Night-sky gradient used as the base background of every main screen:
  /// navy -> violet -> a hint of gold near the horizon.
  static const List<Color> nightSkyGradient = [
    Color(0xFF0A1128),
    Color(0xFF1B1140),
    Color(0xFF2E1A47),
    Color(0xFF3D2350),
  ];

  static const Color skyHorizonGold = Color(0xFF6B4A2A);

  static const Color glassTintLight = Color(0x33FFFFFF);
  static const Color glassTintDark = Color(0x1AFFFFFF);
  static const Color glassBorder = Color(0x40FFFFFF);

  /// Genuinely dark, near-opaque frosted-glass fill (nightBlue baked at ~88%
  /// alpha) for surfaces that must read as solid dark glass — the bottom nav
  /// bar and mini-player. Distinct from [glassTintDark] (a subtle *light*
  /// tint meant to be used at its own low baked-in alpha, not restyled with
  /// `withValues(alpha:)`, which replaces rather than multiplies it).
  static const Color glassFillDark = Color(0xE00A1128);

  static const Color frostBlue = Color(0xFFBFD7EA);
  static const Color emberOrange = Color(0xFFE86A33);

  static const Color success = pineGreen;
  static const Color danger = christmasRed;

  /// Silhouette layer (pine trees / distant houses) at the bottom of screens.
  static const Color silhouette = Color(0xFF060B1E);
  static const Color windowLightWarm = Color(0xFFFFC978);
}
