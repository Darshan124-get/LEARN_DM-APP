import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;
import 'dart:io';
import 'dart:math';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  // Notification IDs
  static const int dailyReminderId = 0;
  static const int smartAutoReminderId = 100;

  Future<void> init() async {
    tzData.initializeTimeZones();
    final String timeZoneName = DateTime.now().timeZoneName;
    try {
      tz.setLocalLocation(tz.getLocation(timeZoneName));
    } catch (_) {
      final offset = DateTime.now().timeZoneOffset;
      final hours = offset.inHours;
      try {
        tz.setLocalLocation(tz.getLocation('Etc/GMT${hours <= 0 ? '+${-hours}' : '-$hours'}'));
      } catch (_) {
        tz.setLocalLocation(tz.getLocation('Asia/Kolkata'));
      }
    }

    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/launcher_icon');
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notificationsPlugin.initialize(settings);

    if (Platform.isAndroid) {
      final androidPlugin = _notificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      await androidPlugin?.requestNotificationsPermission();
      await androidPlugin?.requestExactAlarmsPermission();
    }
  }

  /// Original daily reminder (set by user)
  Future<void> scheduleDailyNotification(int hour, int minute) async {
    await _notificationsPlugin.cancel(dailyReminderId);

    await _notificationsPlugin.zonedSchedule(
      dailyReminderId,
      'Time to Learn! 🚀',
      'Keep your streak alive. Continue your Digital Marketing journey now!',
      _nextInstanceOfTime(hour, minute),
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'daily_reminder',
          'Daily Reminders',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/launcher_icon',
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  /// NEW: Smart Auto-Reminder
  /// This is scheduled for "tomorrow" every time the app opens.
  /// If the app isn't opened tomorrow, it fires.
  Future<void> scheduleSmartAutoReminder({int hour = 18, int minute = 0}) async {
    await _notificationsPlugin.cancel(smartAutoReminderId);

    final messages = [
      {
        'title': '📚 Learn today\'s topic',
        'body': '🏃 Keep your streak alive — open the app!'
      },
      {
        'title': '🔥 Keep your streak alive',
        'body': '🚀 10 min learning = big growth. Start now!'
      },
      {
        'title': '🚀 Daily Goal Reminder',
        'body': 'Don\'t let your progress slip. One topic a day!'
      }
    ];

    final random = Random();
    final msg = messages[random.nextInt(messages.length)];

    // Schedule for tomorrow at the fixed time
    final now = tz.TZDateTime.now(tz.local);
    var scheduledDate = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    
    // Always schedule for the NEXT day so it doesn't fire immediately if it's already past the time today
    scheduledDate = scheduledDate.add(const Duration(days: 1));

    await _notificationsPlugin.zonedSchedule(
      smartAutoReminderId,
      msg['title']!,
      msg['body']!,
      scheduledDate,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'smart_reminder',
          'Smart Learning Reminders',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@mipmap/launcher_icon',
          styleInformation: BigTextStyleInformation(''),
        ),
        iOS: DarwinNotificationDetails(),
      ),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> cancelNotification(int id) async {
    await _notificationsPlugin.cancel(id);
  }

  Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduledDate = tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduledDate.isBefore(now)) {
      scheduledDate = scheduledDate.add(const Duration(days: 1));
    }
    return scheduledDate;
  }
}
