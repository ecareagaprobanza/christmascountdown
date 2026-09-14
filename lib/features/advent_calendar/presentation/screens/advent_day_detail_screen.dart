import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_theme.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../shared/services/ads/banner_ad_widget.dart';
import '../../../../shared/services/ads/interstitial_ad_manager.dart';
import '../../../../shared/services/ads/native_ad_card.dart';
import '../../../../shared/services/share/share_image_service.dart';
import '../../../../shared/widgets/animated_background/christmas_background.dart';
import '../../../../shared/widgets/glass/glass_panel.dart';
import '../../../countdown/application/countdown_providers.dart';
import '../../application/advent_providers.dart';
import '../../data/advent_calendar_content.dart';

class AdventDayDetailScreen extends ConsumerStatefulWidget {
  const AdventDayDetailScreen({super.key, required this.day});

  final int day;

  @override
  ConsumerState<AdventDayDetailScreen> createState() => _AdventDayDetailScreenState();
}

class _AdventDayDetailScreenState extends ConsumerState<AdventDayDetailScreen> {
  final GlobalKey _shareBoundaryKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    // Mark opened on first view, after the first frame so provider
    // mutation doesn't happen mid-build.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(adventProgressProvider.notifier).openDoor(widget.day);
    });
  }

  @override
  void dispose() {
    // Natural break point per spec: "after closing an Advent Calendar day
    // detail screen". Delayed rather than immediate: dispose() fires while
    // the pop transition is still animating away, and popping a full-screen
    // interstitial mid-transition reads as jarring — this gives the
    // transition time to visually settle first. No-ops silently if nothing
    // is preloaded/off cooldown.
    Future.delayed(const Duration(milliseconds: 400), interstitialAdManager.maybeShow);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final content = adventCalendarContentFor(Localizations.localeOf(context).languageCode)
        .firstWhere((c) => c.day == widget.day);
    final prefs = ref.watch(countdownPreferencesProvider);

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      appBar: AppBar(title: Text(l10n.adventDayTitle(widget.day))),
      body: BannerAdScaffold(
        child: ChristmasBackground(
        snowDensity: prefs.snowDensity,
        reduceMotion: prefs.reduceMotion,
        scene: prefs.backgroundScene,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RepaintBoundary(
                  key: _shareBoundaryKey,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    color: AppColors.nightBlue,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _DayPhoto(day: content.day),
                        const SizedBox(height: 20),
                        Text(
                          l10n.adventDayTitle(content.day),
                          textAlign: TextAlign.center,
                          style: AppTextTheme.accentLockup(AppColors.warmGold, size: 30),
                        ),
                        const SizedBox(height: 14),
                        GlassPanel(
                          child: Text(
                            content.fact,
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(color: AppColors.snowWhite.withValues(alpha: 0.92)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                const NativeAdCard(),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _setAsWallpaper(context),
                        icon: const Icon(Icons.wallpaper),
                        label: Text(l10n.adventSetWallpaper),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _share(content.day, l10n),
                        icon: const Icon(Icons.share_outlined),
                        label: Text(l10n.shareLabel),
                      ),
                    ),
                  ],
                ),
                if (content.hasMiniGame) ...[
                  const SizedBox(height: 12),
                  FilledButton.icon(
                    onPressed: () => _openMiniGame(context),
                    icon: const Icon(Icons.videogame_asset_outlined),
                    label: Text(l10n.adventPlayMiniGame),
                  ),
                ],
              ],
            ),
          ),
        ),
        ),
      ),
    );
  }

  void _setAsWallpaper(BuildContext context) {
    // TODO: wire up a wallpaper-setting plugin (e.g. `wallpaper_handler`)
    // once real per-day photography assets exist — there's no image to
    // set yet, only the procedural placeholder tile.
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adventWallpaperComingSoon)),
    );
  }

  Future<void> _share(int day, AppLocalizations l10n) {
    return ShareImageService.captureAndShare(
      boundaryKey: _shareBoundaryKey,
      shareText: l10n.adventShareText(day),
      fileName: 'advent-day-$day.png',
    );
  }

  void _openMiniGame(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).adventMiniGameComingSoon)),
    );
  }
}

class _DayPhoto extends StatelessWidget {
  const _DayPhoto({required this.day});

  final int day;

  @override
  Widget build(BuildContext context) {
    // Placeholder gradient tile standing in for real per-day photography.
    return AspectRatio(
      aspectRatio: 16 / 10,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.pineGreen.withValues(alpha: 0.8),
                AppColors.nightBlue,
              ],
            ),
          ),
          child: Center(
            child: Text('🎄', style: TextStyle(fontSize: 64, color: Colors.white.withValues(alpha: 0.85))),
          ),
        ),
      ),
    );
  }
}
