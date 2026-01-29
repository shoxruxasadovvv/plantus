import '/flutter_flow/flutter_flow_util.dart';
import '/pages/settings/loading_location/loading_location_widget.dart';
import 'location_widget.dart' show LocationWidget;
import 'package:flutter/material.dart';

class LocationModel extends FlutterFlowModel<LocationWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for Search widget.
  FocusNode? searchFocusNode;
  TextEditingController? searchTextController;
  String? Function(BuildContext, String?)? searchTextControllerValidator;
  // Model for LoadingLocation component.
  late LoadingLocationModel loadingLocationModel;

  @override
  void initState(BuildContext context) {
    loadingLocationModel = createModel(context, () => LoadingLocationModel());
  }

  @override
  void dispose() {
    searchFocusNode?.dispose();
    searchTextController?.dispose();

    loadingLocationModel.dispose();
  }
}
