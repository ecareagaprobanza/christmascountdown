import 'package:flutter/material.dart';

import 'app_fonts.dart';

/// Builds the two text themes (on-dark, since every screen sits on the
/// night-sky gradient background) split by role: [display] for anything
/// festive/branded, [body] for legible copy.
abstract final class AppTextTheme {
  static TextTheme textTheme({required Color onBackground}) {
    final base = TextTheme(
      displayLarge: _display(64, FontWeight.w700, onBackground),
      displayMedium: _display(48, FontWeight.w700, onBackground),
      displaySmall: _display(36, FontWeight.w600, onBackground),
      headlineLarge: _display(32, FontWeight.w600, onBackground),
      headlineMedium: _display(28, FontWeight.w600, onBackground),
      headlineSmall: _display(24, FontWeight.w600, onBackground),
      titleLarge: _display(22, FontWeight.w600, onBackground),
      titleMedium: _body(16, FontWeight.w600, onBackground),
      titleSmall: _body(14, FontWeight.w600, onBackground),
      bodyLarge: _body(16, FontWeight.w400, onBackground),
      bodyMedium: _body(14, FontWeight.w400, onBackground),
      bodySmall: _body(12, FontWeight.w400, onBackground.withValues(alpha: 0.75)),
      labelLarge: _body(14, FontWeight.w600, onBackground),
      labelMedium: _body(12, FontWeight.w600, onBackground),
      labelSmall: _body(11, FontWeight.w600, onBackground.withValues(alpha: 0.75)),
    );
    return base;
  }

  /// The huge D/H/M/S countdown digits get their own style since they're
  /// larger than anything in the standard TextTheme scale and use tabular
  /// figures so the digits don't jitter horizontally as they tick.
  static TextStyle countdownDigits(Color color, {double size = 56}) {
    return TextStyle(
      fontFamily: AppFonts.display,
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.0,
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static TextStyle accentLockup(Color color, {double size = 34}) {
    return TextStyle(
      fontFamily: AppFonts.accent,
      fontSize: size,
      fontWeight: FontWeight.w700,
      color: color,
      height: 1.1,
    );
  }

  static TextStyle _display(double size, FontWeight weight, Color color) {
    return TextStyle(
      fontFamily: AppFonts.display,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.15,
    );
  }

  static TextStyle _body(double size, FontWeight weight, Color color) {
    return TextStyle(
      fontFamily: AppFonts.body,
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.4,
    );
  }
}
