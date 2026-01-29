import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'group_widget.dart' show GroupWidget;
import 'package:flutter/material.dart';

class GroupModel extends FlutterFlowModel<GroupWidget> {
  ///  Local state fields for this page.

  String? editedName;

  ///  State fields for stateful widgets in this page.

  Stream<List<GroupsRow>>? querySupabaseStream;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
