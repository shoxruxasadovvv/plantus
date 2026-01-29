import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'repeat_widget.dart' show RepeatWidget;
import 'package:flutter/material.dart';

class RepeatModel extends FlutterFlowModel<RepeatWidget> {
  ///  Local state fields for this component.

  RepeatStruct? selected;
  void updateSelectedStruct(Function(RepeatStruct) updateFn) {
    updateFn(selected ??= RepeatStruct());
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
