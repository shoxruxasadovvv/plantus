import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'navigation_widget.dart' show NavigationWidget;
import 'package:flutter/material.dart';

class NavigationModel extends FlutterFlowModel<NavigationWidget> {
  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Backend Call - Query Rows] action in Tab widget.
  List<AiRow>? chat;
  // Stores action output result for [Backend Call - Insert Row] action in Tab widget.
  AiRow? newChat;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
