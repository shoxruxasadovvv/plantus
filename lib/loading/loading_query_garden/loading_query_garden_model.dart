import '/flutter_flow/flutter_flow_util.dart';
import '/loading/loading_query_garden_snaps/loading_query_garden_snaps_widget.dart';
import 'loading_query_garden_widget.dart' show LoadingQueryGardenWidget;
import 'package:flutter/material.dart';

class LoadingQueryGardenModel
    extends FlutterFlowModel<LoadingQueryGardenWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for LoadingQueryGardenSnaps component.
  late LoadingQueryGardenSnapsModel loadingQueryGardenSnapsModel;

  @override
  void initState(BuildContext context) {
    loadingQueryGardenSnapsModel =
        createModel(context, () => LoadingQueryGardenSnapsModel());
  }

  @override
  void dispose() {
    loadingQueryGardenSnapsModel.dispose();
  }
}
