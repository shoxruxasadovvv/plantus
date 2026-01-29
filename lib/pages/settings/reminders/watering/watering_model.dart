import '/empty/empty_watering/empty_watering_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'watering_widget.dart' show WateringWidget;
import 'package:flutter/material.dart';

class WateringModel extends FlutterFlowModel<WateringWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EmptyWatering component.
  late EmptyWateringModel emptyWateringModel;

  @override
  void initState(BuildContext context) {
    emptyWateringModel = createModel(context, () => EmptyWateringModel());
  }

  @override
  void dispose() {
    emptyWateringModel.dispose();
  }
}
