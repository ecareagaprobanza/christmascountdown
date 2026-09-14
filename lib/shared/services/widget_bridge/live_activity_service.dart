import 'package:flutter/foundation.dart';
import 'package:live_activities/live_activities.dart';

import '../../../features/countdown/domain/countdown_status.dart';

/// iOS 16.1+ Live Activity (Lock Screen + Dynamic Island) bridge.
///
/// This is intentionally **not** auto-started on every app launch the way
/// [HomeWidgetService] is: Apple's guidance treats Live Activities as
/// tracking a *short, imminent* event (a delivery, a flight, a timer), not
/// a months-long countdown — starting one in September for "112 days to
/// Christmas" would be inappropriate UX and is the kind of thing that gets
/// an app flagged in review. [isEligibleToStart] gates it to the last
/// week before the target date; wire the actual start/stop call to a user
/// action (e.g. a "Live Activity Countdown" toggle in Settings/Personalization)
/// once that screen exists, not to app boot.
///
/// Requires, on the iOS side (Xcode, on a Mac — see
/// `ios/WidgetExtension/README.md`): the Widget Extension target with
/// `NSSupportsLiveActivities` set in the main app's Info.plist, and the
/// same App Group configured on both targets.
abstract final class LiveActivityService {
  static const String _appGroupId = 'group.com.appseneko.christmascountdown';
  static const String _activityId = 'christmas_countdown_activity';

  /// How close to the target date a Live Activity becomes offerable.
  static const Duration eligibilityWindow = Duration(days: 7);

  static final LiveActivities _liveActivities = LiveActivities();
  static bool _initialized = false;
  static String? _currentActivityId;

  static bool isEligibleToStart(CountdownStatus status) {
    return !status.isCelebrationDay && status.remaining <= eligibilityWindow;
  }

  static Future<void> _ensureInitialized() async {
    if (_initialized) return;
    await _liveActivities.init(appGroupId: _appGroupId);
    _initialized = true;
  }

  static Future<void> startOrUpdate(CountdownStatus status) async {
    // Best-effort, like HomeWidgetService.sync: the iOS Widget Extension
    // target this depends on isn't wired into the Xcode project yet (see
    // the class doc), so every plugin call here can fail — that must never
    // crash whatever caller eventually wires this up to a UI action.
    try {
      await _ensureInitialized();
      final data = <String, dynamic>{
        'targetEpochMs': status.targetDate.millisecondsSinceEpoch,
        'days': status.days,
        'hours': status.hours,
      };

      if (_currentActivityId == null) {
        _currentActivityId = await _liveActivities.createActivity(_activityId, data);
      } else {
        await _liveActivities.updateActivity(_currentActivityId!, data);
      }
    } catch (error, stackTrace) {
      debugPrint('LiveActivityService.startOrUpdate failed: $error\n$stackTrace');
    }
  }

  static Future<void> end() async {
    if (_currentActivityId == null) return;
    try {
      await _liveActivities.endActivity(_currentActivityId!);
    } catch (error, stackTrace) {
      debugPrint('LiveActivityService.end failed: $error\n$stackTrace');
    }
    _currentActivityId = null;
  }
}
