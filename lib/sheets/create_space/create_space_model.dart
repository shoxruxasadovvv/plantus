import '/flutter_flow/flutter_flow_util.dart';
import 'create_space_widget.dart' show CreateSpaceWidget;
import 'package:flutter/material.dart';

class CreateSpaceModel extends FlutterFlowModel<CreateSpaceWidget> {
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
