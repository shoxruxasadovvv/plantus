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

import 'package:in_app_review/in_app_review.dart';
import 'dart:io';

Future<bool> requestAppReview() async {
  try {
    final InAppReview inAppReview = InAppReview.instance;

    // Check if in-app review is available
    if (await inAppReview.isAvailable()) {
      // Request in-app review
      await inAppReview.requestReview();
      debugPrint('✅ In-app review requested');
      return true;
    } else {
      // If not available, open store page
      if (Platform.isIOS) {
        await inAppReview.openStoreListing(
          appStoreId: '6757916147',
        );
      } else {
        await inAppReview.openStoreListing();
      }
      debugPrint('⚠️ In-app review not available, opened store listing');
      return false;
    }
  } catch (e) {
    debugPrint('❌ Error requesting review: $e');
    return false;
  }
}
