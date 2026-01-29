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
import 'package:permission_handler/permission_handler.dart';
import '/custom_code/actions/notification_service.dart';

Future<bool> syncNotificationWithSystem() async {
  try {
    final bool shouldEnable = FFAppState().Notifications;

    if (shouldEnable) {
      // FFAppState true - systemni ham yoqish kerak
      final status = await Permission.notification.status;

      if (status.isGranted) {
        // Already enabled
        debugPrint('✅ System notifications already enabled');
        return true;
      } else if (status.isDenied) {
        // Request permission
        final result = await Permission.notification.request();

        if (result.isGranted) {
          debugPrint('✅ System notifications enabled');
          return true;
        } else {
          // Permission denied - FFAppState ni ham false qilish
          FFAppState().update(() {
            FFAppState().Notifications = false;
          });
          debugPrint('⚠️ Permission denied - FFAppState updated to false');
          return false;
        }
      } else if (status.isPermanentlyDenied) {
        // Permanently denied - settings ga olib borish
        FFAppState().update(() {
          FFAppState().Notifications = false;
        });
        await openAppSettings();
        debugPrint('⚠️ Opening settings - permission permanently denied');
        return false;
      }
    } else {
      // FFAppState false - system notifications ni ham o'chirish
      await NotificationService.initialize();

      // Cancel all pending notifications
      final FlutterLocalNotificationsPlugin notifications =
          FlutterLocalNotificationsPlugin();
      await notifications.cancelAll();

      debugPrint('🔕 All notifications cancelled');
      return true;
    }

    return false;
  } catch (e) {
    debugPrint('❌ Error syncing notifications: $e');
    return false;
  }
}
