import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'scanner_widget.dart' show ScannerWidget;
import 'package:flutter/material.dart';

class ScannerModel extends FlutterFlowModel<ScannerWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - scannerPlantInformation] action in CameraScannerWidget widget.
  PlantInformationStruct? plant;
  // Stores action output result for [Backend Call - Insert Row] action in CameraScannerWidget widget.
  SnapsRow? snap;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
