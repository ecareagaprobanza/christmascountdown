import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../data/local/hive/hive_boxes.dart';
import '../../../data/models/countdown/countdown_enums.dart';
import '../../../data/models/countdown/countdown_preferences.dart';
import '../domain/countdown_status.dart';

/// Emits the current time once immediately, then once a second — the single
/// clock every countdown-driven widget watches, so all of them tick in
/// lockstep off one timer instead of each starting their own.
final nowProvider = StreamProvider<DateTime>((ref) async* {
  yield DateTime.now();
  yield* Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now());
});

/// Hive-backed preferences (target holiday, display style, background
/// scene, color theme, snow density, reduce motion). Reads/writes the
/// singleton record in [HiveBoxes.countdownPreferences] directly so
/// personalization choices persist offline with no extra plumbing.
class CountdownPreferencesNotifier extends Notifier<CountdownPreferences> {
  Box<CountdownPreferences> get _box => Hive.box<CountdownPreferences>(HiveBoxes.countdownPreferences);

  @override
  CountdownPreferences build() {
    // Pure read — no disk write here. `Box.get` is synchronous (the box is
    // already fully loaded in memory once `openBox` completes), so this
    // has no I/O side effect. Persisting a freshly-created default is
    // deferred to first use (see `_persist`), which also avoids Riverpod's
    // `build()` triggering unawaited disk writes.
    return _box.get(HiveBoxes.countdownPreferencesKey) ?? CountdownPreferences();
  }

  void _persist(CountdownPreferences next) {
    _box.put(HiveBoxes.countdownPreferencesKey, next);
    state = next;
  }

  void setTarget(CountdownTarget target) => _persist(state.copyWith(target: target));
  void setDisplayStyle(CountdownDisplayStyle style) => _persist(state.copyWith(displayStyle: style));
  void setBackgroundScene(BackgroundScene scene) => _persist(state.copyWith(backgroundScene: scene));
  void setColorTheme(CountdownColorTheme theme) => _persist(state.copyWith(colorTheme: theme));
  void setSnowDensity(SnowDensity density) => _persist(state.copyWith(snowDensity: density));
  void setReduceMotion(bool reduceMotion) => _persist(state.copyWith(reduceMotion: reduceMotion));
}

final countdownPreferencesProvider = NotifierProvider<CountdownPreferencesNotifier, CountdownPreferences>(
  CountdownPreferencesNotifier.new,
);

/// The computed countdown, recalculated every tick of [nowProvider] against
/// the user's chosen target. Falls back to a Dec-25-of-this-year snapshot
/// while the first tick is still loading (effectively instant).
final countdownStatusProvider = Provider<CountdownStatus>((ref) {
  final now = ref.watch(nowProvider).value ?? DateTime.now();
  final target = ref.watch(countdownPreferencesProvider).target;
  return CountdownStatus.compute(now, target);
});
