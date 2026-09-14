import 'dart:io' show Platform;

/// Centralized AdMob configuration: every ad unit ID and per-format
/// kill-switch lives here, and nowhere else in the app should hardcode an
/// ad unit ID string. That's the megaprompt's explicit requirement ("one
/// config file/service... clearly separated test vs production... a
/// kill-switch to disable each ad type independently").
///
/// [useTestAds] is `false` now that real Android ad unit IDs are filled in
/// below — real ads are live on Android. The test IDs are Google's own
/// published sample ad unit IDs, kept here as the `testAndroid`/`testIOS`
/// fallback for local development; see
/// https://developers.google.com/admob/flutter/test-ads. If you're testing
/// on your own device, mark it as a test device in the AdMob console
/// (Settings > Test devices) so your own impressions/clicks don't count as
/// invalid traffic against the real account.
abstract final class AdConfig {
  /// Single switch for the whole app. Real Android ad unit IDs are filled
  /// in below; iOS ones are still TODOs (no iOS AdMob app created yet), so
  /// `_pick`'s guard will correctly throw if this ever runs on iOS before
  /// those are filled in too.
  static const bool useTestAds = false;

  // ---------------------------------------------------------------------
  // Kill switches — flip any of these to `false` (a local rebuild for now;
  // wire to Firebase Remote Config or similar later without changing any
  // call site, since every ad manager already checks these) to pull one ad
  // format in production without touching the others.
  //
  // [_disableAllAds] is a build-time-only override (default `false`, so a
  // plain `flutter build`/`run` is unaffected) for producing an ad-free
  // build to hand a reviewer/tester for clean screenshots, without
  // permanently touching the switches above:
  //   flutter build apk --debug --dart-define=DISABLE_ADS=true
  // ---------------------------------------------------------------------
  static const bool _disableAllAds = bool.fromEnvironment('DISABLE_ADS');

  static const bool appOpenEnabled = true && !_disableAllAds;
  static const bool bannerEnabled = true && !_disableAllAds;
  static const bool nativeEnabled = true && !_disableAllAds;
  static const bool interstitialEnabled = true && !_disableAllAds;
  static const bool rewardedEnabled = true && !_disableAllAds;

  static String get appOpenAdUnitId => _pick(
        testAndroid: 'ca-app-pub-3940256099942544/9257395921',
        testIOS: 'ca-app-pub-3940256099942544/5575463023',
        prodAndroid: 'ca-app-pub-7420030385010681/1248642600',
        // TODO(ads): no iOS App Open unit created yet — still the test ID.
        prodIOS: 'ca-app-pub-3940256099942544/5575463023',
      );

  static String get bannerAdUnitId => _pick(
        testAndroid: 'ca-app-pub-3940256099942544/9214589741',
        testIOS: 'ca-app-pub-3940256099942544/2435281174',
        prodAndroid: 'ca-app-pub-7420030385010681/6684802115',
        // TODO(ads): no iOS banner unit created yet — still the test ID.
        prodIOS: 'ca-app-pub-3940256099942544/2435281174',
      );

  static String get nativeAdUnitId => _pick(
        testAndroid: 'ca-app-pub-3940256099942544/2247696110',
        testIOS: 'ca-app-pub-3940256099942544/3986624511',
        prodAndroid: 'ca-app-pub-7420030385010681/5449768187',
        // TODO(ads): no iOS native unit created yet — still the test ID.
        prodIOS: 'ca-app-pub-3940256099942544/3986624511',
      );

  static String get interstitialAdUnitId => _pick(
        testAndroid: 'ca-app-pub-3940256099942544/1033173712',
        testIOS: 'ca-app-pub-3940256099942544/4411468910',
        prodAndroid: 'ca-app-pub-7420030385010681/4058638777',
        // TODO(ads): no iOS interstitial unit created yet — still the test ID.
        prodIOS: 'ca-app-pub-3940256099942544/4411468910',
      );

  static String get rewardedAdUnitId => _pick(
        testAndroid: 'ca-app-pub-3940256099942544/5224354917',
        testIOS: 'ca-app-pub-3940256099942544/1712485313',
        prodAndroid: 'ca-app-pub-7420030385010681/9422646095',
        // TODO(ads): no iOS rewarded unit created yet — still the test ID.
        prodIOS: 'ca-app-pub-3940256099942544/1712485313',
      );

  /// Minimum gap between two interstitials, so a burst of natural break
  /// points (closing several Advent days in a row, say) doesn't stack ads.
  static const Duration interstitialMinGap = Duration(minutes: 3);

  /// Minimum gap between App Open ad impressions, and the app also skips
  /// showing one immediately after an interstitial/rewarded ad (checked in
  /// `AppOpenAdManager`) to avoid stacking two full-screen ads back to back.
  static const Duration appOpenMinGap = Duration(hours: 4);

  static String _pick({
    required String testAndroid,
    required String testIOS,
    required String prodAndroid,
    required String prodIOS,
  }) {
    final android = useTestAds ? testAndroid : prodAndroid;
    final ios = useTestAds ? testIOS : prodIOS;
    final picked = Platform.isAndroid ? android : ios;
    // Every prodAndroid/prodIOS value above is *currently* a placeholder
    // copy of the matching test ID (see the TODOs) — flipping useTestAds to
    // false without filling them in first would silently serve Google's
    // sample test creatives to real users under the real AdMob app ID,
    // which risks account suspension. A plain `assert` wouldn't catch this
    // (asserts are stripped from release builds, exactly the build this
    // needs to guard), so this is a real, un-strippable check instead.
    if (!useTestAds && picked == (Platform.isAndroid ? testAndroid : testIOS)) {
      throw StateError(
        'AdConfig.useTestAds is false but this ad unit ID still equals the Google test ID — '
        'fill in the real production ad unit ID in ad_config.dart before shipping.',
      );
    }
    return picked;
  }
}
