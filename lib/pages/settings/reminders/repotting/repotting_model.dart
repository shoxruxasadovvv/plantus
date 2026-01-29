import '/empty/empty_repotting/empty_repotting_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'repotting_widget.dart' show RepottingWidget;
import 'package:flutter/material.dart';

class RepottingModel extends FlutterFlowModel<RepottingWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EmptyRepotting component.
  late EmptyRepottingModel emptyRepottingModel;

  @override
  void initState(BuildContext context) {
    emptyRepottingModel = createModel(context, () => EmptyRepottingModel());
  }

  @override
  void dispose() {
    emptyRepottingModel.dispose();
  }
}
