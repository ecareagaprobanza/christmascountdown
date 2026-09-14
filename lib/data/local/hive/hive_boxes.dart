import 'package:hive_flutter/hive_flutter.dart';

import '../../models/advent/advent_progress.dart';
import '../../models/countdown/countdown_preferences.dart';
import '../../models/settings/user_settings.dart';
import '../../models/wishlist/prep_item.dart';

/// Central place for Hive box names/keys and startup init, so every feature
/// opens boxes the same way instead of duplicating box-name strings.
abstract final class HiveBoxes {
  static const String countdownPreferences = 'countdown_preferences_box';
  static const String adventProgress = 'advent_progress_box';
  static const String userSettings = 'user_settings_box';
  static const String wishlist = 'wishlist_box';

  /// Fixed keys for the "singleton" records stored one-per-box.
  static const String countdownPreferencesKey = 'preferences';
  static const String userSettingsKey = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();
    await _registerAdaptersAndOpenBoxes();
  }

  /// Test-only entry point: callers provide their own storage directory
  /// (e.g. a temp dir) via `Hive.init(path)` before calling this, since
  /// [Hive.initFlutter] resolves its directory through a path_provider
  /// platform channel that isn't available in widget tests.
  static Future<void> initForTesting() => _registerAdaptersAndOpenBoxes();

  static Future<void> _registerAdaptersAndOpenBoxes() async {
    Hive.registerAdapter(CountdownPreferencesAdapter());
    Hive.registerAdapter(AdventProgressAdapter());
    Hive.registerAdapter(UserSettingsAdapter());
    Hive.registerAdapter(PrepItemAdapter());

    await Future.wait([
      Hive.openBox<CountdownPreferences>(countdownPreferences),
      Hive.openBox<AdventProgress>(adventProgress),
      Hive.openBox<UserSettings>(userSettings),
      Hive.openBox<PrepItem>(wishlist),
    ]);
  }
}
