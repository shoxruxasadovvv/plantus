// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/scheduler.dart';

class AutoScrollWidget extends StatefulWidget {
  const AutoScrollWidget({
    Key? key,
    required this.width,
    required this.height,
    required this.child,
    this.endSpacing = 0.0,
  }) : super(key: key);

  final double width;
  final double height;
  final Widget Function() child;
  final double endSpacing;

  @override
  State<AutoScrollWidget> createState() => _AutoScrollWidgetState();
}

class _AutoScrollWidgetState extends State<AutoScrollWidget> {
  final ScrollController _scrollController = ScrollController();
  bool _previousScrollToggleState = false;
  bool _isInitialScroll = true;
  double _previousEndSpacing = 0.0;

  @override
  void initState() {
    super.initState();
    _previousScrollToggleState = FFAppState().chatScrollToEnd;
    _previousEndSpacing = widget.endSpacing;

    // Initial instant scroll to end after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToEnd(instant: true);
      _isInitialScroll = false;
    });
  }

  @override
  void didUpdateWidget(AutoScrollWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    // Check if endSpacing changed
    bool endSpacingChanged = widget.endSpacing != _previousEndSpacing;

    if (endSpacingChanged) {
      _previousEndSpacing = widget.endSpacing;
      debugPrint('📏 End spacing changed: ${widget.endSpacing}px');
    }

    // Scroll to end if widget updated (new messages or endSpacing changed)
    if (!_isInitialScroll) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _scrollToEnd(instant: false);
      });
    }
  }

  void _scrollToEnd({required bool instant}) {
    if (_scrollController.hasClients) {
      final maxScroll = _scrollController.position.maxScrollExtent;

      if (instant) {
        // Instant jump for initial load
        _scrollController.jumpTo(maxScroll);
        debugPrint('📜 Jumped to end: $maxScroll');
      } else {
        // Animated scroll for updates
        _scrollController.animateTo(
          maxScroll,
          duration: Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
        debugPrint('📜 Animated to end: $maxScroll');
      }
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Watch FFAppState for changes
    final currentScrollToggleState = FFAppState().chatScrollToEnd;

    // If toggle state changed, scroll to end with animation
    if (!_isInitialScroll &&
        currentScrollToggleState != _previousScrollToggleState) {
      _previousScrollToggleState = currentScrollToggleState;
      SchedulerBinding.instance.addPostFrameCallback((_) {
        _scrollToEnd(instant: false);
      });
      debugPrint('🔄 AppState toggle changed, scrolling with animation');
    }

    return Container(
      width: widget.width,
      height: widget.height,
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: AlwaysScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            widget.child(),
            SizedBox(height: widget.endSpacing),
          ],
        ),
      ),
    );
  }
}
