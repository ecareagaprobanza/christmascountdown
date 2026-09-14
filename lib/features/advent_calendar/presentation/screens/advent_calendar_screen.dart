import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/ads/banner_ad_widget.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../application/advent_providers.dart';
import '../../../countdown/application/countdown_providers.dart';
import '../widgets/advent_header_card.dart';
import '../widgets/advent_tree.dart';

class AdventCalendarScreen extends ConsumerWidget {
  const AdventCalendarScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progress = ref.watch(adventProgressProvider);
    final today = ref.watch(todayDoorNumberProvider);
    final prefs = ref.watch(countdownPreferencesProvider);
    final status = ref.watch(countdownStatusProvider);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(l10n.adventCalendarTitle)),
      body: BannerAdScaffold(
        showAd: false,
        child: ChristmasBackground(
          snowDensity: prefs.snowDensity,
          reduceMotion: prefs.reduceMotion,
          scene: prefs.backgroundScene,
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 60, 20, 32),
              child: Column(
                children: [
                  AdventHeaderCard(
                    daysUntilChristmas: status.days,
                    todayDoorNumber: today,
                    isCelebrationDay: status.isCelebrationDay,
                  ),
                  const SizedBox(height: 28),
                  AdventTree(
                    progress: progress,
                    todayDoorNumber: today,
                    reduceMotion: prefs.reduceMotion,
                    onTapDoor: (day) => context.push('/advent/$day'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
