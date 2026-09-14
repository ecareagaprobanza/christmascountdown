import 'package:flutter/cupertino.dart' show CupertinoPageTransitionsBuilder;
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_fonts.dart';
import 'app_text_theme.dart';

/// The app always renders on the night-sky gradient background (see
/// [AppColors.nightSkyGradient]) regardless of the device's system light/
/// dark setting — that's a deliberate design decision from the megaprompt
/// spec ("never a flat solid dark gray/navy... animated Christmas
/// postcard"), not an oversight. There is one ThemeData, tuned for
/// Material 3 Expressive on Android; iOS screens layer Liquid-Glass-style
/// frosted panels (see shared/widgets/glass) on top of the same palette
/// rather than using a second ThemeData.
abstract final class AppTheme {
  static ThemeData christmas() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.christmasRed,
      brightness: Brightness.dark,
      primary: AppColors.christmasRed,
      secondary: AppColors.warmGold,
      tertiary: AppColors.pineGreen,
      surface: AppColors.nightBlue,
      onSurface: AppColors.snowWhite,
    );

    final textTheme = AppTextTheme.textTheme(onBackground: AppColors.snowWhite);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.nightBlue,
      canvasColor: Colors.transparent,
      fontFamily: AppFonts.body,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: AppColors.snowWhite,
        titleTextStyle: textTheme.titleLarge,
        centerTitle: true,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppColors.nightBlue,
        indicatorColor: AppColors.warmGold.withValues(alpha: 0.22),
        elevation: 0,
        iconTheme: WidgetStateProperty.resolveWith(
          (states) => IconThemeData(
            color: states.contains(WidgetState.selected)
                ? AppColors.warmGold
                : AppColors.snowWhite.withValues(alpha: 0.65),
            size: 24,
          ),
        ),
        labelTextStyle: WidgetStateProperty.resolveWith(
          (states) => textTheme.labelSmall?.copyWith(
            color: states.contains(WidgetState.selected)
                ? AppColors.warmGold
                : AppColors.snowWhite.withValues(alpha: 0.65),
          ),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.glassTintDark,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AppColors.glassBorder),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.christmasRed,
          foregroundColor: AppColors.snowWhite,
          textStyle: textTheme.labelLarge,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: AppColors.warmGold,
          textStyle: textTheme.labelLarge,
        ),
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: AppColors.warmGold,
        thumbColor: AppColors.warmGold,
        inactiveTrackColor: AppColors.glassTintDark,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: const WidgetStatePropertyAll(AppColors.snowWhite),
        trackColor: WidgetStateProperty.resolveWith(
          (states) => states.contains(WidgetState.selected)
              ? AppColors.pineGreen
              : AppColors.glassTintDark,
        ),
      ),
      dividerTheme: const DividerThemeData(color: AppColors.glassBorder, space: 1),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
