import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'simple_button_model.dart';
export 'simple_button_model.dart';

class SimpleButtonWidget extends StatefulWidget {
  const SimpleButtonWidget({
    super.key,
    required this.height,
    required this.text,
    required this.textColor,
    required this.borderRadius,
  });

  final double? height;
  final String? text;
  final Color? textColor;
  final double? borderRadius;

  @override
  State<SimpleButtonWidget> createState() => _SimpleButtonWidgetState();
}

class _SimpleButtonWidgetState extends State<SimpleButtonWidget> {
  late SimpleButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SimpleButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(valueOrDefault<double>(
        widget.borderRadius,
        50.0,
      )),
      child: Container(
        width: double.infinity,
        height: widget.height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget.borderRadius,
            50.0,
          )),
        ),
        child: Align(
          alignment: AlignmentDirectional(0.0, 0.0),
          child: Text(
            widget.text!,
            textAlign: TextAlign.center,
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  font: GoogleFonts.albertSans(
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).info,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                  fontStyle: FlutterFlowTheme.of(context).titleMedium.fontStyle,
                ),
          ),
        ),
      ),
    );
  }
}
