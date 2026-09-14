import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../data/models/countdown/countdown_enums.dart';
import '../../../../data/models/countdown/countdown_preferences.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/ads/banner_ad_widget.dart';
import '../../../../shared/services/share/share_image_service.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../application/countdown_providers.dart';
import '../../data/christmas_facts.dart';
import '../../domain/countdown_status.dart';
import '../widgets/celebration_overlay.dart';
import '../widgets/countdown_display.dart';
import '../widgets/festive_fact_card.dart';

class MainCountdownScreen extends ConsumerWidget {
  const MainCountdownScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(countdownStatusProvider);
    final prefs = ref.watch(countdownPreferencesProvider);
    final accent = _accentFor(prefs.colorTheme);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BannerAdScaffold(
        showAd: false,
        child: ChristmasBackground(
          snowDensity: prefs.snowDensity,
          reduceMotion: prefs.reduceMotion,
          scene: prefs.backgroundScene,
          child: SafeArea(
            child: status.isCelebrationDay
                ? CelebrationOverlay(reduceMotion: prefs.reduceMotion)
                : _CountdownContent(status: status, prefs: prefs, accent: accent),
          ),
        ),
      ),
    );
  }

  Color _accentFor(CountdownColorTheme theme) {
    switch (theme) {
      case CountdownColorTheme.classicRedGreen:
        return AppColors.hollyGreen;
      case CountdownColorTheme.goldWinter:
        return AppColors.warmGold;
      case CountdownColorTheme.iceBlue:
        return AppColors.frostBlue;
      case CountdownColorTheme.candyCane:
        return AppColors.christmasRed;
    }
  }
}

class _CountdownContent extends ConsumerStatefulWidget {
  const _CountdownContent({required this.status, required this.prefs, required this.accent});

  final CountdownStatus status;
  final CountdownPreferences prefs;
  final Color accent;

  @override
  ConsumerState<_CountdownContent> createState() => _CountdownContentState();
}

class _CountdownContentState extends ConsumerState<_CountdownContent> {
  // Stable across rebuilds (unlike a key created inline in build()) so
  // ShareImageService can reliably find this RenderRepaintBoundary.
  final GlobalKey _shareBoundaryKey = GlobalKey();

  Future<void> _share(AppLocalizations l10n) async {
    final label = widget.prefs.target == CountdownTarget.christmasEve ? l10n.christmasEve : l10n.christmasDay;
    final base = l10n.countdownShareText(widget.status.days, label);
    // No App Store listing yet, so the "try it yourself" link only makes
    // sense on Android for now — see AppConstants.playStoreUrl.
    final text = Platform.isAndroid ? '$base\n\n${l10n.shareDownloadCta(AppConstants.playStoreUrl())}' : base;
    await ShareImageService.captureAndShare(
      boundaryKey: _shareBoundaryKey,
      shareText: text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isAdventSeason = AppConstants.isAdventSeason(now);
    final l10n = AppLocalizations.of(context);

    return Column(
      children: [
        // Fixed header — deliberately outside the scroll view below so the
        // title/share/widgets/settings row stays put while the rest of the
        // screen scrolls, instead of riding away with it.
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.appTitle, style: AppTextTheme.accentLockup(AppColors.snowWhite, size: 20)),
              Row(
                children: [
                  IconButton(
                    onPressed: () => _share(l10n),
                    icon: const Icon(Icons.share_outlined, color: AppColors.snowWhite),
                    tooltip: l10n.shareLabel,
                  ),
                  IconButton(
                    onPressed: () => context.push('/widgets-gallery'),
                    icon: const Icon(Icons.widgets_outlined, color: AppColors.snowWhite),
                    tooltip: l10n.widgetsGalleryTitle,
                  ),
                  IconButton(
                    onPressed: () => context.push('/settings'),
                    icon: const Icon(Icons.settings_outlined, color: AppColors.snowWhite),
                    tooltip: l10n.settingsTitle,
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ConstrainedBox(
                // Fills the available height and spreads children out via
                // spaceBetween when content fits; once content is taller
                // than the screen (small devices, large text scale), the
                // Column just sizes to its natural height and this whole
                // thing scrolls instead of hard-overflowing.
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RepaintBoundary(
                      key: _shareBoundaryKey,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Column(
                          children: [
                            _TargetToggle(target: widget.prefs.target),
                            const SizedBox(height: 28),
                            Text(
                              widget.prefs.target == CountdownTarget.christmasEve
                                  ? l10n.daysUntilChristmasEveYear(widget.status.targetDate.year)
                                  : l10n.daysUntilChristmasYear(widget.status.targetDate.year),
                              textAlign: TextAlign.center,
                              style: AppTextTheme.accentLockup(AppColors.snowWhite, size: 25),
                            ),
                            const SizedBox(height: 32),
                            CountdownDisplay(status: widget.status, accentColor: widget.accent),
                            const SizedBox(height: 32),
                            FestiveFactCard(fact: factForDay(now, Localizations.localeOf(context).languageCode)),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 24, bottom: 16),
                      child: _AdventQuickAccess(active: isAdventSeason),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _TargetToggle extends ConsumerWidget {
  const _TargetToggle({required this.target});

  final CountdownTarget target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return GlassPanel(
      borderRadius: 999,
      padding: const EdgeInsets.all(4),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: CountdownTarget.values.map((t) {
          final selected = t == target;
          return GestureDetector(
            onTap: () => ref.read(countdownPreferencesProvider.notifier).setTarget(t),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? AppColors.christmasRed : Colors.transparent,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                t == CountdownTarget.christmasEve ? l10n.christmasEve : l10n.christmasDay,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AppColors.snowWhite),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _AdventQuickAccess extends StatelessWidget {
  const _AdventQuickAccess({required this.active});

  final bool active;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return GestureDetector(
      onTap: () => context.push('/advent'),
      child: Opacity(
        opacity: active ? 1 : 0.6,
        child: GlassPanel(
          borderRadius: 22,
          tint: active ? AppColors.pineGreen : null,
          child: Row(
            children: [
              const Text('🎁', style: TextStyle(fontSize: 28)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.adventCalendarTitle, style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      active ? l10n.adventTodayReady : l10n.adventOpensDec1,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.snowWhite.withValues(alpha: 0.75)),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.snowWhite),
            ],
          ),
        ),
      ),
    );
  }
}
