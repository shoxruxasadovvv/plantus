import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/sheets/repeat/repeat_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'remind_model.dart';
export 'remind_model.dart';

class RemindWidget extends StatefulWidget {
  const RemindWidget({
    super.key,
    required this.remindType,
  });

  final RemindType? remindType;

  @override
  State<RemindWidget> createState() => _RemindWidgetState();
}

class _RemindWidgetState extends State<RemindWidget> {
  late RemindModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RemindModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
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
              'Remind me',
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
              padding: EdgeInsets.all(16.0),
              child: ListView(
                padding: EdgeInsets.fromLTRB(
                  0,
                  0,
                  0,
                  8.0,
                ),
                primary: false,
                shrinkWrap: true,
                scrollDirection: Axis.vertical,
                children: [
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      if (widget.remindType == RemindType.Weatering) {
                        FFAppState().updateWateringReminderStruct(
                          (e) => e..repeat = RepeatType.Everyday,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Fertilizing) {
                        FFAppState().updateFertilizingReminderStruct(
                          (e) => e..repeat = RepeatType.Everyday,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Repotting) {
                        FFAppState().updateRepottingReminderStruct(
                          (e) => e..repeat = RepeatType.Everyday,
                        );
                        safeSetState(() {});
                      } else {
                        return;
                      }

                      await Future.delayed(
                        Duration(
                          milliseconds: 100,
                        ),
                      );
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: double.infinity,
                      height: 60.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).accent1,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Builder(
                              builder: (context) {
                                if (() {
                                  if (widget.remindType ==
                                      RemindType.Weatering) {
                                    return (FFAppState()
                                            .WateringReminder
                                            .repeat ==
                                        RepeatType.Everyday);
                                  } else if (widget.remindType ==
                                      RemindType.Fertilizing) {
                                    return (FFAppState()
                                            .FertilizingReminder
                                            .repeat ==
                                        RepeatType.Everyday);
                                  } else {
                                    return (FFAppState()
                                            .RepottingReminder
                                            .repeat ==
                                        RepeatType.Everyday);
                                  }
                                }()) {
                                  return Icon(
                                    FFIcons.kcheckCircleFill,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24.0,
                                  );
                                } else {
                                  return Icon(
                                    FFIcons.kcircleBold,
                                    color: FlutterFlowTheme.of(context).accent4,
                                    size: 24.0,
                                  );
                                }
                              },
                            ),
                            Text(
                              'Every day',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      if (widget.remindType == RemindType.Weatering) {
                        FFAppState().updateWateringReminderStruct(
                          (e) => e..repeat = RepeatType.Everyweek,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Fertilizing) {
                        FFAppState().updateFertilizingReminderStruct(
                          (e) => e..repeat = RepeatType.Everyweek,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Repotting) {
                        FFAppState().updateRepottingReminderStruct(
                          (e) => e..repeat = RepeatType.Everyweek,
                        );
                        safeSetState(() {});
                      } else {
                        return;
                      }

                      await Future.delayed(
                        Duration(
                          milliseconds: 100,
                        ),
                      );
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: double.infinity,
                      height: 60.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).accent1,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Builder(
                              builder: (context) {
                                if (() {
                                  if (widget.remindType ==
                                      RemindType.Weatering) {
                                    return (FFAppState()
                                            .WateringReminder
                                            .repeat ==
                                        RepeatType.Everyweek);
                                  } else if (widget.remindType ==
                                      RemindType.Fertilizing) {
                                    return (FFAppState()
                                            .FertilizingReminder
                                            .repeat ==
                                        RepeatType.Everyweek);
                                  } else {
                                    return (FFAppState()
                                            .RepottingReminder
                                            .repeat ==
                                        RepeatType.Everyweek);
                                  }
                                }()) {
                                  return Icon(
                                    FFIcons.kcheckCircleFill,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24.0,
                                  );
                                } else {
                                  return Icon(
                                    FFIcons.kcircleBold,
                                    color: FlutterFlowTheme.of(context).accent4,
                                    size: 24.0,
                                  );
                                }
                              },
                            ),
                            Text(
                              'Every week',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      if (widget.remindType == RemindType.Weatering) {
                        FFAppState().updateWateringReminderStruct(
                          (e) => e..repeat = RepeatType.Everymonth,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Fertilizing) {
                        FFAppState().updateFertilizingReminderStruct(
                          (e) => e..repeat = RepeatType.Everymonth,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Repotting) {
                        FFAppState().updateRepottingReminderStruct(
                          (e) => e..repeat = RepeatType.Everymonth,
                        );
                        safeSetState(() {});
                      } else {
                        return;
                      }

                      await Future.delayed(
                        Duration(
                          milliseconds: 100,
                        ),
                      );
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: double.infinity,
                      height: 60.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).accent1,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Builder(
                              builder: (context) {
                                if (() {
                                  if (widget.remindType ==
                                      RemindType.Weatering) {
                                    return (FFAppState()
                                            .WateringReminder
                                            .repeat ==
                                        RepeatType.Everymonth);
                                  } else if (widget.remindType ==
                                      RemindType.Fertilizing) {
                                    return (FFAppState()
                                            .FertilizingReminder
                                            .repeat ==
                                        RepeatType.Everymonth);
                                  } else {
                                    return (FFAppState()
                                            .RepottingReminder
                                            .repeat ==
                                        RepeatType.Everymonth);
                                  }
                                }()) {
                                  return Icon(
                                    FFIcons.kcheckCircleFill,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24.0,
                                  );
                                } else {
                                  return Icon(
                                    FFIcons.kcircleBold,
                                    color: FlutterFlowTheme.of(context).accent4,
                                    size: 24.0,
                                  );
                                }
                              },
                            ),
                            Text(
                              'Every month',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      if (widget.remindType == RemindType.Weatering) {
                        FFAppState().updateWateringReminderStruct(
                          (e) => e..repeat = RepeatType.NotSet,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Fertilizing) {
                        FFAppState().updateFertilizingReminderStruct(
                          (e) => e..repeat = RepeatType.NotSet,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Repotting) {
                        FFAppState().updateRepottingReminderStruct(
                          (e) => e..repeat = RepeatType.NotSet,
                        );
                        safeSetState(() {});
                      } else {
                        return;
                      }

                      await Future.delayed(
                        Duration(
                          milliseconds: 100,
                        ),
                      );
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: double.infinity,
                      height: 60.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).accent1,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Builder(
                              builder: (context) {
                                if (() {
                                  if (widget.remindType ==
                                      RemindType.Weatering) {
                                    return (FFAppState()
                                            .WateringReminder
                                            .repeat ==
                                        RepeatType.NotSet);
                                  } else if (widget.remindType ==
                                      RemindType.Fertilizing) {
                                    return (FFAppState()
                                            .FertilizingReminder
                                            .repeat ==
                                        RepeatType.NotSet);
                                  } else {
                                    return (FFAppState()
                                            .RepottingReminder
                                            .repeat ==
                                        RepeatType.NotSet);
                                  }
                                }()) {
                                  return Icon(
                                    FFIcons.kcheckCircleFill,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24.0,
                                  );
                                } else {
                                  return Icon(
                                    FFIcons.kcircleBold,
                                    color: FlutterFlowTheme.of(context).accent4,
                                    size: 24.0,
                                  );
                                }
                              },
                            ),
                            Text(
                              'Not Set',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    fontSize: 18.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                            ),
                          ].divide(SizedBox(width: 12.0)),
                        ),
                      ),
                    ),
                  ),
                  InkWell(
                    splashColor: Colors.transparent,
                    focusColor: Colors.transparent,
                    hoverColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () async {
                      if (widget.remindType == RemindType.Weatering) {
                        FFAppState().updateWateringReminderStruct(
                          (e) => e..repeat = RepeatType.Custom,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Fertilizing) {
                        FFAppState().updateFertilizingReminderStruct(
                          (e) => e..repeat = RepeatType.Custom,
                        );
                        safeSetState(() {});
                      } else if (widget.remindType == RemindType.Repotting) {
                        FFAppState().updateRepottingReminderStruct(
                          (e) => e..repeat = RepeatType.Custom,
                        );
                        safeSetState(() {});
                      } else {
                        return;
                      }

                      await Future.delayed(
                        Duration(
                          milliseconds: 100,
                        ),
                      );
                      Navigator.pop(context);
                      await Future.delayed(
                        Duration(
                          milliseconds: 100,
                        ),
                      );
                      if (widget.remindType == RemindType.Weatering) {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          barrierColor: FlutterFlowTheme.of(context).barrier,
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: RepeatWidget(
                                initialValue:
                                    FFAppState().WateringReminder.customRepeat,
                                callback: (repeat) async {
                                  FFAppState().updateWateringReminderStruct(
                                    (e) => e..customRepeat = repeat,
                                  );
                                  safeSetState(() {});
                                },
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));
                      } else if (widget.remindType == RemindType.Fertilizing) {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          barrierColor: FlutterFlowTheme.of(context).barrier,
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: RepeatWidget(
                                initialValue: FFAppState()
                                    .FertilizingReminder
                                    .customRepeat,
                                callback: (repeat) async {
                                  FFAppState().updateFertilizingReminderStruct(
                                    (e) => e..customRepeat = repeat,
                                  );
                                  safeSetState(() {});
                                },
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));
                      } else if (widget.remindType == RemindType.Repotting) {
                        await showModalBottomSheet(
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          barrierColor: FlutterFlowTheme.of(context).barrier,
                          context: context,
                          builder: (context) {
                            return Padding(
                              padding: MediaQuery.viewInsetsOf(context),
                              child: RepeatWidget(
                                initialValue:
                                    FFAppState().RepottingReminder.customRepeat,
                                callback: (repeat) async {
                                  FFAppState().updateRepottingReminderStruct(
                                    (e) => e..customRepeat = repeat,
                                  );
                                  safeSetState(() {});
                                },
                              ),
                            );
                          },
                        ).then((value) => safeSetState(() {}));
                      } else {
                        return;
                      }

                      _model.updatePage(() {});
                    },
                    child: Container(
                      width: double.infinity,
                      height: 60.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).accent1,
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Builder(
                                    builder: (context) {
                                      if (() {
                                        if (widget.remindType ==
                                            RemindType.Weatering) {
                                          return (FFAppState()
                                                  .WateringReminder
                                                  .repeat ==
                                              RepeatType.Custom);
                                        } else if (widget.remindType ==
                                            RemindType.Fertilizing) {
                                          return (FFAppState()
                                                  .FertilizingReminder
                                                  .repeat ==
                                              RepeatType.Custom);
                                        } else {
                                          return (FFAppState()
                                                  .RepottingReminder
                                                  .repeat ==
                                              RepeatType.Custom);
                                        }
                                      }()) {
                                        return Icon(
                                          FFIcons.kcheckCircleFill,
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          size: 24.0,
                                        );
                                      } else {
                                        return Icon(
                                          FFIcons.kcircleBold,
                                          color: FlutterFlowTheme.of(context)
                                              .accent4,
                                          size: 24.0,
                                        );
                                      }
                                    },
                                  ),
                                ),
                                Expanded(
                                  child: Align(
                                    alignment: AlignmentDirectional(-1.0, 0.0),
                                    child: Text(
                                      'Custom',
                                      style: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .override(
                                            font: GoogleFonts.albertSans(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                            ),
                                            fontSize: 18.0,
                                            letterSpacing: 0.0,
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                            lineHeight: 1.4,
                                          ),
                                    ),
                                  ),
                                ),
                              ]
                                  .divide(SizedBox(width: 12.0))
                                  .addToStart(SizedBox(width: 16.0)),
                            ),
                          ),
                          Expanded(
                            child: Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (() {
                                  if (widget.remindType ==
                                      RemindType.Weatering) {
                                    return (FFAppState()
                                            .WateringReminder
                                            .repeat ==
                                        RepeatType.Custom);
                                  } else if (widget.remindType ==
                                      RemindType.Fertilizing) {
                                    return (FFAppState()
                                            .FertilizingReminder
                                            .repeat ==
                                        RepeatType.Custom);
                                  } else {
                                    return (FFAppState()
                                            .RepottingReminder
                                            .repeat ==
                                        RepeatType.Custom);
                                  }
                                }())
                                  Align(
                                    alignment: AlignmentDirectional(1.0, 0.0),
                                    child: RichText(
                                      textScaler:
                                          MediaQuery.of(context).textScaler,
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: 'Every ',
                                            style: FlutterFlowTheme.of(context)
                                                .titleSmall
                                                .override(
                                                  font: GoogleFonts.albertSans(
                                                    fontWeight:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontWeight,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleSmall
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  letterSpacing: 0.0,
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleSmall
                                                          .fontStyle,
                                                  lineHeight: 1.4,
                                                ),
                                          ),
                                          TextSpan(
                                            text: () {
                                              if (widget.remindType ==
                                                  RemindType.Weatering) {
                                                return FFAppState()
                                                    .WateringReminder
                                                    .customRepeat
                                                    .value;
                                              } else if (widget.remindType ==
                                                  RemindType.Fertilizing) {
                                                return FFAppState()
                                                    .FertilizingReminder
                                                    .customRepeat
                                                    .value;
                                              } else {
                                                return FFAppState()
                                                    .RepottingReminder
                                                    .customRepeat
                                                    .value;
                                              }
                                            }()
                                                .toString(),
                                            style: TextStyle(),
                                          ),
                                          TextSpan(
                                            text: ' ',
                                            style: TextStyle(),
                                          ),
                                          TextSpan(
                                            text: () {
                                              if (widget.remindType ==
                                                  RemindType.Weatering) {
                                                return FFAppState()
                                                    .WateringReminder
                                                    .customRepeat
                                                    .type
                                                    .name;
                                              } else if (widget.remindType ==
                                                  RemindType.Fertilizing) {
                                                return FFAppState()
                                                    .FertilizingReminder
                                                    .customRepeat
                                                    .type
                                                    .name;
                                              } else {
                                                return FFAppState()
                                                    .RepottingReminder
                                                    .customRepeat
                                                    .type
                                                    .name;
                                              }
                                            }(),
                                            style: TextStyle(),
                                          )
                                        ],
                                        style: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              font: GoogleFonts.albertSans(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleSmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                              lineHeight: 1.4,
                                            ),
                                      ),
                                    ),
                                  ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Icon(
                                    FFIcons.kcaretRightBold,
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    size: 24.0,
                                  ),
                                ),
                              ]
                                  .divide(SizedBox(width: 12.0))
                                  .addToEnd(SizedBox(width: 16.0)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ].divide(SizedBox(height: 4.0)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
