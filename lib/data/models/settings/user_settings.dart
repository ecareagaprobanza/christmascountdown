import 'package:hive/hive.dart';

/// Singleton-ish settings record (one instance lives in the settings box
/// under a fixed key). Covers onboarding state, notification prefs, and
/// premium status. See the note in `countdown_preferences.dart` re:
/// hand-written adapters.
class UserSettings extends HiveObject {
  UserSettings({
    this.localeCode,
    this.onboardingCompleted = false,
    this.adventReminderEnabled = true,
    this.adventReminderMinutesSinceMidnight = 9 * 60,
    this.notificationsPermissionRequested = false,
    this.soundEnabled = true,
    this.isPremium = false,
    this.launchCount = 0,
  });

  /// `null` means "follow the device's language" (auto-detect, falling
  /// back to English for unsupported locales). Non-null is an explicit
  /// user override chosen in Settings, e.g. `'fr'`.
  String? localeCode;
  bool onboardingCompleted;

  /// Whether the user wants the daily "today's door is open" reminder
  /// during December, independent of whether OS permission was granted.
  bool adventReminderEnabled;

  /// Stored as minutes-since-midnight (e.g. 9:00 AM = 540) since
  /// [TimeOfDay] isn't natively Hive-serializable.
  int adventReminderMinutesSinceMidnight;

  bool notificationsPermissionRequested;
  bool soundEnabled;
  bool isPremium;

  /// Cold-start count, used to gate the native "rate this app" prompt (see
  /// `ReviewPromptService`) to launch #2 onward — never the very first
  /// launch, before the user has had a chance to actually use the app.
  int launchCount;

  int get reminderHour => adventReminderMinutesSinceMidnight ~/ 60;
  int get reminderMinute => adventReminderMinutesSinceMidnight % 60;

  UserSettings copyWith({
    String? localeCode,
    bool clearLocale = false,
    bool? onboardingCompleted,
    bool? adventReminderEnabled,
    int? adventReminderMinutesSinceMidnight,
    bool? notificationsPermissionRequested,
    bool? soundEnabled,
    bool? isPremium,
    int? launchCount,
  }) {
    return UserSettings(
      localeCode: clearLocale ? null : (localeCode ?? this.localeCode),
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      adventReminderEnabled: adventReminderEnabled ?? this.adventReminderEnabled,
      adventReminderMinutesSinceMidnight:
          adventReminderMinutesSinceMidnight ?? this.adventReminderMinutesSinceMidnight,
      notificationsPermissionRequested:
          notificationsPermissionRequested ?? this.notificationsPermissionRequested,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      isPremium: isPremium ?? this.isPremium,
      launchCount: launchCount ?? this.launchCount,
    );
  }
}

class UserSettingsAdapter extends TypeAdapter<UserSettings> {
  @override
  final int typeId = 2;

  @override
  UserSettings read(BinaryReader reader) {
    final count = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < count; i++) reader.readByte(): reader.read(),
    };
    return UserSettings(
      localeCode: fields[0] as String?,
      onboardingCompleted: fields[1] as bool? ?? false,
      adventReminderEnabled: fields[2] as bool? ?? true,
      adventReminderMinutesSinceMidnight: fields[3] as int? ?? 9 * 60,
      notificationsPermissionRequested: fields[4] as bool? ?? false,
      soundEnabled: fields[5] as bool? ?? true,
      isPremium: fields[6] as bool? ?? false,
      launchCount: fields[7] as int? ?? 0,
    );
  }

  @override
  void write(BinaryWriter writer, UserSettings obj) {
    writer
      ..writeByte(8)
      ..writeByte(0)
      ..write(obj.localeCode)
      ..writeByte(1)
      ..write(obj.onboardingCompleted)
      ..writeByte(2)
      ..write(obj.adventReminderEnabled)
      ..writeByte(3)
      ..write(obj.adventReminderMinutesSinceMidnight)
      ..writeByte(4)
      ..write(obj.notificationsPermissionRequested)
      ..writeByte(5)
      ..write(obj.soundEnabled)
      ..writeByte(6)
      ..write(obj.isPremium)
      ..writeByte(7)
      ..write(obj.launchCount);
  }
}
