import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/constants/app_constants.dart';
import '../../../data/local/hive/hive_boxes.dart';
import '../../../data/models/advent/advent_progress.dart';
import '../../countdown/application/countdown_providers.dart';

/// Hive-backed progress for the *current calendar year's* Advent Calendar.
/// A fresh [AdventProgress] record is created automatically the first time
/// a given year is touched, so the calendar naturally "resets" every
/// December with no migration step.
class AdventProgressNotifier extends Notifier<AdventProgress> {
  Box<AdventProgress> get _box => Hive.box<AdventProgress>(HiveBoxes.adventProgress);

  int get _year => DateTime.now().year;

  @override
  AdventProgress build() {
    // Pure read — see the note in CountdownPreferencesNotifier.build() re:
    // why `build()` must never trigger an unawaited `Box.put`.
    return _box.get(_year.toString()) ?? AdventProgress(year: _year);
  }

  void openDoor(int day) {
    if (state.isOpened(day)) return;
    final next = AdventProgress(
      year: state.year,
      openedDayEpochMs: Map.of(state.openedDayEpochMs)..[day] = DateTime.now().millisecondsSinceEpoch,
      miniGameCompleted: Map.of(state.miniGameCompleted),
    );
    _box.put(_year.toString(), next);
    // A genuinely new instance (not a mutation of the old one) so Riverpod's
    // identity-based change detection actually notifies watchers.
    state = next;
  }

  void markMiniGameCompleted(int day) {
    final next = AdventProgress(
      year: state.year,
      openedDayEpochMs: Map.of(state.openedDayEpochMs),
      miniGameCompleted: Map.of(state.miniGameCompleted)..[day] = true,
    );
    _box.put(_year.toString(), next);
    state = next;
  }
}

final adventProgressProvider = NotifierProvider<AdventProgressNotifier, AdventProgress>(
  AdventProgressNotifier.new,
);

/// Today's door number (1-25), or null outside the Dec 1-25 window — doors
/// beyond today stay locked, per spec, so screens compare against this.
final todayDoorNumberProvider = Provider<int?>((ref) {
  final now = ref.watch(nowProvider).value ?? DateTime.now();
  if (!AppConstants.isAdventSeason(now)) return null;
  return now.day;
});
