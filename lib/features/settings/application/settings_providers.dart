import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../data/local/hive/hive_boxes.dart';
import '../../../data/models/settings/user_settings.dart';
import '../../../shared/services/notifications/notification_service.dart';

/// Languages the app ships translations for, in the order they should
/// appear in the language picker. Keep in sync with `l10n/app_*.arb` and
/// `AppLocalizations.supportedLocales`.
const List<Locale> kSupportedLocales = [
  Locale('en'),
  Locale('es'),
  Locale('fr'),
  Locale('de'),
  Locale('it'),
  Locale('pt'),
];

/// Hive-backed user settings (locale override, onboarding state,
/// notification preferences). Mirrors `CountdownPreferencesNotifier`'s
/// read/persist pattern.
class UserSettingsNotifier extends Notifier<UserSettings> {
  Box<UserSettings> get _box => Hive.box<UserSettings>(HiveBoxes.userSettings);

  @override
  UserSettings build() {
    return _box.get(HiveBoxes.userSettingsKey) ?? UserSettings();
  }

  void _persist(UserSettings next) {
    _box.put(HiveBoxes.userSettingsKey, next);
    state = next;
  }

  /// `null` reverts to following the device's language.
  void setLocale(String? localeCode) {
    _persist(state.copyWith(localeCode: localeCode, clearLocale: localeCode == null));
  }

  void setSoundEnabled(bool enabled) => _persist(state.copyWith(soundEnabled: enabled));

  void setAdventReminderEnabled(bool enabled) {
    _persist(state.copyWith(adventReminderEnabled: enabled));
    if (enabled) {
      NotificationService.instance.scheduleAdventReminder(
        hour: state.reminderHour,
        minute: state.reminderMinute,
      );
    } else {
      NotificationService.instance.cancelAdventReminder();
    }
  }

  void setAdventReminderTime(TimeOfDay time) {
    _persist(state.copyWith(adventReminderMinutesSinceMidnight: time.hour * 60 + time.minute));
    if (state.adventReminderEnabled) {
      NotificationService.instance.scheduleAdventReminder(hour: time.hour, minute: time.minute);
    }
  }

  void setNotificationsPermissionRequested(bool requested) {
    _persist(state.copyWith(notificationsPermissionRequested: requested));
  }

  void completeOnboarding() => _persist(state.copyWith(onboardingCompleted: true));
}

final settingsProvider = NotifierProvider<UserSettingsNotifier, UserSettings>(UserSettingsNotifier.new);

/// The locale to force on [MaterialApp], or `null` to let Flutter resolve
/// the device's own locale against [kSupportedLocales].
final localeOverrideProvider = Provider<Locale?>((ref) {
  final code = ref.watch(settingsProvider).localeCode;
  return code == null ? null : Locale(code);
});
