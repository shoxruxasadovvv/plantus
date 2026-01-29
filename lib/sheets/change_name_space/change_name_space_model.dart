import '/flutter_flow/flutter_flow_util.dart';
import 'change_name_space_widget.dart' show ChangeNameSpaceWidget;
import 'package:flutter/material.dart';

class ChangeNameSpaceModel extends FlutterFlowModel<ChangeNameSpaceWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for SpaceName widget.
  FocusNode? spaceNameFocusNode;
  TextEditingController? spaceNameTextController;
  String? Function(BuildContext, String?)? spaceNameTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    spaceNameFocusNode?.dispose();
    spaceNameTextController?.dispose();
  }
}
