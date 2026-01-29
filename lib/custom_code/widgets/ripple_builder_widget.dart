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

class RippleBuilderWidget extends StatelessWidget {
  const RippleBuilderWidget({
    Key? key,
    this.width,
    this.height,
    required this.backgroundColor,
    required this.builder,
    this.action,
    this.hoverColor = const Color(0xFFE0E0E0),
    this.rippleColor = const Color(0xFF000000),
    this.radiusTopLeft = 0.0,
    this.radiusTopRight = 0.0,
    this.radiusBottomLeft = 0.0,
    this.radiusBottomRight = 0.0,
  }) : super(key: key);

  /// Overall width
  final double? width;

  /// Overall height
  final double? height;

  /// Background color of the container
  final Color backgroundColor;

  /// Builds any child widget you want inside
  final Widget Function() builder;

  /// Optional async action on tap
  final Future Function()? action;

  /// Color on hover (desktop/mouse)
  final Color hoverColor;

  /// Color of the ripple/highlight effect
  final Color rippleColor;

  /// Corner radius top-left
  final double radiusTopLeft;

  /// Corner radius top-right
  final double radiusTopRight;

  /// Corner radius bottom-left
  final double radiusBottomLeft;

  /// Corner radius bottom-right
  final double radiusBottomRight;

  @override
  Widget build(BuildContext context) {
    final borderRad = BorderRadius.only(
      topLeft: Radius.circular(radiusTopLeft),
      topRight: Radius.circular(radiusTopRight),
      bottomLeft: Radius.circular(radiusBottomLeft),
      bottomRight: Radius.circular(radiusBottomRight),
    );

    return SizedBox(
      width: width,
      height: height,
      child: Material(
        type: MaterialType.transparency,
        child: Ink(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: borderRad,
          ),
          child: InkWell(
            onTap: () async => await action?.call(),
            splashColor: rippleColor.withOpacity(0.09),
            highlightColor: rippleColor.withOpacity(0.09),
            hoverColor: hoverColor,
            borderRadius: borderRad,
            child: builder(),
          ),
        ),
      ),
    );
  }
}
