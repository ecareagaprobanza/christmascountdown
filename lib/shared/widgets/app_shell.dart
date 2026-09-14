import 'dart:ui';

import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/theme/app_colors.dart';
import '../../features/music/presentation/widgets/mini_player.dart';
import '../../l10n/generated/app_localizations.dart';
import '../services/ads/banner_ad_widget.dart';
import '../services/ads/interstitial_ad_manager.dart';

/// Persistent bottom navigation across the four main tabs (Countdown,
/// Advent Calendar, Music, Wishlist). Secondary screens (Personalization,
/// Widget Gallery, Settings) are pushed on top and intentionally hide this
/// bar, same as most apps' settings flows.
///
/// Platform-split styling: iOS gets a floating frosted-glass pill (blur +
/// translucent fill, margin on all sides, rounded corners) — the closest a
/// single cross-platform widget gets to the "floating glass tab bar" the
/// iOS Liquid Glass spec calls for. Android gets a normal edge-to-edge
/// Material 3 `NavigationBar` (solid fill, full width, no floating margin)
/// — the conventional Android bottom-nav pattern, rather than forcing the
/// iOS look onto both platforms.
///
/// The banner ad lives here too (a single persistent [BannerAdWidget],
/// anchored directly above the nav bar) rather than inside each of the four
/// tab screens: since it's part of `bottomNavigationBar`, `Scaffold`
/// automatically excludes it from the body area (no content can end up
/// hidden beneath it), and because this widget stays mounted across tab
/// switches, the ad loads once instead of reloading/flickering every time
/// the user changes tabs.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  static const _icons = [
    Icons.hourglass_bottom_rounded,
    Icons.calendar_month_rounded,
    Icons.music_note_rounded,
    Icons.checklist_rounded,
  ];

  static const _musicBranchIndex = 2;

  /// Natural break point per spec: entering the Music tab from elsewhere
  /// (not just re-tapping the tab you're already on). `maybeShow` no-ops
  /// silently if nothing is preloaded or the shared full-screen-ad cooldown
  /// hasn't cleared, so this is safe to call unconditionally on every
  /// switch into the tab.
  void _onDestinationSelected(int index) {
    if (index == _musicBranchIndex && navigationShell.currentIndex != _musicBranchIndex) {
      interstitialAdManager.maybeShow();
    }
    navigationShell.goBranch(index, initialLocation: index == navigationShell.currentIndex);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final labels = [l10n.navCountdown, l10n.navAdvent, l10n.navMusic, l10n.navWishlist];
    final isIOS = defaultTargetPlatform == TargetPlatform.iOS;

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBody: isIOS,
      body: navigationShell,
      bottomNavigationBar: isIOS
          ? _IOSGlassNavBar(
              navigationShell: navigationShell,
              icons: _icons,
              labels: labels,
              onDestinationSelected: _onDestinationSelected,
            )
          : _AndroidNavBar(
              navigationShell: navigationShell,
              icons: _icons,
              labels: labels,
              onDestinationSelected: _onDestinationSelected,
            ),
    );
  }
}

class _IOSGlassNavBar extends StatelessWidget {
  const _IOSGlassNavBar({
    required this.navigationShell,
    required this.icons,
    required this.labels,
    required this.onDestinationSelected,
  });

  final StatefulNavigationShell navigationShell;
  final List<IconData> icons;
  final List<String> labels;
  final void Function(int index) onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Center(child: BannerAdWidget()),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const MiniPlayer(),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(28),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.glassFillDark,
                        borderRadius: BorderRadius.circular(28),
                        border: Border.all(color: AppColors.glassBorder),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          for (var i = 0; i < icons.length; i++)
                            _NavItem(
                              icon: icons[i],
                              label: labels[i],
                              selected: navigationShell.currentIndex == i,
                              onTap: () => onDestinationSelected(i),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AndroidNavBar extends StatelessWidget {
  const _AndroidNavBar({
    required this.navigationShell,
    required this.icons,
    required this.labels,
    required this.onDestinationSelected,
  });

  final StatefulNavigationShell navigationShell;
  final List<IconData> icons;
  final List<String> labels;
  final void Function(int index) onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    // No SafeArea here: Scaffold.bottomNavigationBar already receives the
    // full bottom viewPadding, and Material's NavigationBar consumes it
    // itself (painting its fill through the gesture-nav inset while
    // keeping its content above it). Wrapping in SafeArea would double up
    // the bottom padding, leaving an unstyled gap below the bar.
    //
    // ColoredBox backing the whole column: any sliver not covered by the
    // ad/MiniPlayer/NavigationBar's own painting (e.g. the gap left when
    // MiniPlayer renders nothing because nothing is playing) must still
    // read as themed dark, not raw unpainted canvas.
    return ColoredBox(
      color: AppColors.nightBlue,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Center(child: BannerAdWidget()),
          const MiniPlayer(),
          NavigationBar(
            selectedIndex: navigationShell.currentIndex,
            onDestinationSelected: onDestinationSelected,
            destinations: [
              for (var i = 0; i < icons.length; i++)
                NavigationDestination(icon: Icon(icons[i]), label: labels[i]),
            ],
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({required this.icon, required this.label, required this.selected, required this.onTap});

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.warmGold : AppColors.snowWhite.withValues(alpha: 0.65);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? AppColors.warmGold.withValues(alpha: 0.18) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 2),
            Text(label, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: color)),
          ],
        ),
      ),
    );
  }
}
