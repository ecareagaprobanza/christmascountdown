import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'consent_manager.dart';
import 'full_screen_ad_gate.dart';

/// Shows a full-screen App Open ad on cold start (via [tryShowOnColdStart],
/// awaited by `AppSplashGate` behind the branded splash) and on every warm
/// resume (via the `WidgetsBindingObserver` hook below) — per spec, with a
/// 4-hour-ish frequency cap and a shared cooldown ([FullScreenAdGate]) so it
/// never stacks with an interstitial/rewarded ad.
class AppOpenAdManager with WidgetsBindingObserver {
  AppOpenAd? _ad;
  DateTime? _adLoadedAt;
  DateTime? _lastShownAt;
  bool _isShowingAd = false;
  bool _isLoading = false;

  /// Google's guidance: don't show an App Open ad loaded more than ~4
  /// hours ago — request a fresh one instead.
  static const Duration _maxAdAge = Duration(hours: 4);

  void initialize() {
    WidgetsBinding.instance.addObserver(this);
    _loadAd();
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _ad?.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      showAdIfAvailable();
    }
  }

  bool get _hasUnexpiredAd =>
      _ad != null && _adLoadedAt != null && DateTime.now().difference(_adLoadedAt!) < _maxAdAge;

  Future<void> _loadAd() async {
    if (!AdConfig.appOpenEnabled || _isLoading || _hasUnexpiredAd) return;
    _isLoading = true;
    await ConsentManager.ensureReady();
    await AppOpenAd.load(
      adUnitId: AdConfig.appOpenAdUnitId,
      request: const AdRequest(),
      adLoadCallback: AppOpenAdLoadCallback(
        onAdLoaded: (ad) {
          _ad = ad;
          _adLoadedAt = DateTime.now();
          _isLoading = false;
        },
        onAdFailedToLoad: (error) {
          _isLoading = false;
        },
      ),
    );
  }

  bool get _pastFrequencyCap =>
      _lastShownAt == null || DateTime.now().difference(_lastShownAt!) >= AdConfig.appOpenMinGap;

  /// Fire-and-forget: shows the ad if one is ready and the app is allowed
  /// to show it right now; otherwise (re)starts a load for next time.
  void showAdIfAvailable() {
    if (!AdConfig.appOpenEnabled || _isShowingAd) return;
    if (!_hasUnexpiredAd) {
      _loadAd();
      return;
    }
    if (!_pastFrequencyCap || !FullScreenAdGate.canShow) return;
    _show();
  }

  /// Awaited from behind the branded splash on cold start (see
  /// `AppSplashGate`). Bounded by [timeout] so a slow/absent ad network
  /// never blocks the user from reaching the app — the splash always
  /// resolves either way.
  Future<void> tryShowOnColdStart({Duration timeout = const Duration(seconds: 4)}) async {
    if (!AdConfig.appOpenEnabled || !FullScreenAdGate.canShow) return;
    final deadline = DateTime.now().add(timeout);
    while (!_hasUnexpiredAd && DateTime.now().isBefore(deadline)) {
      await _loadAd();
      if (_hasUnexpiredAd) break;
      await Future<void>.delayed(const Duration(milliseconds: 200));
    }
    if (!_hasUnexpiredAd || !_pastFrequencyCap) return;

    final dismissed = Completer<void>();
    _wireCallbacks(onDone: () => dismissed.complete());
    _presentNow();
    await dismissed.future.timeout(const Duration(seconds: 10), onTimeout: () {});
  }

  void _show() {
    _wireCallbacks(onDone: () {});
    _presentNow();
  }

  void _wireCallbacks({required VoidCallback onDone}) {
    _ad!.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) => _isShowingAd = true,
      onAdFailedToShowFullScreenContent: (ad, error) {
        _isShowingAd = false;
        ad.dispose();
        _ad = null;
        _loadAd();
        onDone();
      },
      onAdDismissedFullScreenContent: (ad) {
        _isShowingAd = false;
        ad.dispose();
        _ad = null;
        _loadAd();
        onDone();
      },
    );
  }

  void _presentNow() {
    _lastShownAt = DateTime.now();
    FullScreenAdGate.markShown();
    _ad!.show();
  }
}

/// App lifecycle span, not per-widget state — one instance for the whole
/// app, created once from `main.dart` and reused by `AppSplashGate`.
final AppOpenAdManager appOpenAdManager = AppOpenAdManager();
