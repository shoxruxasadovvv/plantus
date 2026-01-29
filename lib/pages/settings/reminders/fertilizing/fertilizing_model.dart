import '/empty/empty_fertilizing/empty_fertilizing_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'fertilizing_widget.dart' show FertilizingWidget;
import 'package:flutter/material.dart';

class FertilizingModel extends FlutterFlowModel<FertilizingWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EmptyFertilizing component.
  late EmptyFertilizingModel emptyFertilizingModel;

  @override
  void initState(BuildContext context) {
    emptyFertilizingModel = createModel(context, () => EmptyFertilizingModel());
  }

  @override
  void dispose() {
    emptyFertilizingModel.dispose();
  }
}
