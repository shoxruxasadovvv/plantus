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

class SegmentedControlWidget extends StatefulWidget {
  const SegmentedControlWidget({
    Key? key,
    this.width,
    this.height,
    required this.text1,
    required this.text2,
    required this.background,
    required this.selectedBackground,
    required this.borderRadius,
    required this.borderradiusButton,
    required this.inactiveTextColor,
    required this.activeTextColor,
    required this.segmentPadding,
    required this.fontSize,
    required this.fontWeight,
    required this.action1,
    required this.action2,
  }) : super(key: key);

  final double? width;
  final double? height;
  final String text1;
  final String text2;
  final Color background;
  final Color selectedBackground;
  final double borderRadius;
  final double borderradiusButton;
  final Color inactiveTextColor;
  final Color activeTextColor;
  final double segmentPadding;
  final double fontSize;
  final double fontWeight;

  /// Выполняется при выборе первого сегмента
  final Future Function()? action1;

  /// Выполняется при выборе второго сегмента
  final Future Function()? action2;

  @override
  _SegmentedControlWidgetState createState() => _SegmentedControlWidgetState();
}

class _SegmentedControlWidgetState extends State<SegmentedControlWidget> {
  late int _selected;

  @override
  void initState() {
    super.initState();
    final v = FFAppState().SelectedSegment;
    _selected = (v == 1 || v == 2) ? v : 1;
  }

  FontWeight _mapWeight(double w) {
    switch (w.toInt()) {
      case 100:
        return FontWeight.w100;
      case 200:
        return FontWeight.w200;
      case 300:
        return FontWeight.w300;
      case 400:
        return FontWeight.w400;
      case 500:
        return FontWeight.w500;
      case 600:
        return FontWeight.w600;
      case 700:
        return FontWeight.w700;
      case 800:
        return FontWeight.w800;
      case 900:
        return FontWeight.w900;
      default:
        return FontWeight.normal;
    }
  }

  void _update(int idx) {
    if (_selected == idx) return;
    setState(() => _selected = idx);
    FFAppState().update(() {
      FFAppState().SelectedSegment = idx;
    });
    // вызвать нужный колбэк
    if (idx == 1) {
      widget.action1?.call();
    } else {
      widget.action2?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final totalH = widget.height ?? 40.0;

    return SizedBox(
      width: widget.width,
      height: totalH,
      child: Container(
        padding: EdgeInsets.all(widget.segmentPadding),
        decoration: BoxDecoration(
          color: widget.background,
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
        child: LayoutBuilder(builder: (ctx, c) {
          final segW = c.maxWidth / 2;
          final segH = c.maxHeight;
          return GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTapDown: (e) {
              final dx = (ctx.findRenderObject()! as RenderBox)
                      .globalToLocal(e.globalPosition)
                      .dx -
                  widget.segmentPadding;
              _update(dx < segW ? 1 : 2);
            },
            onHorizontalDragUpdate: (d) {
              _update(d.localPosition.dx < segW ? 1 : 2);
            },
            child: Stack(children: [
              // фон у активного сегмента с тенью
              AnimatedPositioned(
                left: _selected == 1 ? 0 : segW,
                width: segW,
                height: segH,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                child: Container(
                  decoration: BoxDecoration(
                    color: widget.selectedBackground,
                    borderRadius:
                        BorderRadius.circular(widget.borderradiusButton),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      )
                    ],
                  ),
                ),
              ),
              // сам ряд из двух сегментов
              Row(children: [
                _buildSegment(1, segW, segH),
                _buildSegment(2, segW, segH),
              ]),
            ]),
          );
        }),
      ),
    );
  }

  Widget _buildSegment(int idx, double w, double h) {
    final isActive = _selected == idx;
    final text = idx == 1 ? widget.text1 : widget.text2;
    return SizedBox(
      width: w,
      height: h,
      child: Center(
        child: Text(
          text,
          style: FlutterFlowTheme.of(context).bodyText1.copyWith(
                color: isActive
                    ? widget.activeTextColor
                    : widget.inactiveTextColor,
                fontSize: widget.fontSize,
                fontWeight: _mapWeight(widget.fontWeight),
              ),
        ),
      ),
    );
  }
}
