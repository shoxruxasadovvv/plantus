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

Future<bool> setupPlantNotifications(GardenRow gardenRow) async {
  try {
    // Initialize notification service
    await NotificationService.initialize();

    // Get plant info
    final plantId = gardenRow.id;
    final plantName = gardenRow.name ?? 'Your plant';
    final customCarePlan = gardenRow.customcareplan;

    if (customCarePlan == null) {
      debugPrint('No care plan found for plant: $plantName');
      return false;
    }

    // Care types to check
    final careTypes = [
      'watering',
      'fertilize',
      'repotting',
      'pruning',
      'humidity',
      'soilcheck'
    ];

    int scheduledCount = 0;

    // Process each care type
    for (String careType in careTypes) {
      try {
        final careData = customCarePlan[careType];

        if (careData == null || careData is! Map) {
          debugPrint('No data for $careType');
          continue;
        }

        // Get repeat type
        final repeatType = careData['repeat'];

        if (repeatType == null || repeatType == 'NotSet') {
          debugPrint('$careType is not set');
          continue;
        }

        // Get schedule time
        DateTime? scheduleTime = _getScheduleTime(careData, repeatType);

        if (scheduleTime == null) {
          debugPrint('Could not determine schedule time for $careType');
          continue;
        }

        // Create notification
        final careTypeIndex = NotificationService.getCareTypeIndex(careType);
        final notificationId = plantId * 10 + careTypeIndex;
        final emoji = NotificationService.getCareTypeEmoji(careType);

        final success = await NotificationService.createNotification(
          notificationId: notificationId,
          title: '$emoji ${_formatCareType(careType)} Time!',
          body: 'Time to ${_formatCareType(careType).toLowerCase()} $plantName',
          scheduleTime: scheduleTime,
        );

        if (success) {
          scheduledCount++;
          debugPrint('Scheduled $careType for $plantName at $scheduleTime');
        }
      } catch (e) {
        debugPrint('Error processing $careType: $e');
      }
    }

    debugPrint(
        'Successfully scheduled $scheduledCount notifications for $plantName');
    return scheduledCount > 0;
  } catch (e) {
    debugPrint('Error setting up plant notifications: $e');
    return false;
  }
}

// Helper: Get schedule time based on repeat type
DateTime? _getScheduleTime(Map<dynamic, dynamic> careData, String repeatType) {
  try {
    final now = DateTime.now();

    if (repeatType == 'Custom') {
      // Use customRepeat value
      final customRepeat = careData['customRepeat'];
      if (customRepeat == null || customRepeat is! Map) return null;

      final value = customRepeat['value'] ?? 1;
      final type = customRepeat['type'] ?? 'day';

      // Get base time from 'time' or 'date' field
      DateTime baseTime = _parseDateTime(careData['time'] ?? careData['date']);

      // Calculate next occurrence
      return _calculateNextOccurrence(baseTime, value, type);
    } else {
      // Standard repeat types
      DateTime baseTime = _parseDateTime(careData['time'] ?? careData['date']);

      switch (repeatType) {
        case 'Everyday':
          return _calculateNextOccurrence(baseTime, 1, 'day');
        case 'Everyweek':
          return _calculateNextOccurrence(baseTime, 1, 'week');
        case 'Everymonth':
          return _calculateNextOccurrence(baseTime, 1, 'month');
        default:
          return null;
      }
    }
  } catch (e) {
    debugPrint('Error getting schedule time: $e');
    return null;
  }
}

// Helper: Parse datetime from various formats
DateTime _parseDateTime(dynamic dateValue) {
  if (dateValue is DateTime) {
    return dateValue;
  } else if (dateValue is String) {
    try {
      return DateTime.parse(dateValue);
    } catch (e) {
      debugPrint('Error parsing date string: $e');
      return DateTime.now();
    }
  } else if (dateValue is int) {
    return DateTime.fromMillisecondsSinceEpoch(dateValue);
  }
  return DateTime.now();
}

// Helper: Calculate next occurrence
DateTime _calculateNextOccurrence(DateTime baseTime, int value, String type) {
  final now = DateTime.now();
  DateTime nextTime = baseTime;

  // If base time is in the past, calculate next future occurrence
  while (nextTime.isBefore(now)) {
    switch (type) {
      case 'day':
        nextTime = nextTime.add(Duration(days: value));
        break;
      case 'week':
        nextTime = nextTime.add(Duration(days: value * 7));
        break;
      case 'month':
        nextTime = DateTime(
          nextTime.year,
          nextTime.month + value,
          nextTime.day,
          nextTime.hour,
          nextTime.minute,
        );
        break;
      case 'year':
        nextTime = DateTime(
          nextTime.year + value,
          nextTime.month,
          nextTime.day,
          nextTime.hour,
          nextTime.minute,
        );
        break;
      default:
        nextTime = nextTime.add(Duration(days: value));
    }
  }

  return nextTime;
}

// Helper: Format care type name
String _formatCareType(String careType) {
  switch (careType.toLowerCase()) {
    case 'watering':
      return 'Watering';
    case 'fertilize':
      return 'Fertilize';
    case 'repotting':
      return 'Repotting';
    case 'pruning':
      return 'Pruning';
    case 'humidity':
      return 'Humidity Check';
    case 'soilcheck':
      return 'Soil Check';
    default:
      return careType;
  }
}
