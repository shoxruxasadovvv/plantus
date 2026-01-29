import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/sheets/change_name_space/change_name_space_widget.dart';
import '/tabs/profile/profile_button_icon/profile_button_icon_widget.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'options_space_model.dart';
export 'options_space_model.dart';

class OptionsSpaceWidget extends StatefulWidget {
  const OptionsSpaceWidget({
    super.key,
    this.calback,
    required this.space,
  });

  final Future Function(String? changedname)? calback;
  final GroupsRow? space;

  @override
  State<OptionsSpaceWidget> createState() => _OptionsSpaceWidgetState();
}

class _OptionsSpaceWidgetState extends State<OptionsSpaceWidget> {
  late OptionsSpaceModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OptionsSpaceModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _model.opacity,
      duration: 300.0.ms,
      curve: Curves.easeInOut,
      child: Align(
        alignment: AlignmentDirectional(0.0, 1.0),
        child: Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).accent1,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(0.0),
              bottomRight: Radius.circular(0.0),
              topLeft: Radius.circular(32.0),
              topRight: Radius.circular(32.0),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: EdgeInsets.all(16.0),
                child: Container(
                  width: 48.0,
                  height: 6.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).accent4,
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                ),
              ),
              Text(
                'Options',
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      font: GoogleFonts.albertSans(
                        fontWeight: FontWeight.bold,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleLarge.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleLarge.fontStyle,
                    ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 60.0,
                      child: custom_widgets.RippleBuilderWidget(
                        width: double.infinity,
                        height: 60.0,
                        backgroundColor: FlutterFlowTheme.of(context).accent2,
                        hoverColor: FlutterFlowTheme.of(context).rippleHover,
                        rippleColor: FlutterFlowTheme.of(context).ripple,
                        radiusTopLeft: 16.0,
                        radiusTopRight: 16.0,
                        radiusBottomLeft: 16.0,
                        radiusBottomRight: 16.0,
                        action: () async {
                          _model.opacity = 0.0;
                          safeSetState(() {});
                          await showModalBottomSheet(
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            barrierColor: FlutterFlowTheme.of(context).barrier,
                            context: context,
                            builder: (context) {
                              return Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: ChangeNameSpaceWidget(
                                  space: widget.space!,
                                  callback: (name) async {
                                    if (name != '') {
                                      _model.changedname = name;
                                      safeSetState(() {});
                                    }
                                  },
                                ),
                              );
                            },
                          ).then((value) => safeSetState(() {}));

                          if (_model.changedname != null &&
                              _model.changedname != '') {
                            await widget.calback?.call(
                              _model.changedname,
                            );
                          }
                          Navigator.pop(context);
                        },
                        builder: () => ProfileButtonIconWidget(
                          title: 'Change Name',
                          borderRadius: ButtonRadius.Optional,
                          icon: Icon(
                            FFIcons.kpencilSimpleLineBold,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 24.0,
                          ),
                          subtitle: ' ',
                          color: FlutterFlowTheme.of(context).primaryText,
                        ),
                      ),
                    ),
                    Opacity(
                      opacity: widget.space!.deletemode ? 1.0 : 0.5,
                      child: Container(
                        width: double.infinity,
                        height: 60.0,
                        child: custom_widgets.RippleBuilderWidget(
                          width: double.infinity,
                          height: 60.0,
                          backgroundColor: FlutterFlowTheme.of(context).accent2,
                          hoverColor: FlutterFlowTheme.of(context).rippleHover,
                          rippleColor: FlutterFlowTheme.of(context).ripple,
                          radiusTopLeft: 16.0,
                          radiusTopRight: 16.0,
                          radiusBottomLeft: 16.0,
                          radiusBottomRight: 16.0,
                          action: () async {
                            if (widget.space!.deletemode) {
                              await GroupsTable().delete(
                                matchingRows: (rows) => rows.eqOrNull(
                                  'id',
                                  widget.space?.id,
                                ),
                              );
                            } else {
                              return;
                            }

                            Navigator.pop(context);

                            context.goNamed(MyGardenWidget.routeName);
                          },
                          builder: () => ProfileButtonIconWidget(
                            title: 'Delete',
                            borderRadius: ButtonRadius.Optional,
                            icon: Icon(
                              FFIcons.ktrashBold,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 24.0,
                            ),
                            subtitle: ' ',
                            color: FlutterFlowTheme.of(context).primaryText,
                          ),
                        ),
                      ),
                    ),
                  ]
                      .divide(SizedBox(height: 12.0))
                      .addToStart(SizedBox(height: 16.0))
                      .addToEnd(SizedBox(height: 30.0)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
