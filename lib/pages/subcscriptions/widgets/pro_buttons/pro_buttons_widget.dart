import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'pro_buttons_model.dart';
export 'pro_buttons_model.dart';

class ProButtonsWidget extends StatefulWidget {
  const ProButtonsWidget({
    super.key,
    required this.height,
    required this.text,
    required this.subText,
    required this.price,
    required this.best,
    required this.borderRadius,
    required this.selected,
  });

  final double? height;
  final String? text;
  final String? subText;
  final double? price;
  final bool? best;
  final double? borderRadius;
  final bool? selected;

  @override
  State<ProButtonsWidget> createState() => _ProButtonsWidgetState();
}

class _ProButtonsWidgetState extends State<ProButtonsWidget> {
  late ProButtonsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProButtonsModel());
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
        ClipRRect(
          borderRadius: BorderRadius.circular(valueOrDefault<double>(
            widget.borderRadius,
            0.0,
          )),
          child: Container(
            width: double.infinity,
            height: widget.height,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(valueOrDefault<double>(
                widget.borderRadius,
                0.0,
              )),
              border: Border.all(
                color: widget.selected!
                    ? FlutterFlowTheme.of(context).primary
                    : FlutterFlowTheme.of(context).accent3,
                width: 2.0,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Expanded(
                        child: Text(
                          widget.text!,
                          style:
                              FlutterFlowTheme.of(context).titleLarge.override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                  ),
                        ),
                      ),
                      Text(
                        formatNumber(
                          widget.price,
                          formatType: FormatType.decimal,
                          decimalType: DecimalType.periodDecimal,
                          currency: '',
                        ),
                        style: FlutterFlowTheme.of(context).titleLarge.override(
                              font: GoogleFonts.albertSans(
                                fontWeight: FontWeight.bold,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .fontStyle,
                              ),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .fontStyle,
                            ),
                      ),
                      Builder(
                        builder: (context) {
                          if (widget.selected ?? false) {
                            return Icon(
                              FFIcons.kcheckCircleFill,
                              color: FlutterFlowTheme.of(context).primary,
                              size: 24.0,
                            );
                          } else {
                            return Icon(
                              FFIcons.kcircle,
                              color: FlutterFlowTheme.of(context).accent4,
                              size: 24.0,
                            );
                          }
                        },
                      ),
                    ].divide(SizedBox(width: 12.0)),
                  ),
                  Text(
                    widget.subText!,
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          font: GoogleFonts.albertSans(
                            fontWeight: FontWeight.w500,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelLarge
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).labelLarge.fontStyle,
                        ),
                  ),
                ].divide(SizedBox(height: 6.0)),
              ),
            ),
          ),
        ),
        if (widget.best ?? true)
          Transform.translate(
            offset: Offset(0.0, -10.0),
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 0.0, 0.0),
              child: Container(
                width: 95.0,
                height: 22.0,
                decoration: BoxDecoration(
                  color: widget.selected!
                      ? FlutterFlowTheme.of(context).primary
                      : FlutterFlowTheme.of(context).accent3,
                  borderRadius: BorderRadius.circular(50.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      FFIcons.kcrownSimpleFill,
                      color: FlutterFlowTheme.of(context).info,
                      size: 16.0,
                    ),
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Text(
                        'Best value',
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              font: GoogleFonts.albertSans(
                                fontWeight: FontWeight.normal,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).info,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                      ),
                    ),
                  ].divide(SizedBox(width: 6.0)),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
