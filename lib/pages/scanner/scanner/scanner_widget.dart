import '/auth/supabase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/sheets/on_error/on_error_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'scanner_model.dart';
export 'scanner_model.dart';

class ScannerWidget extends StatefulWidget {
  const ScannerWidget({
    super.key,
    this.initialMode,
  });

  final ScannerMode? initialMode;

  static String routeName = 'Scanner';
  static String routePath = '/scanner';

  @override
  State<ScannerWidget> createState() => _ScannerWidgetState();
}

class _ScannerWidgetState extends State<ScannerWidget> {
  late ScannerModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ScannerModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          child: custom_widgets.CameraScannerWidget(
            width: double.infinity,
            height: double.infinity,
            initialMode: widget.initialMode,
            closeIcon: Icon(
              FFIcons.kxBold,
              color: FlutterFlowTheme.of(context).info,
              size: 28.0,
            ),
            activeLightIcon: Icon(
              FFIcons.klightningFill,
              color: FlutterFlowTheme.of(context).info,
              size: 28.0,
            ),
            disabledLightIcon: Icon(
              FFIcons.klightningBold,
              color: FlutterFlowTheme.of(context).info,
              size: 28.0,
            ),
            rotateCameraIcon: Icon(
              FFIcons.kcameraRotateBold,
              color: FlutterFlowTheme.of(context).info,
              size: 28.0,
            ),
            infoIcon: Icon(
              FFIcons.kinfoBold,
              color: FlutterFlowTheme.of(context).info,
              size: 28.0,
            ),
            onCapture: (uploadedFiles, mode) async {
              _model.plant = await actions.scannerPlantInformation(
                uploadedFiles.toList(),
                mode,
                'AIzaSyClHtPpCoQB5z_AK5QKisYFVnzfz90u0hk',
                'Ni45yUlvSWabgwvPyAZTDAHJWnhnb656Hhbk29xdy1fdg0eU9UkW9ZBH',
                (error) async {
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
                          child: OnErrorWidget(
                            error: error,
                          ),
                        ),
                      );
                    },
                  ).then((value) => safeSetState(() {}));
                },
              );
              _model.snap = await SnapsTable().insert({
                'name': _model.plant?.name,
                'description': _model.plant?.description,
                'labels': _model.plant?.labels,
                'images': _model.plant?.images,
                'overview': functions.toJsonOverview(_model.plant!.overview),
                'careplan': functions.toJsonCareplan(_model.plant!.careplan),
                'disease':
                    functions.toJsonDisease(_model.plant!.disease.toList()),
                'user': currentUserUid,
                'created_at': supaSerialize<DateTime>(getCurrentTimestamp),
              });

              context.goNamed(
                PlantWidget.routeName,
                queryParameters: {
                  'isGarden': serializeParam(
                    false,
                    ParamType.bool,
                  ),
                  'snap': serializeParam(
                    _model.snap,
                    ParamType.SupabaseRow,
                  ),
                }.withoutNulls,
              );

              safeSetState(() {});
            },
            onInfo: () async {
              context.pushNamed(InfoScannerWidget.routeName);
            },
            onClose: () async {
              context.safePop();
            },
          ),
        ),
      ),
    );
  }
}
