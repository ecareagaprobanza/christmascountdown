package com.tostoapps.christmas.countdown.christmascountdown

import com.tostoapps.christmas.countdown.christmascountdown.ads.ChristmasNativeAdFactory
import com.ryanheise.audioservice.AudioServiceActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugins.googlemobileads.GoogleMobileAdsPlugin

// Extends AudioServiceActivity (not plain FlutterActivity) so background
// music playback (just_audio_background) can drive the Flutter engine —
// see the note in android/app/src/main/AndroidManifest.xml. It only
// overrides `provideFlutterEngine`, so our own overrides below still work
// the same as they would on a plain FlutterActivity.
class MainActivity : AudioServiceActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        // factoryId must match `nativeAdFactoryId` in native_ad_manager.dart.
        GoogleMobileAdsPlugin.registerNativeAdFactory(
            flutterEngine,
            "christmasListTile",
            ChristmasNativeAdFactory(this),
        )
    }

    override fun cleanUpFlutterEngine(flutterEngine: FlutterEngine) {
        GoogleMobileAdsPlugin.unregisterNativeAdFactory(flutterEngine, "christmasListTile")
        super.cleanUpFlutterEngine(flutterEngine)
    }
}
