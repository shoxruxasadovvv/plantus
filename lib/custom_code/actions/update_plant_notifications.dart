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

import '/custom_code/actions/notification_service.dart';

Future<bool> updatePlantNotifications(GardenRow gardenRow) async {
  try {
    final plantId = gardenRow.id;

    // First, cancel all existing notifications for this plant
    await NotificationService.cancelPlantNotifications(plantId);
    debugPrint('Cancelled old notifications for plant: $plantId');

    // Then, setup new notifications
    final success = await setupPlantNotifications(gardenRow);

    if (success) {
      debugPrint('Successfully updated notifications for plant: $plantId');
    } else {
      debugPrint('Failed to update notifications for plant: $plantId');
    }

    return success;
  } catch (e) {
    debugPrint('Error updating plant notifications: $e');
    return false;
  }
}
