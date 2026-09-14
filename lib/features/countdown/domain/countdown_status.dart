import '../../../core/constants/app_constants.dart';
import '../../../data/models/countdown/countdown_enums.dart';

/// Pure calculation of "time remaining until Christmas (or Christmas Eve)",
/// including the special all-day celebration state on Dec 25. Kept free of
/// Riverpod/Flutter so it's trivially unit-testable.
class CountdownStatus {
  const CountdownStatus({
    required this.now,
    required this.targetDate,
    required this.remaining,
    required this.isCelebrationDay,
  });

  factory CountdownStatus.compute(DateTime now, CountdownTarget target) {
    // Dec 25, all day: show the celebration state regardless of target
    // (Christmas Eve target has already "arrived" by then too). Dec 24 is
    // *also* celebration, but only for the Christmas Eve target — its own
    // targetDate is Dec 24 00:00, so without this, the instant midnight
    // hits, `now.isBefore(targetDate)` goes false and the countdown would
    // roll straight to *next year's* Eve for the entire day it's supposed
    // to be celebrating.
    final isCelebrationDay =
        now.month == 12 && (now.day == 25 || (target == CountdownTarget.christmasEve && now.day == 24));

    var targetDate = target == CountdownTarget.christmasEve
        ? AppConstants.christmasEve(now.year)
        : AppConstants.christmasDay(now.year);

    // If this year's target has already passed, count down to next year's.
    if (!now.isBefore(targetDate) && !isCelebrationDay) {
      targetDate = target == CountdownTarget.christmasEve
          ? AppConstants.christmasEve(now.year + 1)
          : AppConstants.christmasDay(now.year + 1);
    }

    final remaining = isCelebrationDay ? Duration.zero : targetDate.difference(now);

    return CountdownStatus(
      now: now,
      targetDate: targetDate,
      remaining: remaining,
      isCelebrationDay: isCelebrationDay,
    );
  }

  final DateTime now;
  final DateTime targetDate;
  final Duration remaining;
  final bool isCelebrationDay;

  int get days => remaining.inDays;
  int get hours => remaining.inHours % 24;
  int get minutes => remaining.inMinutes % 60;
  int get seconds => remaining.inSeconds % 60;
}
