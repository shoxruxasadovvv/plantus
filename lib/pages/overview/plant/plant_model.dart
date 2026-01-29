import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/overview/widgets/need_help/need_help_widget.dart';
import '/pages/overview/widgets/plant_about/plant_about_widget.dart';
import '/pages/overview/widgets/plant_care_plan/plant_care_plan_widget.dart';
import '/pages/overview/widgets/plant_diseases/plant_diseases_widget.dart';
import '/pages/overview/widgets/plant_journals/plant_journals_widget.dart';
import '/pages/overview/widgets/plant_labels/plant_labels_widget.dart';
import '/index.dart';
import 'plant_widget.dart' show PlantWidget;
import 'package:flutter/material.dart';

class PlantModel extends FlutterFlowModel<PlantWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Model for PlantLabels component.
  late PlantLabelsModel plantLabelsModel;
  // Model for NeedHelp component.
  late NeedHelpModel needHelpModel;
  // Model for PlantAbout component.
  late PlantAboutModel plantAboutModel;
  // Model for PlantCarePlan component.
  late PlantCarePlanModel plantCarePlanModel;
  // Model for PlantDiseases component.
  late PlantDiseasesModel plantDiseasesModel;
  // Model for PlantJournals component.
  late PlantJournalsModel plantJournalsModel;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  GardenRow? addToGarden;

  @override
  void initState(BuildContext context) {
    plantLabelsModel = createModel(context, () => PlantLabelsModel());
    needHelpModel = createModel(context, () => NeedHelpModel());
    plantAboutModel = createModel(context, () => PlantAboutModel());
    plantCarePlanModel = createModel(context, () => PlantCarePlanModel());
    plantDiseasesModel = createModel(context, () => PlantDiseasesModel());
    plantJournalsModel = createModel(context, () => PlantJournalsModel());
  }

  @override
  void dispose() {
    plantLabelsModel.dispose();
    needHelpModel.dispose();
    plantAboutModel.dispose();
    plantCarePlanModel.dispose();
    plantDiseasesModel.dispose();
    plantJournalsModel.dispose();
  }
}
