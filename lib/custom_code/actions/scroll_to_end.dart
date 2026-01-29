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

import 'package:flutter/scheduler.dart';

Future scrollToEnd(BuildContext context) async {
  // Wait for the next frame
  await Future.delayed(Duration(milliseconds: 100));

  SchedulerBinding.instance.addPostFrameCallback((_) {
    try {
      // Find the Scrollable widget in the current context
      final ScrollableState? scrollableState = Scrollable.maybeOf(context);

      if (scrollableState != null) {
        final position = scrollableState.position;

        scrollableState.position.animateTo(
          position.maxScrollExtent,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );

        debugPrint('✅ Scrolled to end');
      } else {
        debugPrint('⚠️ No scrollable found in context');
      }
    } catch (e) {
      debugPrint('❌ Error scrolling: $e');
    }
  });
}
