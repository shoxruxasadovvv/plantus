import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'card_extra_model.dart';
export 'card_extra_model.dart';

class CardExtraWidget extends StatefulWidget {
  const CardExtraWidget({
    super.key,
    required this.title,
    required this.subtitle,
    bool? premium,
  }) : this.premium = premium ?? false;

  final String? title;
  final String? subtitle;
  final bool premium;

  @override
  State<CardExtraWidget> createState() => _CardExtraWidgetState();
}

class _CardExtraWidgetState extends State<CardExtraWidget> {
  late CardExtraModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CardExtraModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                widget.title!,
                style: FlutterFlowTheme.of(context).titleMedium.override(
                      font: GoogleFonts.albertSans(
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                      fontSize: 16.0,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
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
            ].divide(SizedBox(height: 4.0)),
          ),
        ),
        if (widget.premium)
          Align(
            alignment: AlignmentDirectional(1.0, -1.0),
            child: Container(
              width: 28.0,
              height: 28.0,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    FlutterFlowTheme.of(context).blue,
                    FlutterFlowTheme.of(context).primary
                  ],
                  stops: [0.0, 1.0],
                  begin: AlignmentDirectional(1.0, 1.0),
                  end: AlignmentDirectional(-1.0, -1.0),
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.0),
                  bottomRight: Radius.circular(0.0),
                  topLeft: Radius.circular(0.0),
                  topRight: Radius.circular(16.0),
                ),
              ),
              child: Align(
                alignment: AlignmentDirectional(0.0, 0.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 1.0, 0.0, 0.0),
                  child: Icon(
                    FFIcons.kcrownSimpleFill,
                    color: FlutterFlowTheme.of(context).info,
                    size: 12.0,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
