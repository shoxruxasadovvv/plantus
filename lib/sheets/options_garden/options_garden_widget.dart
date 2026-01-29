import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/sheets/change_name_garden/change_name_garden_widget.dart';
import '/sheets/change_position_spaces/change_position_spaces_widget.dart';
import '/tabs/profile/profile_button_icon/profile_button_icon_widget.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'options_garden_model.dart';
export 'options_garden_model.dart';

class OptionsGardenWidget extends StatefulWidget {
  const OptionsGardenWidget({
    super.key,
    required this.plant,
    required this.space,
  });

  final GardenRow? plant;
  final GroupsRow? space;

  @override
  State<OptionsGardenWidget> createState() => _OptionsGardenWidgetState();
}

class _OptionsGardenWidgetState extends State<OptionsGardenWidget> {
  late OptionsGardenModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OptionsGardenModel());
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
                                child: ChangeNameGardenWidget(
                                  plant: widget.plant!,
                                ),
                              );
                            },
                          ).then((value) => safeSetState(() {}));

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
                          await showModalBottomSheet(
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            barrierColor: FlutterFlowTheme.of(context).barrier,
                            enableDrag: false,
                            context: context,
                            builder: (context) {
                              return Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: ChangePositionSpacesWidget(
                                  space: widget.space!,
                                  callback: (space) async {
                                    await GroupsTable().update(
                                      data: {
                                        'plant_id': functions.addId(
                                            space.plantId.toList(),
                                            widget.plant!.id),
                                      },
                                      matchingRows: (rows) => rows.eqOrNull(
                                        'id',
                                        space.id,
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ).then((value) => safeSetState(() {}));

                          await GroupsTable().update(
                            data: {
                              'plant_id': functions.removeId(
                                  widget.space!.plantId.toList(),
                                  widget.plant!.id),
                            },
                            matchingRows: (rows) => rows.eqOrNull(
                              'id',
                              widget.space?.id,
                            ),
                          );
                          Navigator.pop(context);
                        },
                        builder: () => ProfileButtonIconWidget(
                          title: 'Change Space',
                          borderRadius: ButtonRadius.Optional,
                          icon: Icon(
                            FFIcons.karrowsClockwise,
                            color: FlutterFlowTheme.of(context).secondaryText,
                            size: 24.0,
                          ),
                          subtitle: ' ',
                          color: FlutterFlowTheme.of(context).primaryText,
                        ),
                      ),
                    ),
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
                          await GroupsTable().update(
                            data: {
                              'plant_id': functions.removeId(
                                  widget.space!.plantId.toList(),
                                  widget.plant!.id),
                            },
                            matchingRows: (rows) => rows.eqOrNull(
                              'id',
                              widget.space?.id,
                            ),
                          );
                          await GardenTable().delete(
                            matchingRows: (rows) => rows.eqOrNull(
                              'id',
                              widget.plant?.id,
                            ),
                          );
                          Navigator.pop(context);
                        },
                        builder: () => ProfileButtonIconWidget(
                          title: 'Delete from Garden',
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
