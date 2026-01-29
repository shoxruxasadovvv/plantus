import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/pages/overview/widgets/need_help/need_help_widget.dart';
import '/pages/overview/widgets/plant_about/plant_about_widget.dart';
import '/pages/overview/widgets/plant_care_plan/plant_care_plan_widget.dart';
import '/pages/overview/widgets/plant_diseases/plant_diseases_widget.dart';
import '/pages/overview/widgets/plant_journals/plant_journals_widget.dart';
import '/pages/overview/widgets/plant_labels/plant_labels_widget.dart';
import '/sheets/select_spaces/select_spaces_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:smooth_page_indicator/smooth_page_indicator.dart'
    as smooth_page_indicator;
import 'package:sticky_headers/sticky_headers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'plant_model.dart';
export 'plant_model.dart';

class PlantWidget extends StatefulWidget {
  const PlantWidget({
    super.key,
    this.plant,
    required this.isGarden,
    this.snap,
  });

  final GardenRow? plant;
  final bool? isGarden;
  final SnapsRow? snap;

  static String routeName = 'Plant';
  static String routePath = '/plant';

  @override
  State<PlantWidget> createState() => _PlantWidgetState();
}

class _PlantWidgetState extends State<PlantWidget> {
  late PlantModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PlantModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        body: Container(
          width: double.infinity,
          height: double.infinity,
          child: Stack(
            children: [
              SingleChildScrollView(
                primary: false,
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Transform.scale(
                      scaleX: 1.1,
                      scaleY: 1.1,
                      origin: Offset(0, -100.0),
                      child: Builder(
                        builder: (context) {
                          final images = (widget.isGarden!
                                      ? widget.plant?.images
                                      : widget.snap?.images)
                                  ?.toList() ??
                              [];

                          return Container(
                            width: double.infinity,
                            height: MediaQuery.sizeOf(context).width * 0.8,
                            child: Stack(
                              children: [
                                PageView.builder(
                                  controller: _model.pageViewController ??=
                                      PageController(
                                          initialPage: max(
                                              0, min(0, images.length - 1))),
                                  scrollDirection: Axis.horizontal,
                                  itemCount: images.length,
                                  itemBuilder: (context, imagesIndex) {
                                    final imagesItem = images[imagesIndex];
                                    return InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        await Navigator.push(
                                          context,
                                          PageTransition(
                                            type: PageTransitionType.fade,
                                            child: FlutterFlowExpandedImageView(
                                              image: Image.network(
                                                imagesItem,
                                                fit: BoxFit.contain,
                                              ),
                                              allowRotation: false,
                                              tag: imagesItem,
                                              useHeroAnimation: true,
                                            ),
                                          ),
                                        );
                                      },
                                      child: Hero(
                                        tag: imagesItem,
                                        transitionOnUserGestures: true,
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(0.0),
                                          child: Image.network(
                                            imagesItem,
                                            width: double.infinity,
                                            height: double.infinity,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                Align(
                                  alignment: AlignmentDirectional(0.0, 1.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 50.0),
                                    child: smooth_page_indicator
                                        .SmoothPageIndicator(
                                      controller: _model.pageViewController ??=
                                          PageController(
                                              initialPage: max(0,
                                                  min(0, images.length - 1))),
                                      count: images.length,
                                      axisDirection: Axis.horizontal,
                                      onDotClicked: (i) async {
                                        await _model.pageViewController!
                                            .animateToPage(
                                          i,
                                          duration: Duration(milliseconds: 500),
                                          curve: Curves.ease,
                                        );
                                        safeSetState(() {});
                                      },
                                      effect: smooth_page_indicator
                                          .ExpandingDotsEffect(
                                        expansionFactor: 3.0,
                                        spacing: 4.0,
                                        radius: 8.0,
                                        dotWidth: 7.5,
                                        dotHeight: 7.5,
                                        dotColor: Color(0x3FFFFFFF),
                                        activeDotColor:
                                            FlutterFlowTheme.of(context)
                                                .primaryBackground,
                                        paintStyle: PaintingStyle.fill,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                    StickyHeader(
                      overlapHeaders: false,
                      header: Container(
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(0.0),
                            bottomRight: Radius.circular(0.0),
                            topLeft: Radius.circular(32.0),
                            topRight: Radius.circular(32.0),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(0.0, -1.0),
                              child: Padding(
                                padding: EdgeInsets.all(25.0),
                                child: Container(
                                  width: 48.0,
                                  height: 6.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).accent4,
                                    borderRadius: BorderRadius.circular(50.0),
                                  ),
                                ),
                              ),
                            ),
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 16.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.isGarden!
                                        ? widget.plant!.name!
                                        : widget.snap!.name!,
                                    style: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .override(
                                          font: GoogleFonts.albertSans(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                          ),
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .headlineSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                  Text(
                                    widget.isGarden!
                                        ? widget.plant!.description!
                                        : widget.snap!.description!,
                                    style: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.albertSans(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      content: Container(
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(0.0),
                            bottomRight: Radius.circular(0.0),
                            topLeft: Radius.circular(0.0),
                            topRight: Radius.circular(0.0),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            wrapWithModel(
                              model: _model.plantLabelsModel,
                              updateCallback: () => safeSetState(() {}),
                              child: PlantLabelsWidget(
                                labels: widget.isGarden!
                                    ? widget.plant!.labels
                                    : widget.snap!.labels,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.needHelpModel,
                              updateCallback: () => safeSetState(() {}),
                              child: NeedHelpWidget(),
                            ),
                            wrapWithModel(
                              model: _model.plantAboutModel,
                              updateCallback: () => safeSetState(() {}),
                              child: PlantAboutWidget(
                                overview: widget.isGarden!
                                    ? widget.plant!.overview!
                                    : widget.snap!.overview!,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.plantCarePlanModel,
                              updateCallback: () => safeSetState(() {}),
                              child: PlantCarePlanWidget(
                                careplan: widget.isGarden!
                                    ? widget.plant!.customcareplan
                                    : widget.snap!.careplan!,
                                isGarden: widget.isGarden!,
                                garden: widget.plant,
                                snap: widget.snap,
                              ),
                            ),
                            wrapWithModel(
                              model: _model.plantDiseasesModel,
                              updateCallback: () => safeSetState(() {}),
                              child: PlantDiseasesWidget(
                                plantDescription: widget.isGarden!
                                    ? widget.plant!.description!
                                    : widget.snap!.description!,
                                diseases: widget.isGarden!
                                    ? widget.plant!.disease
                                    : widget.snap!.disease,
                              ),
                            ),
                            if (widget.isGarden ?? true)
                              wrapWithModel(
                                model: _model.plantJournalsModel,
                                updateCallback: () => safeSetState(() {}),
                                child: PlantJournalsWidget(
                                  journals: widget.plant!.journals,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ].addToEnd(
                      SizedBox(height: !widget.isGarden! ? 100.0 : 20.0)),
                ),
              ),
              Align(
                alignment: AlignmentDirectional(1.0, -1.0),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
                  child: SafeArea(
                    child: Container(
                      height: 56.0,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(0.0),
                      ),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 6.0, 0.0, 6.0),
                        child: FlutterFlowIconButton(
                          borderRadius: 50.0,
                          buttonSize: 44.0,
                          fillColor: Color(0x66000000),
                          icon: Icon(
                            FFIcons.kxBold,
                            color: FlutterFlowTheme.of(context).info,
                            size: 24.0,
                          ),
                          onPressed: () async {
                            context.safePop();
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              if (!widget.isGarden!)
                Align(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0x00FFFFFF),
                          FlutterFlowTheme.of(context).secondaryBackground
                        ],
                        stops: [0.0, 0.0],
                        begin: AlignmentDirectional(0.0, -1.0),
                        end: AlignmentDirectional(0, 1.0),
                      ),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(0.0),
                        bottomRight: Radius.circular(0.0),
                        topLeft: Radius.circular(0.0),
                        topRight: Radius.circular(0.0),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0, 16.0, 16.0, 32.0),
                      child: FutureBuilder<List<GardenRow>>(
                        future: GardenTable().querySingleRow(
                          queryFn: (q) => q
                              .eqOrNull(
                                'user',
                                currentUserUid,
                              )
                              .eqOrNull(
                                'name',
                                widget.snap?.name,
                              ),
                        ),
                        builder: (context, snapshot) {
                          // Customize what your widget looks like when it's loading.
                          if (!snapshot.hasData) {
                            return Center(
                              child: SizedBox(
                                width: 24.0,
                                height: 24.0,
                                child: SpinKitThreeBounce(
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 24.0,
                                ),
                              ),
                            );
                          }
                          List<GardenRow> buttonGardenRowList = snapshot.data!;

                          final buttonGardenRow = buttonGardenRowList.isNotEmpty
                              ? buttonGardenRowList.first
                              : null;

                          return FFButtonWidget(
                            onPressed: () async {
                              if (buttonGardenRow?.id != null) {
                                context.goNamed(
                                  PlantWidget.routeName,
                                  queryParameters: {
                                    'isGarden': serializeParam(
                                      true,
                                      ParamType.bool,
                                    ),
                                    'plant': serializeParam(
                                      buttonGardenRow,
                                      ParamType.SupabaseRow,
                                    ),
                                  }.withoutNulls,
                                );

                                await actions.updatePlantNotifications(
                                  buttonGardenRow!,
                                );
                              } else {
                                _model.addToGarden =
                                    await GardenTable().insert({
                                  'name': widget.snap?.name,
                                  'description': widget.snap?.description,
                                  'labels': widget.snap?.labels,
                                  'images': widget.snap?.images,
                                  'overview': widget.snap?.overview,
                                  'careplan': widget.snap?.careplan,
                                  'disease': widget.snap?.disease,
                                  'user': currentUserUid,
                                  'customcareplan': widget.snap?.careplan,
                                  'journals': functions.emptyJsonList(),
                                });
                                await showModalBottomSheet(
                                  isScrollControlled: true,
                                  backgroundColor: Colors.transparent,
                                  barrierColor:
                                      FlutterFlowTheme.of(context).barrier,
                                  enableDrag: false,
                                  context: context,
                                  builder: (context) {
                                    return GestureDetector(
                                      onTap: () {
                                        FocusScope.of(context).unfocus();
                                        FocusManager.instance.primaryFocus
                                            ?.unfocus();
                                      },
                                      child: Padding(
                                        padding:
                                            MediaQuery.viewInsetsOf(context),
                                        child: SelectSpacesWidget(
                                          callback: (space) async {
                                            await GroupsTable().update(
                                              data: {
                                                'plant_id': functions.addId(
                                                    space.plantId.toList(),
                                                    _model.addToGarden!.id),
                                              },
                                              matchingRows: (rows) =>
                                                  rows.eqOrNull(
                                                'id',
                                                space.id,
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    );
                                  },
                                ).then((value) => safeSetState(() {}));

                                context.goNamed(
                                  PlantWidget.routeName,
                                  queryParameters: {
                                    'isGarden': serializeParam(
                                      true,
                                      ParamType.bool,
                                    ),
                                    'plant': serializeParam(
                                      _model.addToGarden,
                                      ParamType.SupabaseRow,
                                    ),
                                  }.withoutNulls,
                                  extra: <String, dynamic>{
                                    kTransitionInfoKey: TransitionInfo(
                                      hasTransition: true,
                                      transitionType: PageTransitionType.fade,
                                      duration: Duration(milliseconds: 0),
                                    ),
                                  },
                                );

                                await actions.setupPlantNotifications(
                                  _model.addToGarden!,
                                );
                              }

                              safeSetState(() {});
                            },
                            text: buttonGardenRow?.id != null
                                ? 'See your Garden'
                                : 'Add to My Garden',
                            options: FFButtonOptions(
                              width: double.infinity,
                              height: 56.0,
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              iconPadding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 0.0, 0.0, 0.0),
                              color: FlutterFlowTheme.of(context).primary,
                              textStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).info,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                              elevation: 0.0,
                              borderRadius: BorderRadius.circular(50.0),
                            ),
                          );
                        },
                      ),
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
