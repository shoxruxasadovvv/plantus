import '/flutter_flow/flutter_flow_util.dart';
import 'change_name_garden_widget.dart' show ChangeNameGardenWidget;
import 'package:flutter/material.dart';

class ChangeNameGardenModel extends FlutterFlowModel<ChangeNameGardenWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for PlantName widget.
  FocusNode? plantNameFocusNode;
  TextEditingController? plantNameTextController;
  String? Function(BuildContext, String?)? plantNameTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    plantNameFocusNode?.dispose();
    plantNameTextController?.dispose();
  }
}
