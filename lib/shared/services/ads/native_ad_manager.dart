import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';
import 'consent_manager.dart';

/// Every native ad on screen must use the same `factoryId` the native side
/// registers a matching view builder for — see
/// `android/.../widget/../NativeAdFactory.kt`-equivalent (this factory
/// actually lives in `android/app/.../ads/ChristmasNativeAdFactory.kt`)
/// and `ios/Runner/ChristmasNativeAdFactory.swift`.
const String nativeAdFactoryId = 'christmasListTile';

/// A small pool of preloaded native ads so scroll views never request one
/// synchronously mid-scroll (a request takes a network round trip; doing
/// it on demand is what causes the visible pop-in/jank competitor apps get
/// complained about). Callers `take()` an ad when they need one and
/// **must** call `NativeAd.dispose()` themselves once their widget is
/// removed — see `NativeAdCard`, which does this in its `dispose()`.
class NativeAdManager {
  final List<NativeAd> _pool = [];
  int _loadingCount = 0;

  static const int _targetPoolSize = 3;

  Future<void> preload() async {
    if (!AdConfig.nativeEnabled) return;
    await ConsentManager.ensureReady();
    final need = _targetPoolSize - _pool.length - _loadingCount;
    for (var i = 0; i < need; i++) {
      _loadOne();
    }
  }

  void _loadOne() {
    _loadingCount++;
    NativeAd(
      adUnitId: AdConfig.nativeAdUnitId,
      factoryId: nativeAdFactoryId,
      request: const AdRequest(),
      listener: NativeAdListener(
        onAdLoaded: (ad) {
          _loadingCount--;
          _pool.add(ad as NativeAd);
        },
        onAdFailedToLoad: (ad, error) {
          _loadingCount--;
          ad.dispose();
        },
      ),
    ).load();
  }

  /// Removes and returns a preloaded ad if one is ready, and immediately
  /// tops the pool back up for next time. Returns `null` if none are
  /// ready yet — callers should just render nothing rather than block.
  NativeAd? take() {
    if (!AdConfig.nativeEnabled || _pool.isEmpty) {
      preload();
      return null;
    }
    final ad = _pool.removeAt(0);
    preload();
    return ad;
  }
}

final NativeAdManager nativeAdManager = NativeAdManager();
