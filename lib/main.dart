import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

import 'app.dart';
import 'core/constants/onesignal_config.dart';
import 'data/local/hive/hive_boxes.dart';
import 'data/models/settings/user_settings.dart';
import 'shared/services/ads/app_open_ad_manager.dart';
import 'shared/services/ads/interstitial_ad_manager.dart';
import 'shared/services/ads/native_ad_manager.dart';
import 'shared/services/ads/rewarded_ad_manager.dart';
import 'shared/services/review/review_prompt_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveBoxes.init();
  await _recordLaunchAndMaybePromptReview();
  OneSignal.initialize(OneSignalConfig.appId);
  // Lock-screen/notification playback controls for the music player (see
  // features/music) — must be initialized before any AudioPlayer is
  // created.
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.tostoapps.christmas.countdown.christmascountdown.audio',
    androidNotificationChannelName: 'Christmas Music playback',
    androidNotificationOngoing: false,
  );
  appOpenAdManager.initialize();
  // Best-effort preloads — each awaits ConsentManager internally and
  // silently no-ops on failure, so it's safe to fire all three without
  // awaiting them here.
  interstitialAdManager.preload();
  nativeAdManager.preload();
  rewardedAdManager.preload();
  runApp(const ProviderScope(child: ChristmasCountdownApp()));
}

/// Never the very first launch (the user hasn't done anything yet) —
/// launch #2 onward, every cold start. See [ReviewPromptService]'s doc
/// comment on why "every eligible launch, forever" is the correct (and
/// only honest) reading of "keep asking until they rate": neither
/// platform ever reports back whether the user rated, so there is no
/// acceptance to detect and stop on.
Future<void> _recordLaunchAndMaybePromptReview() async {
  final box = Hive.box<UserSettings>(HiveBoxes.userSettings);
  final settings = box.get(HiveBoxes.userSettingsKey) ?? UserSettings();
  final updated = settings.copyWith(launchCount: settings.launchCount + 1);
  await box.put(HiveBoxes.userSettingsKey, updated);
  if (updated.launchCount >= 2) {
    // Fire-and-forget — never block app startup on this.
    unawaited(ReviewPromptService.maybePrompt());
  }
}
