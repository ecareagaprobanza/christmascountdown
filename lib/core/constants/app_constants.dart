/// App-wide constants that aren't user preferences (those live in
/// [UserSettings]/[CountdownPreferences] Hive models instead).
abstract final class AppConstants {
  static const String appName = 'Christmas Countdown';
  static const String androidPackageName = 'com.tostoapps.christmas.countdown.christmascountdown';

  static const String privacyPolicyUrl = 'https://perfumeland.eu/christmascountdown/privacy-policy.html';
  static const String termsOfServiceUrl = 'https://perfumeland.eu/christmascountdown/terms.html';
  static const String supportEmail = 'support@appseneko.com';

  static String playStoreUrl({String? packageName}) =>
      'https://play.google.com/store/apps/details?id=${packageName ?? androidPackageName}';

  /// Christmas Day, local time, for a given year.
  static DateTime christmasDay(int year) => DateTime(year, 12, 25);

  /// Christmas Eve, local time, for a given year.
  static DateTime christmasEve(int year) => DateTime(year, 12, 24);

  /// Advent Calendar door count. 24 (Dec 1-24) is the traditional count;
  /// some competitors ship a 25th "Christmas Day" bonus door, hence
  /// `adventDoorCountWithBonus`.
  static const int adventDoorCount = 24;
  static const int adventDoorCountWithBonus = 25;

  /// Advent Calendar is only active Dec 1 - Dec 25.
  static bool isAdventSeason(DateTime now) => now.month == 12 && now.day <= 25;

  /// Daily local reminder notifications only fire during this window, per
  /// spec ("no daily local notifications 11 months a year").
  static bool isAdventReminderWindow(DateTime now) => isAdventSeason(now);
}
