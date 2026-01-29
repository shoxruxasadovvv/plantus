import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'profile_button_model.dart';
export 'profile_button_model.dart';

class ProfileButtonWidget extends StatefulWidget {
  const ProfileButtonWidget({
    super.key,
    required this.title,
    required this.borderRadius,
    this.subtitle,
    this.color,
  });

  final String? title;
  final ButtonRadius? borderRadius;
  final String? subtitle;
  final Color? color;

  @override
  State<ProfileButtonWidget> createState() => _ProfileButtonWidgetState();
}

class _ProfileButtonWidgetState extends State<ProfileButtonWidget> {
  late ProfileButtonModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileButtonModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(valueOrDefault<double>(
          widget.borderRadius == ButtonRadius.Last ? 24.0 : 8.0,
          0.0,
        )),
        bottomRight: Radius.circular(valueOrDefault<double>(
          widget.borderRadius == ButtonRadius.Last ? 24.0 : 8.0,
          0.0,
        )),
        topLeft: Radius.circular(valueOrDefault<double>(
          widget.borderRadius == ButtonRadius.First ? 24.0 : 8.0,
          0.0,
        )),
        topRight: Radius.circular(valueOrDefault<double>(
          widget.borderRadius == ButtonRadius.First ? 24.0 : 8.0,
          0.0,
        )),
      ),
      child: Container(
        width: double.infinity,
        height: 60.0,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(valueOrDefault<double>(
              widget.borderRadius == ButtonRadius.Last ? 24.0 : 8.0,
              0.0,
            )),
            bottomRight: Radius.circular(valueOrDefault<double>(
              widget.borderRadius == ButtonRadius.Last ? 24.0 : 8.0,
              0.0,
            )),
            topLeft: Radius.circular(valueOrDefault<double>(
              widget.borderRadius == ButtonRadius.First ? 24.0 : 8.0,
              0.0,
            )),
            topRight: Radius.circular(valueOrDefault<double>(
              widget.borderRadius == ButtonRadius.First ? 24.0 : 8.0,
              0.0,
            )),
          ),
        ),
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Text(
                  widget.title!,
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                        font: GoogleFonts.albertSans(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontWeight,
                          fontStyle: FlutterFlowTheme.of(context)
                              .titleMedium
                              .fontStyle,
                        ),
                        color: valueOrDefault<Color>(
                          widget.color,
                          FlutterFlowTheme.of(context).primaryText,
                        ),
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                        lineHeight: 1.4,
                      ),
                ),
              ),
              Text(
                widget.subtitle!,
                style: FlutterFlowTheme.of(context).labelMedium.override(
                      font: GoogleFonts.albertSans(
                        fontWeight: FontWeight.w500,
                        fontStyle:
                            FlutterFlowTheme.of(context).labelMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w500,
                      fontStyle:
                          FlutterFlowTheme.of(context).labelMedium.fontStyle,
                    ),
              ),
              Icon(
                FFIcons.kcaretRightBold,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 24.0,
              ),
            ].divide(SizedBox(width: 12.0)),
          ),
        ),
      ),
    );
  }
}
