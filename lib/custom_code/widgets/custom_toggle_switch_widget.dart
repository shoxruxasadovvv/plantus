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

class CustomToggleSwitchWidget extends StatefulWidget {
  const CustomToggleSwitchWidget({
    Key? key,
    this.width,
    this.height,
    required this.value,
    required this.activeColor,
    required this.inactiveColor,
    this.onTrue,
    this.onFalse,
  }) : super(key: key);

  /// Optional overall width
  final double? width;

  /// Optional overall height
  final double? height;

  /// Current switch value
  final bool value;

  /// Color when switch is on
  final Color activeColor;

  /// Color when switch is off
  final Color inactiveColor;

  /// Action to run when switched to true
  final Future Function()? onTrue;

  /// Action to run when switched to false
  final Future Function()? onFalse;

  @override
  _CustomToggleSwitchWidgetState createState() =>
      _CustomToggleSwitchWidgetState();
}

class _CustomToggleSwitchWidgetState extends State<CustomToggleSwitchWidget>
    with SingleTickerProviderStateMixin {
  late bool _isOn;
  late AnimationController _ctrl;
  late Animation<double> _alignAnim;
  late Animation<Color?> _colorAnim;

  @override
  void initState() {
    super.initState();
    _isOn = widget.value;

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );

    _alignAnim = Tween<double>(begin: -1.0, end: 1.0).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );

    _colorAnim = ColorTween(
      begin: widget.inactiveColor,
      end: widget.activeColor,
    ).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );

    if (_isOn) _ctrl.value = 1.0;
  }

  @override
  void didUpdateWidget(covariant CustomToggleSwitchWidget old) {
    super.didUpdateWidget(old);
    if (widget.value != _isOn) {
      _isOn = widget.value;
      _isOn ? _ctrl.forward() : _ctrl.reverse();
    }
  }

  Future<void> _toggle() async {
    final newVal = !_isOn;
    setState(() => _isOn = newVal);

    if (newVal) {
      await _ctrl.forward();
      await widget.onTrue?.call();
    } else {
      await _ctrl.reverse();
      await widget.onFalse?.call();
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Defaults: height 30, width = height*2
    final height = widget.height ?? 30.0;
    final width = widget.width ?? (height * 2);
    final padding = height * 0.13;
    final thumbSize = height - padding * 2;

    return SizedBox(
      width: width,
      height: height,
      child: GestureDetector(
        onTap: _toggle,
        child: AnimatedBuilder(
          animation: _ctrl,
          builder: (_, __) => Container(
            width: width,
            height: height,
            padding: EdgeInsets.all(padding),
            decoration: BoxDecoration(
              color: _colorAnim.value,
              borderRadius: BorderRadius.circular(height / 2),
            ),
            child: Align(
              alignment: Alignment(_alignAnim.value, 0),
              child: Container(
                width: thumbSize,
                height: thumbSize,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
