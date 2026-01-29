import '/backend/api_requests/api_calls.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/tabs/home/card_article/card_article_widget.dart';
import '/tabs/home/search_button/search_button_widget.dart';
import '/widgets/navigation/navigation_widget.dart';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in Home widget.
  List<UsersRow>? userCollection;
  // Stores action output result for [Backend Call - API (Weather)] action in Home widget.
  ApiCallResponse? weather;
  // Stores action output result for [Backend Call - API (Location)] action in Home widget.
  ApiCallResponse? location;
  // Model for SearchButton component.
  late SearchButtonModel searchButtonModel;
  // Stores action output result for [Backend Call - Query Rows] action in RippleBuilderWidget widget.
  List<AiRow>? chat;
  // Stores action output result for [Backend Call - Insert Row] action in RippleBuilderWidget widget.
  AiRow? newChat;
  // Models for CardArticle dynamic component.
  late FlutterFlowDynamicModels<CardArticleModel> cardArticleModels;
  // Model for Navigation component.
  late NavigationModel navigationModel;

  @override
  void initState(BuildContext context) {
    searchButtonModel = createModel(context, () => SearchButtonModel());
    cardArticleModels = FlutterFlowDynamicModels(() => CardArticleModel());
    navigationModel = createModel(context, () => NavigationModel());
  }

  @override
  void dispose() {
    searchButtonModel.dispose();
    cardArticleModels.dispose();
    navigationModel.dispose();
  }
}
