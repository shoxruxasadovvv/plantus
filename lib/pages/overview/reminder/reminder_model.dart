import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'reminder_widget.dart' show ReminderWidget;
import 'package:flutter/material.dart';

class ReminderModel extends FlutterFlowModel<ReminderWidget> {
  ///  Local state fields for this page.

  PlantCarePlanItemStruct? selectedCarePlan;
  void updateSelectedCarePlanStruct(
      Function(PlantCarePlanItemStruct) updateFn) {
    updateFn(selectedCarePlan ??= PlantCarePlanItemStruct());
  }

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<GardenRow>? updatedPlant;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
