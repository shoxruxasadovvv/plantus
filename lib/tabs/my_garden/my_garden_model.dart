import '/empty/empty_plants/empty_plants_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/loading/loading_image_garden1/loading_image_garden1_widget.dart';
import '/loading/loading_image_garden2/loading_image_garden2_widget.dart';
import '/loading/loading_image_garden3/loading_image_garden3_widget.dart';
import '/widgets/navigation/navigation_widget.dart';
import '/index.dart';
import 'my_garden_widget.dart' show MyGardenWidget;
import 'package:flutter/material.dart';

class MyGardenModel extends FlutterFlowModel<MyGardenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EmptyPlants component.
  late EmptyPlantsModel emptyPlantsModel1;
  // Model for loadingImageGarden3 component.
  late LoadingImageGarden3Model loadingImageGarden3Model1;
  // Model for loadingImageGarden2 component.
  late LoadingImageGarden2Model loadingImageGarden2Model1;
  // Model for loadingImageGarden1 component.
  late LoadingImageGarden1Model loadingImageGarden1Model1;
  // Models for loadingImageGarden3 dynamic component.
  late FlutterFlowDynamicModels<LoadingImageGarden3Model>
      loadingImageGarden3Models2;
  // Models for loadingImageGarden2 dynamic component.
  late FlutterFlowDynamicModels<LoadingImageGarden2Model>
      loadingImageGarden2Models2;
  // Models for loadingImageGarden1 dynamic component.
  late FlutterFlowDynamicModels<LoadingImageGarden1Model>
      loadingImageGarden1Models2;
  // Model for EmptyPlants component.
  late EmptyPlantsModel emptyPlantsModel2;
  // Model for Navigation component.
  late NavigationModel navigationModel;

  @override
  void initState(BuildContext context) {
    emptyPlantsModel1 = createModel(context, () => EmptyPlantsModel());
    loadingImageGarden3Model1 =
        createModel(context, () => LoadingImageGarden3Model());
    loadingImageGarden2Model1 =
        createModel(context, () => LoadingImageGarden2Model());
    loadingImageGarden1Model1 =
        createModel(context, () => LoadingImageGarden1Model());
    loadingImageGarden3Models2 =
        FlutterFlowDynamicModels(() => LoadingImageGarden3Model());
    loadingImageGarden2Models2 =
        FlutterFlowDynamicModels(() => LoadingImageGarden2Model());
    loadingImageGarden1Models2 =
        FlutterFlowDynamicModels(() => LoadingImageGarden1Model());
    emptyPlantsModel2 = createModel(context, () => EmptyPlantsModel());
    navigationModel = createModel(context, () => NavigationModel());
  }

  @override
  void dispose() {
    emptyPlantsModel1.dispose();
    loadingImageGarden3Model1.dispose();
    loadingImageGarden2Model1.dispose();
    loadingImageGarden1Model1.dispose();
    loadingImageGarden3Models2.dispose();
    loadingImageGarden2Models2.dispose();
    loadingImageGarden1Models2.dispose();
    emptyPlantsModel2.dispose();
    navigationModel.dispose();
  }
}
