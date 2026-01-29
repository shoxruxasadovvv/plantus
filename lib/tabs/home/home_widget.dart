import '/auth/supabase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/tabs/assistant/meter_light/meter_light_widget.dart';
import '/tabs/home/card_article/card_article_widget.dart';
import '/tabs/home/card_diagnose/card_diagnose_widget.dart';
import '/tabs/home/card_expert/card_expert_widget.dart';
import '/tabs/home/card_extra/card_extra_widget.dart';
import '/tabs/home/card_identify/card_identify_widget.dart';
import '/tabs/home/search_button/search_button_widget.dart';
import '/widgets/navigation/navigation_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'home_model.dart';
export 'home_model.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'Home';
  static String routePath = '/home';

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  LatLng? currentUserLocationValue;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      currentUserLocationValue =
          await getCurrentUserLocation(defaultLocation: LatLng(0.0, 0.0));
      await actions.permissionAction();
      if (FFAppState().isFirstStep) {
        context.goNamed(
          OnboardingWidget.routeName,
          extra: <String, dynamic>{
            kTransitionInfoKey: TransitionInfo(
              hasTransition: true,
              transitionType: PageTransitionType.fade,
              duration: Duration(milliseconds: 0),
            ),
          },
        );
      }
      if (loggedIn && !FFAppState().isInited) {
        _model.userCollection = await UsersTable().queryRows(
          queryFn: (q) => q.eqOrNull(
            'id',
            currentUserUid,
          ),
        );
        FFAppState().updateUserCollectionStruct(
          (e) => e
            ..id = _model.userCollection?.firstOrNull?.id
            ..name = _model.userCollection?.firstOrNull?.name
            ..email = _model.userCollection?.firstOrNull?.email,
        );
        safeSetState(() {});
      }
      if (!FFAppState().isInited) {
        _model.weather = await WeatherCall.call(
          lat: functions.latLon(true, currentUserLocationValue!),
          lon: functions.latLon(false, currentUserLocationValue!),
          units: FFAppState().Temperature?.name,
        );

        _model.location = await LocationCall.call(
          latlng: functions.stringfyLatLon(currentUserLocationValue!),
        );
      } else {
        FFAppState().isInited = true;
        safeSetState(() {});
        return;
      }

      if ((_model.location?.succeeded ?? true) &&
          (_model.weather?.succeeded ?? true)) {
        FFAppState().updateWeatherStruct(
          (e) => e
            ..temp = getJsonField(
              (_model.weather?.jsonBody ?? ''),
              r'''$.main.temp''',
            ).round()
            ..location = getJsonField(
              (_model.location?.jsonBody ?? ''),
              r'''$.results[0].address_components[3].long_name''',
            ).toString(),
        );
        FFAppState().isInited = true;
        safeSetState(() {});
      } else {
        FFAppState().isInited = true;
        safeSetState(() {});
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        appBar: !FFAppState().isFirstStep
            ? PreferredSize(
                preferredSize: Size.fromHeight(74.0),
                child: AppBar(
                  backgroundColor:
                      FlutterFlowTheme.of(context).secondaryBackground,
                  automaticallyImplyLeading: false,
                  title: Align(
                    alignment: AlignmentDirectional(-1.0, 0.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Icon(
                              FFIcons.kcloudSunFill,
                              color: FlutterFlowTheme.of(context).primary,
                              size: 30.0,
                            ),
                            RichText(
                              textScaler: MediaQuery.of(context).textScaler,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: valueOrDefault<String>(
                                      FFAppState().Weather.temp.toString(),
                                      '0',
                                    ),
                                    style: TextStyle(),
                                  ),
                                  TextSpan(
                                    text: valueOrDefault<String>(
                                      FFAppState().Temperature ==
                                              TemperatureUnits.metric
                                          ? ' °C'
                                          : ' °F',
                                      ' °C',
                                    ),
                                    style: TextStyle(),
                                  )
                                ],
                                style: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .override(
                                      font: GoogleFonts.albertSans(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                    ),
                              ),
                            ),
                          ].divide(SizedBox(width: 6.0)),
                        ),
                        Text(
                          FFAppState().Weather.location,
                          style:
                              FlutterFlowTheme.of(context).labelMedium.override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelMedium
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  actions: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          context.pushNamed(
                            ProWidget.routeName,
                            queryParameters: {
                              'isFirstStep': serializeParam(
                                false,
                                ParamType.bool,
                              ),
                            }.withoutNulls,
                          );
                        },
                        child: Container(
                          width: 89.0,
                          height: 36.0,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                FlutterFlowTheme.of(context).blue,
                                FlutterFlowTheme.of(context).primary
                              ],
                              stops: [0.0, 1.0],
                              begin: AlignmentDirectional(1.0, 0.0),
                              end: AlignmentDirectional(-1.0, 0),
                            ),
                            borderRadius: BorderRadius.circular(50.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                FFIcons.kcrownSimpleFill,
                                color: FlutterFlowTheme.of(context).info,
                                size: 24.0,
                              ),
                              Text(
                                'PRO',
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.albertSans(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).info,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                              ),
                            ].divide(SizedBox(width: 8.0)),
                          ),
                        ),
                      ),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                      ),
                    ),
                  ),
                  centerTitle: true,
                  toolbarHeight: 74.0,
                  elevation: 0.0,
                ),
              )
            : null,
        body: Visibility(
          visible: !FFAppState().isFirstStep,
          child: Stack(
            children: [
              SingleChildScrollView(
                primary: false,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (false)
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: wrapWithModel(
                          model: _model.searchButtonModel,
                          updateCallback: () => safeSetState(() {}),
                          child: SearchButtonWidget(),
                        ),
                      ),
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Text(
                            'Scanning Tools',
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  font: GoogleFonts.albertSans(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontStyle,
                                ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  height: 200.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 200.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 20.0,
                                    radiusTopRight: 20.0,
                                    radiusBottomLeft: 20.0,
                                    radiusBottomRight: 20.0,
                                    action: () async {
                                      if (!loggedIn) {
                                        context.pushNamed(
                                          StartedWidget.routeName,
                                          queryParameters: {
                                            'isFirstStep': serializeParam(
                                              false,
                                              ParamType.bool,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }

                                      context.pushNamed(
                                        ScannerWidget.routeName,
                                        queryParameters: {
                                          'initialMode': serializeParam(
                                            ScannerMode.Identify,
                                            ParamType.Enum,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                                    builder: () => CardIdentifyWidget(),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  height: 200.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 200.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 20.0,
                                    radiusTopRight: 20.0,
                                    radiusBottomLeft: 20.0,
                                    radiusBottomRight: 20.0,
                                    action: () async {
                                      if (!loggedIn) {
                                        context.pushNamed(
                                          StartedWidget.routeName,
                                          queryParameters: {
                                            'isFirstStep': serializeParam(
                                              false,
                                              ParamType.bool,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }

                                      context.pushNamed(
                                        ScannerWidget.routeName,
                                        queryParameters: {
                                          'initialMode': serializeParam(
                                            ScannerMode.Diagnose,
                                            ParamType.Enum,
                                          ),
                                        }.withoutNulls,
                                      );
                                    },
                                    builder: () => CardDiagnoseWidget(),
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(width: 12.0)),
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 4.0),
                          child: Text(
                            'Extra Tools',
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  font: GoogleFonts.albertSans(
                                    fontWeight: FontWeight.bold,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.bold,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontStyle,
                                ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Container(
                            width: double.infinity,
                            height: 106.0,
                            child: custom_widgets.RippleBuilderWidget(
                              width: double.infinity,
                              height: 106.0,
                              backgroundColor:
                                  FlutterFlowTheme.of(context).accent1,
                              hoverColor:
                                  FlutterFlowTheme.of(context).rippleHover,
                              rippleColor: FlutterFlowTheme.of(context).ripple,
                              radiusTopLeft: 20.0,
                              radiusTopRight: 20.0,
                              radiusBottomLeft: 20.0,
                              radiusBottomRight: 20.0,
                              action: () async {
                                var _shouldSetState = false;
                                if (!loggedIn) {
                                  context.pushNamed(
                                    StartedWidget.routeName,
                                    queryParameters: {
                                      'isFirstStep': serializeParam(
                                        false,
                                        ParamType.bool,
                                      ),
                                    }.withoutNulls,
                                  );

                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                }
                                if (FFAppState().chatCreated) {
                                  context.pushNamed(ChatWidget.routeName);

                                  if (_shouldSetState) safeSetState(() {});
                                  return;
                                }
                                _model.chat = await AiTable().queryRows(
                                  queryFn: (q) => q.eqOrNull(
                                    'user',
                                    currentUserUid,
                                  ),
                                );
                                _shouldSetState = true;
                                if (!(_model.chat != null &&
                                    (_model.chat)!.isNotEmpty)) {
                                  _model.newChat = await AiTable().insert({
                                    'user': currentUserUid,
                                    'messages': functions
                                        .firstNewMessage(MessagesStruct(
                                      message:
                                          'Hello! I’m Herbely Ai assistant. How can I help you today? I’m ready to help you!',
                                      whom: MessageType.ai,
                                      created: getCurrentTimestamp,
                                      photo: null,
                                      hasPhoto: false,
                                    )),
                                  });
                                  _shouldSetState = true;
                                  FFAppState().chatCreated = true;
                                  safeSetState(() {});
                                }

                                context.pushNamed(ChatWidget.routeName);

                                if (_shouldSetState) safeSetState(() {});
                              },
                              builder: () => CardExpertWidget(),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  height: 79.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 79.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 20.0,
                                    radiusTopRight: 20.0,
                                    radiusBottomLeft: 20.0,
                                    radiusBottomRight: 20.0,
                                    action: () async {
                                      if (!loggedIn) {
                                        context.pushNamed(
                                          StartedWidget.routeName,
                                          queryParameters: {
                                            'isFirstStep': serializeParam(
                                              false,
                                              ParamType.bool,
                                            ),
                                          }.withoutNulls,
                                        );

                                        return;
                                      }

                                      context
                                          .pushNamed(RemindersWidget.routeName);
                                    },
                                    builder: () => CardExtraWidget(
                                      title: 'Care Reminder',
                                      subtitle: 'Set care plan',
                                      premium: true,
                                    ),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Container(
                                  width: double.infinity,
                                  height: 79.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 79.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 20.0,
                                    radiusTopRight: 20.0,
                                    radiusBottomLeft: 20.0,
                                    radiusBottomRight: 20.0,
                                    action: () async {
                                      await showModalBottomSheet(
                                        isScrollControlled: true,
                                        backgroundColor: Colors.transparent,
                                        barrierColor:
                                            FlutterFlowTheme.of(context)
                                                .barrier,
                                        context: context,
                                        builder: (context) {
                                          return GestureDetector(
                                            onTap: () {
                                              FocusScope.of(context).unfocus();
                                              FocusManager.instance.primaryFocus
                                                  ?.unfocus();
                                            },
                                            child: Padding(
                                              padding: MediaQuery.viewInsetsOf(
                                                  context),
                                              child: MeterLightWidget(),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    builder: () => CardExtraWidget(
                                      title: 'Light Meter',
                                      subtitle: 'Check light intensity',
                                      premium: false,
                                    ),
                                  ),
                                ),
                              ),
                            ].divide(SizedBox(width: 12.0)),
                          ),
                        ),
                      ].divide(SizedBox(height: 12.0)),
                    ),
                    FutureBuilder<List<ArticleRow>>(
                      future: ArticleTable().queryRows(
                        queryFn: (q) => q,
                        limit: 10,
                      ),
                      builder: (context, snapshot) {
                        // Customize what your widget looks like when it's loading.
                        if (!snapshot.hasData) {
                          return Center(
                            child: SizedBox(
                              width: 50,
                              height: 50,
                              child: SpinKitThreeBounce(
                                color: Colors.transparent,
                                size: 0.0,
                              ),
                            ),
                          );
                        }
                        List<ArticleRow> articlesArticleRowList =
                            snapshot.data!;

                        return Container(
                          decoration: BoxDecoration(),
                          child: Visibility(
                            visible: articlesArticleRowList.isNotEmpty,
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 4.0),
                                  child: Text(
                                    'Articles for you',
                                    style: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .override(
                                          font: GoogleFonts.albertSans(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleLarge
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleLarge
                                                  .fontStyle,
                                        ),
                                  ),
                                ),
                                Builder(
                                  builder: (context) {
                                    final article =
                                        articlesArticleRowList.toList();

                                    return ListView.separated(
                                      padding: EdgeInsets.zero,
                                      primary: false,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: article.length,
                                      separatorBuilder: (_, __) =>
                                          SizedBox(height: 12.0),
                                      itemBuilder: (context, articleIndex) {
                                        final articleItem =
                                            article[articleIndex];
                                        return InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            context.pushNamed(
                                              ArticleWidget.routeName,
                                              queryParameters: {
                                                'article': serializeParam(
                                                  articleItem,
                                                  ParamType.SupabaseRow,
                                                ),
                                              }.withoutNulls,
                                            );
                                          },
                                          child: wrapWithModel(
                                            model: _model.cardArticleModels
                                                .getModel(
                                              articleItem.id,
                                              articleIndex,
                                            ),
                                            updateCallback: () =>
                                                safeSetState(() {}),
                                            child: CardArticleWidget(
                                              key: Key(
                                                'Keywmx_${articleItem.id}',
                                              ),
                                              article: articleItem,
                                            ),
                                          ),
                                        );
                                      },
                                    );
                                  },
                                ),
                              ].divide(SizedBox(height: 12.0)),
                            ),
                          ),
                        );
                      },
                    ),
                    SafeArea(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(),
                      ),
                    ),
                  ]
                      .divide(SizedBox(height: 16.0))
                      .addToStart(SizedBox(height: 12.0))
                      .addToEnd(SizedBox(height: isiOS ? 72.0 : 88.0)),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: wrapWithModel(
                  model: _model.navigationModel,
                  updateCallback: () => safeSetState(() {}),
                  child: NavigationWidget(
                    page: Navigation.Home,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
