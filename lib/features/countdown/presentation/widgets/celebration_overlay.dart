import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../data/models/countdown/countdown_enums.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/widgets/animated_background/snowfall_layer.dart';

/// Full-screen Dec 25 celebration state: gold "confetti" snow (the existing
/// snowfall particle system recolored gold/white and set to heavy density
/// doubles as confetti, so this needs no separate particle system) plus a
/// "Merry Christmas!" headline. Shown in place of the normal countdown
/// digits for the entire day; the app returns to a fresh countdown to next
/// year automatically once [CountdownStatus.isCelebrationDay] goes false.
class CelebrationOverlay extends StatelessWidget {
  const CelebrationOverlay({super.key, this.reduceMotion = false});

  final bool reduceMotion;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        SnowfallLayer(
          density: SnowDensity.heavy,
          reduceMotion: reduceMotion,
          color: AppColors.warmGold,
        ),
        Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🎅🎁✨', style: TextStyle(fontSize: 48)),
                const SizedBox(height: 16),
                Text(
                  l10n.merryChristmas,
                  textAlign: TextAlign.center,
                  style: AppTextTheme.accentLockup(AppColors.warmGold, size: 48),
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.merryChristmasSubtitle,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: AppColors.snowWhite.withValues(alpha: 0.9)),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
