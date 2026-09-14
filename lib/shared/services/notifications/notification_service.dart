import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Wraps `flutter_local_notifications` for the one notification this app
/// sends: the daily "today's advent door is open" reminder, at the time the
/// user picked during onboarding (or later changed in Settings).
class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final _plugin = FlutterLocalNotificationsPlugin();
  bool _initialized = false;

  static const _channelId = 'advent_reminder';
  static const _channelName = 'Advent calendar reminder';
  static const _notificationId = 100;
  // One id per one-shot notification in a scheduled batch (see
  // scheduleAdventReminder) — 24 covers every remaining day through Dec 24
  // from any point in the window, with margin to spare.
  static const _maxAdventNotifications = 24;

  Future<void> init() async {
    if (_initialized) return;
    tz_data.initializeTimeZones();
    // No native timezone plugin is wired up, so approximate the device's
    // zone as a fixed UTC offset (no DST transitions) rather than pulling
    // in another platform channel just for this. Good enough for a
    // once-a-day reminder; worst case it's off by an hour around a DST
    // change.
    final offset = DateTime.now().timeZoneOffset;
    final etcName = 'Etc/GMT${offset.isNegative ? '+' : '-'}${offset.abs().inHours}';
    try {
      tz.setLocalLocation(tz.getLocation(etcName));
    } catch (_) {
      tz.setLocalLocation(tz.UTC);
    }

    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
    _initialized = true;
  }

  /// Requests the OS notification permission (POST_NOTIFICATIONS on Android
  /// 13+; a no-op grant on older Android). Returns whether it ended up
  /// granted.
  Future<bool> requestPermission() async {
    final status = await Permission.notification.request();
    return status.isGranted;
  }

  Future<bool> isPermissionGranted() => Permission.notification.isGranted;

  /// (Re)schedules the daily reminder for [hour]:[minute]: one *one-shot*
  /// notification per remaining day in the Dec 1–24 advent window, starting
  /// today if today is already inside it.
  ///
  /// Deliberately NOT a single [DateTimeComponents.time]-repeating alarm
  /// (the previous approach): that repeats forever at the OS level with
  /// nothing to stop it, so a user who doesn't reopen the app after Dec 24
  /// kept getting "today's advent door is waiting" every day through the
  /// entire off-season. A bounded batch of one-shot alarms instead just
  /// runs out on its own once December ends — nothing needs to cancel it.
  ///
  /// Call this again on every cold start while the reminder is enabled, so
  /// next year's Dec 1–24 batch gets (re)armed once the app is reopened.
  Future<void> scheduleAdventReminder({required int hour, required int minute}) async {
    await init();
    await cancelAdventReminder();

    var occurrence = _nextAdventOccurrence(DateTime.now(), hour, minute);
    var index = 0;
    while (occurrence.day <= 24 && index < _maxAdventNotifications) {
      await _plugin.zonedSchedule(
        id: _notificationId + index,
        title: 'Christmas Countdown',
        body: "Today's advent door is waiting for you 🎄",
        scheduledDate: tz.TZDateTime.from(occurrence, tz.local),
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            _channelId,
            _channelName,
            channelDescription: 'One reminder a day during December to open today\'s advent door.',
            importance: Importance.defaultImportance,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      );
      index++;
      occurrence = occurrence.add(const Duration(days: 1));
    }
  }

  Future<void> cancelAdventReminder() async {
    await init();
    for (var i = 0; i < _maxAdventNotifications; i++) {
      await _plugin.cancel(id: _notificationId + i);
    }
  }

  DateTime _nextAdventOccurrence(DateTime now, int hour, int minute) {
    DateTime candidate(int year) => DateTime(year, 12, 1, hour, minute);

    final windowStartThisYear = candidate(now.year);
    final windowEndThisYear = DateTime(now.year, 12, 24, 23, 59);

    if (now.isBefore(windowStartThisYear)) return windowStartThisYear;
    if (!now.isAfter(windowEndThisYear)) {
      final today = DateTime(now.year, now.month, now.day, hour, minute);
      return today.isAfter(now) ? today : today.add(const Duration(days: 1));
    }
    return candidate(now.year + 1);
  }
}
