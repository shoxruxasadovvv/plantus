import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/sheets/remind_callback/remind_callback_widget.dart';
import '/sheets/time/time_widget.dart';
import '/tabs/profile/profile_button/profile_button_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'reminder_model.dart';
export 'reminder_model.dart';

class ReminderWidget extends StatefulWidget {
  const ReminderWidget({
    super.key,
    required this.plant,
    required this.careplan,
    required this.type,
  });

  final GardenRow? plant;
  final PlantCarePlanItemStruct? careplan;
  final CarePlanType? type;

  static String routeName = 'Reminder';
  static String routePath = '/reminder';

  @override
  State<ReminderWidget> createState() => _ReminderWidgetState();
}

class _ReminderWidgetState extends State<ReminderWidget> {
  late ReminderModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReminderModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.selectedCarePlan = widget.careplan;
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: FlutterFlowIconButton(
              borderRadius: 50.0,
              buttonSize: 44.0,
              icon: Icon(
                FFIcons.karrowLeftBold,
                color: FlutterFlowTheme.of(context).primaryText,
                size: 24.0,
              ),
              onPressed: () async {
                context.safePop();
              },
            ),
          ),
          title: Text(
            widget.type!.name,
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.albertSans(
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).secondaryBackground,
              ),
            ),
          ),
          centerTitle: true,
          elevation: 0.0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: ListView(
                padding: EdgeInsets.zero,
                primary: false,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                children: [
                  Container(
                    width: double.infinity,
                    height: 60.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).accent1,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(valueOrDefault<double>(
                          FFAppState().WateringReminder.reminder ? 8.0 : 24.0,
                          0.0,
                        )),
                        bottomRight: Radius.circular(valueOrDefault<double>(
                          FFAppState().WateringReminder.reminder ? 8.0 : 24.0,
                          0.0,
                        )),
                        topLeft: Radius.circular(24.0),
                        topRight: Radius.circular(24.0),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              'Plant',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              widget.plant!.name!,
                              textAlign: TextAlign.end,
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ].divide(SizedBox(width: 12.0)),
                      ),
                    ),
                  ),
                  Container(
                    width: double.infinity,
                    height: 60.0,
                    child: custom_widgets.RippleBuilderWidget(
                      width: double.infinity,
                      height: 60.0,
                      backgroundColor: FlutterFlowTheme.of(context).accent1,
                      hoverColor: FlutterFlowTheme.of(context).rippleHover,
                      rippleColor: FlutterFlowTheme.of(context).ripple,
                      radiusTopLeft: 8.0,
                      radiusTopRight: 8.0,
                      radiusBottomLeft: 8.0,
                      radiusBottomRight: 8.0,
                      action: () async {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          barrierColor: FlutterFlowTheme.of(context).barrier,
                          context: context,
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              child: Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: RemindCallbackWidget(
                                  initialType: _model.selectedCarePlan!.repeat,
                                  initialCustomRepeat:
                                      _model.selectedCarePlan?.customRepeat,
                                  callback: (repeat, custom) async {
                                    _model.updateSelectedCarePlanStruct(
                                      (e) => e
                                        ..repeat = repeat
                                        ..customRepeat = custom,
                                    );
                                    safeSetState(() {});
                                  },
                                ),
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));
                      },
                      builder: () => ProfileButtonWidget(
                        title: 'Repeat',
                        borderRadius: ButtonRadius.Simple,
                        subtitle: () {
                          if (_model.selectedCarePlan?.repeat ==
                              RepeatType.Everyday) {
                            return 'Every day';
                          } else if (_model.selectedCarePlan?.repeat ==
                              RepeatType.Everyweek) {
                            return 'Every week';
                          } else if (_model.selectedCarePlan?.repeat ==
                              RepeatType.Everymonth) {
                            return 'Every month';
                          } else if (_model.selectedCarePlan?.repeat ==
                              RepeatType.NotSet) {
                            return 'Not Set';
                          } else {
                            return 'Every ${_model.selectedCarePlan?.customRepeat.value.toString()} ${_model.selectedCarePlan?.customRepeat.type.name}';
                          }
                        }(),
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
                      backgroundColor: FlutterFlowTheme.of(context).accent1,
                      hoverColor: FlutterFlowTheme.of(context).rippleHover,
                      rippleColor: FlutterFlowTheme.of(context).ripple,
                      radiusTopLeft: 8.0,
                      radiusTopRight: 8.0,
                      radiusBottomLeft: 24.0,
                      radiusBottomRight: 24.0,
                      action: () async {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          barrierColor: FlutterFlowTheme.of(context).barrier,
                          context: context,
                          builder: (context) {
                            return GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                FocusManager.instance.primaryFocus?.unfocus();
                              },
                              child: Padding(
                                padding: MediaQuery.viewInsetsOf(context),
                                child: TimeWidget(
                                  initialTime: _model.selectedCarePlan?.time,
                                  initialLabelSheet: 'Notify',
                                  callback: (time) async {
                                    _model.updateSelectedCarePlanStruct(
                                      (e) => e..time = time,
                                    );
                                    safeSetState(() {});
                                  },
                                ),
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));
                      },
                      builder: () => ProfileButtonWidget(
                        title: 'Notify',
                        borderRadius: ButtonRadius.Last,
                        subtitle:
                            dateTimeFormat("jm", _model.selectedCarePlan?.time),
                        color: FlutterFlowTheme.of(context).primaryText,
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 4.0)),
              ),
            ),
            Spacer(),
            SafeArea(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                      16.0,
                      16.0,
                      16.0,
                      valueOrDefault<double>(
                        isiOS ? 0.0 : 16.0,
                        0.0,
                      )),
                  child: FFButtonWidget(
                    onPressed: () async {
                      _model.updatedPlant = await GardenTable().update(
                        data: {
                          'customcareplan': functions.updateCarePlanItem(
                              widget.plant!.customcareplan,
                              widget.type!,
                              _model.selectedCarePlan!),
                        },
                        matchingRows: (rows) => rows.eqOrNull(
                          'id',
                          widget.plant?.id,
                        ),
                        returnRows: true,
                      );
                      await actions.updatePlantNotifications(
                        _model.updatedPlant!.firstOrNull!,
                      );
                      await actions.showNotificationSettingsUpdated();
                      context.safePop();

                      safeSetState(() {});
                    },
                    text: 'Done',
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 56.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleMedium.override(
                                font: GoogleFonts.albertSans(
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).info,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w600,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleMedium
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                  ),
                ),
              ),
            ),
          ].divide(SizedBox(height: 12.0)).addToStart(SizedBox(height: 12.0)),
        ),
      ),
    );
  }
}
