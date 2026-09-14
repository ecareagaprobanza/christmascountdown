import 'dart:io' show Platform;

import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'consent_manager.dart';
import 'full_screen_ad_gate.dart';

/// Android-only rewarded ad gating the "Add widget to Home Screen" button
/// (see `WidgetsGalleryScreen`) — per spec, iOS has no equivalent because
/// there's no API to add a widget programmatically there at all, so this
/// manager is simply never used on iOS.
class RewardedAdManager {
  RewardedAd? _ad;
  bool _isLoading = false;

  Future<void> preload() async {
    if (!Platform.isAndroid || !AdConfig.rewardedEnabled || _isLoading || _ad != null) return;
    _isLoading = true;
    await ConsentManager.ensureReady();
    await RewardedAd.load(
      adUnitId: AdConfig.rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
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

  bool get isReady => _ad != null;

  /// Shows the rewarded ad and calls [onRewarded] only if the user
  /// actually earned the reward (watched through). Returns `false`
  /// immediately (no ad shown) if nothing is ready — callers should show
  /// their own "still loading, try again" state rather than assuming this
  /// always presents something.
  Future<bool> show({required void Function() onRewarded}) async {
    final ad = _ad;
    if (ad == null || !FullScreenAdGate.canShow) return false;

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
    FullScreenAdGate.markShown();
    _ad = null;
    await ad.show(onUserEarnedReward: (ad, reward) => onRewarded());
    return true;
  }
}

final RewardedAdManager rewardedAdManager = RewardedAdManager();
