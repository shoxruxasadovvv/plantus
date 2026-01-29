import '/empty/empty_assistant/empty_assistant_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/widgets/navigation/navigation_widget.dart';
import '/index.dart';
import 'assistant_widget.dart' show AssistantWidget;
import 'package:flutter/material.dart';

class AssistantModel extends FlutterFlowModel<AssistantWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EmptyAssistant component.
  late EmptyAssistantModel emptyAssistantModel;
  // Model for Navigation component.
  late NavigationModel navigationModel;

  @override
  void initState(BuildContext context) {
    emptyAssistantModel = createModel(context, () => EmptyAssistantModel());
    navigationModel = createModel(context, () => NavigationModel());
  }

  @override
  void dispose() {
    emptyAssistantModel.dispose();
    navigationModel.dispose();
  }
}
