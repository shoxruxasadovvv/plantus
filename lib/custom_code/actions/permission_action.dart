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

import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/foundation.dart'; // kIsWeb
import 'dart:io' show Platform;

Future permissionAction() async {
  if (kIsWeb) {
    // 🌐 Web’da notification permission Flutter orqali so‘ralmaydi
    return;
  }

  await Permission.notification.request();
  await Permission.scheduleExactAlarm.request();

  final FlutterLocalNotificationsPlugin notifications =
      FlutterLocalNotificationsPlugin();
  final iosPlugin = notifications.resolvePlatformSpecificImplementation<
      IOSFlutterLocalNotificationsPlugin>();

  if (iosPlugin != null) {
    await iosPlugin.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
      critical: false,
    );
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
