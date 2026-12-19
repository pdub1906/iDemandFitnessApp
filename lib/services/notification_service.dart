import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

/// Local (on-device) notifications — no server, no APNs, no paid Apple
/// Developer account required. Currently used for one thing: alerting the
/// user when their rest timer finishes while the app is backgrounded,
/// since `Timer.periodic` (and the vibration-on-complete feedback) only
/// runs while the app is in the foreground.
class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  // Fixed ID: only one rest timer is ever active at a time, so scheduling
  // a new one should always replace any previous pending notification.
  static const _restCompleteId = 1001;

  static Future<void> initialize() async {
    if (_initialized) return;
    // Only ever used for a relative delay from "now", never a specific
    // wall-clock time, so the actual device timezone doesn't matter here —
    // TZDateTime.now(tz.UTC).add(delay) still reflects the correct instant.
    tz_data.initializeTimeZones();

    const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(android: androidSettings, iOS: iosSettings),
    );
    _initialized = true;
  }

  /// Requests notification permission — call this from a clear point in the
  /// UI (e.g. the first time a workout starts), not blindly on app launch.
  static Future<void> requestPermission() async {
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  /// Schedules a "rest is over" notification to fire in [delay]. Call
  /// [cancelRestComplete] first if a rest timer is stopped/restarted early.
  static Future<void> scheduleRestComplete(Duration delay) async {
    if (!_initialized) return;
    await _plugin.zonedSchedule(
      id: _restCompleteId,
      title: 'Rest complete',
      body: "Time's up — back to it.",
      scheduledDate: tz.TZDateTime.now(tz.UTC).add(delay),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'rest_timer',
          'Rest Timer',
          channelDescription: 'Alerts when your between-set rest timer finishes',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(presentSound: true),
      ),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> cancelRestComplete() async {
    if (!_initialized) return;
    await _plugin.cancel(id: _restCompleteId);
  }
}
