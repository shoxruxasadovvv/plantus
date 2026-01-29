import '/flutter_flow/flutter_flow_util.dart';
import '/loading/loading_image_garden1/loading_image_garden1_widget.dart';
import '/loading/loading_image_garden2/loading_image_garden2_widget.dart';
import '/loading/loading_image_garden3/loading_image_garden3_widget.dart';
import 'change_position_spaces_widget.dart' show ChangePositionSpacesWidget;
import 'package:flutter/material.dart';

class ChangePositionSpacesModel
    extends FlutterFlowModel<ChangePositionSpacesWidget> {
  ///  State fields for stateful widgets in this component.

  // Models for loadingImageGarden3 dynamic component.
  late FlutterFlowDynamicModels<LoadingImageGarden3Model>
      loadingImageGarden3Models;
  // Models for loadingImageGarden2 dynamic component.
  late FlutterFlowDynamicModels<LoadingImageGarden2Model>
      loadingImageGarden2Models;
  // Models for loadingImageGarden1 dynamic component.
  late FlutterFlowDynamicModels<LoadingImageGarden1Model>
      loadingImageGarden1Models;

  @override
  void initState(BuildContext context) {
    loadingImageGarden3Models =
        FlutterFlowDynamicModels(() => LoadingImageGarden3Model());
    loadingImageGarden2Models =
        FlutterFlowDynamicModels(() => LoadingImageGarden2Model());
    loadingImageGarden1Models =
        FlutterFlowDynamicModels(() => LoadingImageGarden1Model());
  }

  @override
  void dispose() {
    loadingImageGarden3Models.dispose();
    loadingImageGarden2Models.dispose();
    loadingImageGarden1Models.dispose();
  }
}
