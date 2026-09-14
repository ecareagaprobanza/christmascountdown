import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/models/countdown/countdown_enums.dart';
import '../../../features/countdown/application/countdown_providers.dart';
import '../../../features/countdown/domain/countdown_status.dart';
import '../../../features/settings/application/settings_providers.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'home_widget_service.dart';

/// Wires [HomeWidgetService] up to the countdown target and the app's
/// locale. Call [HomeWidgetSync.attach] unconditionally near the top of the
/// app root widget's `build()` (see `app.dart`) — like any `ref.listen`
/// call, Riverpod keeps this as a single subscription for the life of that
/// element rather than re-registering on every rebuild.
///
/// Deliberately built on [countdownPreferencesProvider]'s `target` field,
/// not [countdownStatusProvider]: that provider recomputes every second
/// (for the on-screen digits) and syncing the native widget that often
/// would be pointless disk/IPC churn for a value that only actually needs
/// a same-day refresh. Also re-syncs on [localeOverrideProvider] changes
/// (the in-app language picker), since every string pushed to the native
/// widgets is localized here — see `HomeWidgetService.sync`'s doc comment.
abstract final class HomeWidgetSync {
  static void attach(WidgetRef ref) {
    // `WidgetRef.listen` has no `fireImmediately` option (only
    // `listenManual`, which isn't build()-safe) — so the initial sync is
    // an explicit call here, and the listeners below only cover changes
    // after that.
    _sync(ref);
    ref.listen(countdownPreferencesProvider.select((p) => p.target), (previous, next) => _sync(ref));
    ref.listen(localeOverrideProvider, (previous, next) => _sync(ref));
  }

  static void _sync(WidgetRef ref) {
    final target = ref.read(countdownPreferencesProvider).target;
    final status = CountdownStatus.compute(DateTime.now(), target);

    _resolveLocale(ref.read(localeOverrideProvider)).then((locale) async {
      final l10n = await AppLocalizations.delegate.load(locale);
      // `adventTreeDoorOpenToday` takes an int placeholder; this sentinel
      // is distinctive enough that a plain string replace can turn the
      // fully-substituted sentence back into a template the native side
      // fills in with the *actually current* door number on every refresh
      // (see the key doc comment in HomeWidgetService for why).
      const sentinel = 8675309;
      final doorTemplate = l10n.adventTreeDoorOpenToday(sentinel).replaceFirst('$sentinel', '%d');
      final label = target == CountdownTarget.christmasEve ? l10n.christmasEve : l10n.christmasDay;

      await HomeWidgetService.sync(
        targetDate: status.targetDate,
        targetLabel: label,
        localeCode: locale.languageCode,
        labelDaysCaption: l10n.widgetsPreviewDaysToGo,
        labelAdventDoorTemplate: doorTemplate,
        labelAdventNotStarted: l10n.adventOpensDec1,
        labelCelebration: l10n.merryChristmas,
        labelNotConfigured: l10n.widgetNotConfigured,
      );
    });
  }

  /// Mirrors `MaterialApp.localeResolutionCallback` in `app.dart` so the
  /// native widgets always show text in the same language the in-app UI
  /// resolved to, whether or not the user picked an explicit override.
  static Future<Locale> _resolveLocale(Locale? override) async {
    if (override != null) return override;
    final deviceLocale = PlatformDispatcher.instance.locale;
    for (final locale in AppLocalizations.supportedLocales) {
      if (locale.languageCode == deviceLocale.languageCode) return locale;
    }
    return const Locale('en');
  }
}
