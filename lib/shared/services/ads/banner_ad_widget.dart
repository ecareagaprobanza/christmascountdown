import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'consent_manager.dart';

/// A persistent, adaptive **anchored** banner (not a legacy fixed-size
/// banner) — per spec, sized to the actual device width so it never
/// overlaps content or gets cropped. Every screen except Settings should
/// wrap its body in [BannerAdScaffold] (see that widget) rather than using
/// this directly; this widget is the actual ad surface it anchors.
class BannerAdWidget extends StatefulWidget {
  const BannerAdWidget({super.key});

  @override
  State<BannerAdWidget> createState() => _BannerAdWidgetState();
}

class _BannerAdWidgetState extends State<BannerAdWidget> {
  BannerAd? _bannerAd;
  bool _isLoading = false;
  // The width the current/in-flight _bannerAd was (or is being) loaded
  // for — lets a rotation or foldable resize trigger a reload at the new
  // width instead of silently keeping the wrong-orientation adaptive size
  // forever, while still showing the old banner (no blank gap) until the
  // replacement finishes loading.
  int? _requestedWidth;

  @override
  Widget build(BuildContext context) {
    if (!AdConfig.bannerEnabled) return const SizedBox.shrink();

    final width = MediaQuery.sizeOf(context).width.truncate();
    if (!_isLoading && (_bannerAd == null || _requestedWidth != width)) {
      // Kick off (re)loading for the current width without doing it
      // synchronously inside build(); WidgetsBinding schedules it for
      // right after this frame instead.
      WidgetsBinding.instance.addPostFrameCallback((_) => _load(width));
    }

    final ad = _bannerAd;
    if (ad == null) return const SizedBox.shrink();

    // No extra backing box: the ad's own platform view already renders its
    // creative (white or otherwise). Sizing this exactly to ad.size — no
    // padding, no colored backing — keeps the banner the only thing drawn
    // here, anchored flush above the nav bar with nothing else covering
    // app content around it.
    return SizedBox(
      width: ad.size.width.toDouble(),
      height: ad.size.height.toDouble(),
      child: AdWidget(ad: ad),
    );
  }

  Future<void> _load(int width) async {
    if (_isLoading || !mounted) return;
    _isLoading = true;
    _requestedWidth = width;

    await ConsentManager.ensureReady();
    if (!mounted) return;

    // Deliberately the *standard* (non-"Large") anchored adaptive size:
    // full device width like the Large variant, but a noticeably shorter
    // height (~15% of screen height, capped) — the Large variant reads as
    // an oversized block sitting on top of app content. The API is
    // deprecated in favor of Large, but it's still functional and this is
    // an intentional visual choice, not an oversight.
    // ignore: deprecated_member_use
    final size = await AdSize.getCurrentOrientationAnchoredAdaptiveBannerAdSize(width) ?? AdSize.banner;

    final ad = BannerAd(
      adUnitId: AdConfig.bannerAdUnitId,
      size: size,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (loadedAd) {
          _isLoading = false;
          if (!mounted) {
            loadedAd.dispose();
            return;
          }
          final old = _bannerAd;
          setState(() => _bannerAd = loadedAd as BannerAd);
          old?.dispose();
        },
        onAdFailedToLoad: (failedAd, error) {
          failedAd.dispose();
          _isLoading = false;
        },
      ),
    );
    await ad.load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }
}

/// Wraps a screen's body with a persistent banner anchored to the bottom,
/// safely above the system inset. Use on every screen except Settings
/// (per spec: "no ads shown on this screen at all") — and except the four
/// tab-root screens (Countdown, Advent, Music, Wishlist), which instead
/// pass [showAd] = false: those live inside [AppShell], which anchors a
/// single persistent ad above its own bottom nav bar so the ad never
/// reloads/flickers on tab switches and never leaves a gap above the menu.
class BannerAdScaffold extends StatelessWidget {
  const BannerAdScaffold({super.key, required this.child, this.showAd = true});

  final Widget child;
  final bool showAd;

  @override
  Widget build(BuildContext context) {
    if (!showAd || !AdConfig.bannerEnabled) return child;
    return Column(
      children: [
        Expanded(child: child),
        SafeArea(top: false, child: const BannerAdWidget()),
      ],
    );
  }
}
