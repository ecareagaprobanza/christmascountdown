import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';

/// Headline card above the tree: a big "days until Christmas" readout plus
/// a line calling out today's open door — the same at-a-glance pairing
/// competitor advent-calendar widgets lead with.
class AdventHeaderCard extends StatelessWidget {
  const AdventHeaderCard({super.key, required this.daysUntilChristmas, required this.todayDoorNumber, required this.isCelebrationDay});

  final int daysUntilChristmas;
  final int? todayDoorNumber;
  final bool isCelebrationDay;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final String subtitle;
    if (isCelebrationDay) {
      subtitle = l10n.merryChristmas;
    } else if (todayDoorNumber != null) {
      subtitle = l10n.adventTreeDoorOpenToday(todayDoorNumber!);
    } else {
      subtitle = l10n.adventOpensDec1;
    }

    return GlassPanel(
      borderRadius: 24,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
      child: Row(
        children: [
          Text('$daysUntilChristmas', style: AppTextTheme.countdownDigits(AppColors.snowWhite, size: 52)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.adventTreeDaysUntilChristmas(daysUntilChristmas),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(color: AppColors.warmGold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
