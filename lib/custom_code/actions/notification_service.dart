// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

Future notificationService() async {}

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    try {
      tz.initializeTimeZones();

      const AndroidInitializationSettings androidSettings =
          AndroidInitializationSettings('@mipmap/ic_launcher');

      const DarwinInitializationSettings iosSettings =
          DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      );

      const InitializationSettings initSettings = InitializationSettings(
        android: androidSettings,
        iOS: iosSettings,
      );

      await _notifications.initialize(
        initSettings,
        onDidReceiveNotificationResponse: _onNotificationTap,
        onDidReceiveBackgroundNotificationResponse: _onNotificationTap,
      );

      await _notifications
          .resolvePlatformSpecificImplementation<
              IOSFlutterLocalNotificationsPlugin>()
          ?.requestPermissions(
            alert: true,
            badge: true,
            sound: true,
          );

      _initialized = true;
      debugPrint('✅ Notifications initialized');
    } catch (e) {
      debugPrint('❌ Notification init error: $e');
    }
  }

  static Future<void> _onNotificationTap(NotificationResponse response) async {
    debugPrint('Notification tapped: ${response.id}');
  }

  static Future<bool> createNotification({
    required int notificationId,
    required String title,
    required String body,
    required DateTime scheduleTime,
  }) async {
    // CHECK: FFAppState notification enabled yoki yo'qligini tekshirish
    if (!FFAppState().Notifications) {
      debugPrint('⚠️ Notifications disabled in FFAppState');
      return false;
    }

    try {
      if (!_initialized) await initialize();

      if (scheduleTime.isBefore(DateTime.now())) {
        debugPrint('⚠️ Schedule time is in the past');
        return false;
      }

      const AndroidNotificationDetails androidDetails =
          AndroidNotificationDetails(
        'plant_care_channel',
        'Plant Care Reminders',
        channelDescription: 'Notifications for plant care',
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      );

      const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentBadge: true,
        presentSound: true,
      );

      const NotificationDetails details = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _notifications.zonedSchedule(
        notificationId,
        title,
        body,
        tz.TZDateTime.from(scheduleTime, tz.local),
        details,
        androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time,
      );

      debugPrint('✅ Notification scheduled: #$notificationId at $scheduleTime');
      return true;
    } catch (e) {
      debugPrint('❌ Create notification error: $e');
      return false;
    }
  }

  static Future<void> cancelNotification(int notificationId) async {
    try {
      await _notifications.cancel(notificationId);
      debugPrint('🗑️ Notification cancelled: $notificationId');
    } catch (e) {
      debugPrint('❌ Cancel error: $e');
    }
  }

  static Future<void> cancelPlantNotifications(int plantId) async {
    try {
      for (int i = 0; i < 6; i++) {
        await cancelNotification((plantId * 10) + i);
      }
      debugPrint('🗑️ All notifications cancelled for plant: $plantId');
    } catch (e) {
      debugPrint('❌ Cancel all error: $e');
    }
  }

  static Future<void> cancelAllNotifications() async {
    try {
      if (!_initialized) await initialize();
      await _notifications.cancelAll();
      debugPrint('🗑️ All notifications cancelled');
    } catch (e) {
      debugPrint('❌ Cancel all error: $e');
    }
  }

  static int getCareTypeIndex(String careType) {
    const careTypes = {
      'watering': 0,
      'fertilize': 1,
      'repotting': 2,
      'pruning': 3,
      'humidity': 4,
      'soilcheck': 5,
    };
    return careTypes[careType.toLowerCase()] ?? -1;
  }

  static String getCareTypeEmoji(String careType) {
    const emojis = {
      'watering': '💧',
      'fertilize': '🌱',
      'repotting': '🪴',
      'pruning': '✂️',
      'humidity': '💦',
      'soilcheck': '🌿',
    };
    return emojis[careType.toLowerCase()] ?? '🌸';
  }

  static Future<void> showInstantNotification({
    required String title,
    required String body,
  }) async {
    // CHECK: FFAppState notification enabled yoki yo'qligini tekshirish
    if (!FFAppState().Notifications) {
      debugPrint('⚠️ Notifications disabled in FFAppState');
      return;
    }

    try {
      if (!_initialized) await initialize();

      const androidDetails = AndroidNotificationDetails(
        'system_updates_channel',
        'System Updates',
        channelDescription: 'System notification updates',
        importance: Importance.high,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      );

      const iosDetails = DarwinNotificationDetails(
        presentAlert: true,
        presentSound: true,
        presentBadge: true,
      );

      const details = NotificationDetails(
        android: androidDetails,
        iOS: iosDetails,
      );

      await _notifications.show(
        DateTime.now().millisecondsSinceEpoch.remainder(100000),
        title,
        body,
        details,
      );

      debugPrint('✅ Instant notification shown');
    } catch (e) {
      debugPrint('❌ Instant notification error: $e');
    }
  }
}
