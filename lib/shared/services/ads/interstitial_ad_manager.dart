import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'consent_manager.dart';
import 'full_screen_ad_gate.dart';

/// Shown at natural break points — closing an Advent day-detail screen,
/// finishing a mini-game — never more often than [AdConfig.interstitialMinGap]
/// apart, and never stacked with an App Open/Rewarded ad
/// ([FullScreenAdGate]). Call [maybeShow] at each break point; it silently
/// no-ops if nothing is ready or the app is inside a cooldown, so call
/// sites never need to check state themselves.
class InterstitialAdManager {
  InterstitialAd? _ad;
  DateTime? _lastShownAt;
  bool _isLoading = false;

  Future<void> preload() async {
    if (!AdConfig.interstitialEnabled || _isLoading || _ad != null) return;
    _isLoading = true;
    await ConsentManager.ensureReady();
    await InterstitialAd.load(
      adUnitId: AdConfig.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          _ad = ad;
          _isLoading = false;
        },
        onAdFailedToLoad: (error) {
          _isLoading = false;
        },
      ),
    );
  }

  bool get _pastCooldown =>
      _lastShownAt == null || DateTime.now().difference(_lastShownAt!) >= AdConfig.interstitialMinGap;

  /// Shows the preloaded interstitial if all gates pass; otherwise starts
  /// (or continues) preloading the next one for later. Fire-and-forget —
  /// call this from a button handler / route-pop callback without
  /// awaiting it.
  void maybeShow() {
    final ad = _ad;
    if (!AdConfig.interstitialEnabled || ad == null || !_pastCooldown || !FullScreenAdGate.canShow) {
      preload();
      return;
    }

    ad.fullScreenContentCallback = FullScreenContentCallback(
      onAdDismissedFullScreenContent: (ad) {
        ad.dispose();
        _ad = null;
        preload();
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        ad.dispose();
        _ad = null;
        preload();
      },
    );
    _lastShownAt = DateTime.now();
    FullScreenAdGate.markShown();
    _ad = null;
    ad.show();
  }
}

/// One instance for the whole app — created in `main.dart`, `maybeShow()`
/// called from natural break points (see `AdventDayDetailScreen`).
final InterstitialAdManager interstitialAdManager = InterstitialAdManager();
