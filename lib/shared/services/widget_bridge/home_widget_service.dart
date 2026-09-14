import 'package:flutter/foundation.dart';
import 'package:home_widget/home_widget.dart';

/// Bridges Flutter countdown state to the native home screen widgets.
///
/// This is the *only* file that should import `package:home_widget` or
/// know the native widget's storage keys/class names — keeping the
/// platform-channel bridging isolated here (per the megaprompt's clean
/// architecture requirement) means each December's widget work touches
/// one file, not the whole app.
///
/// Android: writes into `HomeWidgetPreferences` (read by
/// `CountdownGlanceWidget.kt` via `HomeWidgetGlanceStateDefinition`) and
/// re-arms an `AlarmManager` schedule so the widget refreshes even while
/// the app isn't running — see the reliability note on that Kotlin class.
///
/// iOS: writes into the shared App Group container. There is currently no
/// iOS WidgetKit extension target wired into the Xcode project (that has
/// to be added from Xcode on a Mac — see `ios/WidgetExtension/README.md`),
/// so `iOSName`/`appGroupId` are set up correctly here but have nothing to
/// receive them yet. `HomeWidget.updateWidget`/`scheduleWidgetUpdates`
/// simply no-op on iOS until that target exists.
abstract final class HomeWidgetService {
  /// Must match `CountdownGlanceWidgetReceiver`'s fully-qualified class
  /// name in `android/app/src/main/kotlin/.../widget/`. This is the
  /// default target for `requestPinWidget` (the in-app "add instantly"
  /// button always offers the small variant).
  static const String _androidReceiver =
      'com.tostoapps.christmas.countdown.christmascountdown.widget.CountdownGlanceWidgetReceiver';

  /// All registered Android widget receivers, one per skin/size the OS
  /// "add widget" picker offers — see `WidgetSkin` (`widget_skin.dart`) for
  /// the matching in-app gallery preview and `WidgetSkins` in
  /// `CountdownGlanceWidget.kt` for the native visuals: tree (small/wide),
  /// wreath, aurora, snowman, sleigh, and gingerbread. `updateWidget`/
  /// `scheduleWidgetUpdates` only affect instances of the exact receiver
  /// class you pass, so every receiver must be refreshed here regardless
  /// of which one the user actually placed.
  static const List<String> _androidReceivers = [
    _androidReceiver,
    'com.tostoapps.christmas.countdown.christmascountdown.widget.CountdownGlanceWidgetReceiverWide',
    'com.tostoapps.christmas.countdown.christmascountdown.widget.CountdownGlanceWidgetReceiverDark',
    'com.tostoapps.christmas.countdown.christmascountdown.widget.CountdownGlanceWidgetReceiverAurora',
    'com.tostoapps.christmas.countdown.christmascountdown.widget.CountdownGlanceWidgetReceiverSnowman',
    'com.tostoapps.christmas.countdown.christmascountdown.widget.CountdownGlanceWidgetReceiverSleigh',
    'com.tostoapps.christmas.countdown.christmascountdown.widget.CountdownGlanceWidgetReceiverGingerbread',
  ];

  /// Must match the `kind:` the iOS Widget declares once that extension
  /// target exists.
  static const String _iosWidgetKind = 'CountdownWidget';

  /// Must match the App Group configured for the iOS widget extension
  /// (Signing & Capabilities -> App Groups) once it exists.
  static const String _iosAppGroupId = 'group.com.appseneko.christmascountdown';

  static const String keyTargetEpochMs = 'target_epoch_ms';
  static const String keyTargetLabel = 'target_label';

  /// The resolved app locale's language code (e.g. `es`, `de`) — Kotlin has
  /// no access to Dart's ARB files, so per-skin flavor text that can't be
  /// expressed as a simple template (see `WidgetSkins` in
  /// CountdownGlanceWidget.kt) is hardcoded there per language and picked
  /// by this key instead.
  static const String keyLocaleCode = 'locale_code';

  /// Localized strings the native widgets render — precomputed here (not
  /// duplicated as native ARB/strings.xml resources) since Dart already
  /// owns every translation. The Advent door line uses `%d` as a plain
  /// find/replace placeholder rather than a live substitution: the day
  /// *number* is computed natively from wall-clock time on every refresh
  /// (so it's never stale even if the app stays closed all December — see
  /// `computeCountdown` in CountdownGlanceWidget.kt), while the sentence
  /// *template* only changes when the user changes their language, which
  /// always happens with the app open, so pushing it here on every [sync]
  /// call is enough to keep it fresh.
  static const String keyLabelDaysCaption = 'label_days_caption';
  static const String keyLabelAdventDoorTemplate = 'label_advent_door_template';
  static const String keyLabelAdventNotStarted = 'label_advent_not_started';
  static const String keyLabelCelebration = 'label_celebration';
  static const String keyLabelNotConfigured = 'label_not_configured';

  /// How many days ahead to arm a midnight refresh alarm for. The widget
  /// only needs to redraw once the "days remaining" number changes, i.e.
  /// once a day; scheduling a couple of weeks ahead means the widget stays
  /// accurate even if the user doesn't reopen the app for a while, and
  /// [sync] re-extends the horizon every time the app *is* opened.
  static const int _scheduleHorizonDays = 14;

  /// Pushes the resolved countdown target to the native widgets and makes
  /// sure they're scheduled to keep refreshing. Call this whenever the
  /// countdown target changes (see `home_widget_sync_provider.dart`) and
  /// once on app start/resume.
  static Future<void> sync({
    required DateTime targetDate,
    required String targetLabel,
    required String localeCode,
    required String labelDaysCaption,
    required String labelAdventDoorTemplate,
    required String labelAdventNotStarted,
    required String labelCelebration,
    required String labelNotConfigured,
  }) async {
    try {
      await HomeWidget.setAppGroupId(_iosAppGroupId);
      await HomeWidget.saveWidgetData<int>(keyTargetEpochMs, targetDate.millisecondsSinceEpoch);
      await HomeWidget.saveWidgetData<String>(keyTargetLabel, targetLabel);
      await HomeWidget.saveWidgetData<String>(keyLocaleCode, localeCode);
      await HomeWidget.saveWidgetData<String>(keyLabelDaysCaption, labelDaysCaption);
      await HomeWidget.saveWidgetData<String>(keyLabelAdventDoorTemplate, labelAdventDoorTemplate);
      await HomeWidget.saveWidgetData<String>(keyLabelAdventNotStarted, labelAdventNotStarted);
      await HomeWidget.saveWidgetData<String>(keyLabelCelebration, labelCelebration);
      await HomeWidget.saveWidgetData<String>(keyLabelNotConfigured, labelNotConfigured);
      for (final receiver in _androidReceivers) {
        await HomeWidget.updateWidget(qualifiedAndroidName: receiver, iOSName: _iosWidgetKind);
      }
      await _scheduleUpcomingRefreshes();
    } catch (error, stackTrace) {
      // Best-effort background sync — a widget-bridge failure (e.g. no
      // widget provider resolvable yet on a fresh install) must never
      // crash the rest of the app.
      debugPrint('HomeWidgetService.sync failed: $error\n$stackTrace');
    }
  }

  /// Android 8+ only: prompts the system's own "add this widget" picker
  /// directly from inside the app, skipping the manual long-press-home-
  /// screen flow. Gate this behind the rewarded ad on Android (see the
  /// Widget Gallery screen) — there is no iOS equivalent (Apple provides no
  /// API to add a widget programmatically), so the iOS button opens the
  /// illustrated tutorial instead.
  static Future<bool> isPinWidgetSupported() async {
    try {
      return await HomeWidget.isRequestPinWidgetSupported() ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<void> requestPinWidget() async {
    try {
      await HomeWidget.requestPinWidget(qualifiedAndroidName: _androidReceiver);
    } catch (error, stackTrace) {
      debugPrint('HomeWidgetService.requestPinWidget failed: $error\n$stackTrace');
    }
  }

  static Future<void> _scheduleUpcomingRefreshes() async {
    final today = DateTime.now();
    final midnights = List.generate(
      _scheduleHorizonDays,
      (i) => DateTime(today.year, today.month, today.day).add(Duration(days: i + 1)),
    );
    for (final receiver in _androidReceivers) {
      await HomeWidget.scheduleWidgetUpdates(midnights, qualifiedAndroidName: receiver);
    }
  }
}
