import '/auth/base_auth_user_provider.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/sheets/feedback/feedback_widget.dart';
import '/sheets/logout/logout_widget.dart';
import '/sheets/temperature/temperature_widget.dart';
import '/tabs/profile/profile_button_icon/profile_button_icon_widget.dart';
import '/tabs/profile/profile_pro_button/profile_pro_button_widget.dart';
import '/widgets/navigation/navigation_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'profile_model.dart';
export 'profile_model.dart';

class ProfileWidget extends StatefulWidget {
  const ProfileWidget({super.key});

  static String routeName = 'Profile';
  static String routePath = '/profile';

  @override
  State<ProfileWidget> createState() => _ProfileWidgetState();
}

class _ProfileWidgetState extends State<ProfileWidget> {
  late ProfileModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ProfileModel());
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
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          title: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
            child: Text(
              'Profile',
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    font: GoogleFonts.albertSans(
                      fontWeight:
                          FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                    ),
                    letterSpacing: 0.0,
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineSmall.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineSmall.fontStyle,
                  ),
            ),
          ),
          actions: [],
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
          elevation: 0.0,
        ),
        body: Stack(
          children: [
            SafeArea(
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(),
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Builder(
                        builder: (context) {
                          if (loggedIn) {
                            return Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: InkWell(
                                splashColor: Colors.transparent,
                                focusColor: Colors.transparent,
                                hoverColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () async {
                                  context.pushNamed(PersonalWidget.routeName);
                                },
                                child: Container(
                                  width: double.infinity,
                                  height: 96.0,
                                  decoration: BoxDecoration(
                                    color: FlutterFlowTheme.of(context).accent1,
                                    borderRadius: BorderRadius.circular(24.0),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.all(16.0),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      children: [
                                        Builder(
                                          builder: (context) {
                                            if (FFAppState()
                                                .UserCollection
                                                .hasImage()) {
                                              return ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                                child: Image.network(
                                                  FFAppState()
                                                      .UserCollection
                                                      .image,
                                                  width: 64.0,
                                                  height: 64.0,
                                                  fit: BoxFit.cover,
                                                ),
                                              );
                                            } else {
                                              return ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                                child: Image.asset(
                                                  'assets/images/Avatar.png',
                                                  width: 64.0,
                                                  height: 64.0,
                                                  fit: BoxFit.cover,
                                                ),
                                              );
                                            }
                                          },
                                        ),
                                        Expanded(
                                          child: Column(
                                            mainAxisSize: MainAxisSize.max,
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.stretch,
                                            children: [
                                              Text(
                                                valueOrDefault<String>(
                                                  FFAppState()
                                                      .UserCollection
                                                      .name,
                                                  'Unknown',
                                                ),
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .titleLarge
                                                        .override(
                                                          font: GoogleFonts
                                                              .albertSans(
                                                            fontWeight:
                                                                FontWeight.w600,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .titleLarge
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w600,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .titleLarge
                                                                  .fontStyle,
                                                        ),
                                              ),
                                              Text(
                                                FFAppState()
                                                    .UserCollection
                                                    .email,
                                                style:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .override(
                                                          font: GoogleFonts
                                                              .albertSans(
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontStyle:
                                                                FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                          ),
                                                          letterSpacing: 0.0,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontStyle:
                                                              FlutterFlowTheme.of(
                                                                      context)
                                                                  .labelMedium
                                                                  .fontStyle,
                                                        ),
                                              ),
                                            ].divide(SizedBox(height: 2.0)),
                                          ),
                                        ),
                                        Icon(
                                          FFIcons.kpencilSimpleLineBold,
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          size: 24.0,
                                        ),
                                      ].divide(SizedBox(width: 12.0)),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          } else {
                            return Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  16.0, 0.0, 16.0, 0.0),
                              child: Container(
                                width: double.infinity,
                                height: 96.0,
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).accent1,
                                  borderRadius: BorderRadius.circular(24.0),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(16.0),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      ClipRRect(
                                        borderRadius:
                                            BorderRadius.circular(50.0),
                                        child: Image.asset(
                                          'assets/images/Avatar.png',
                                          width: 64.0,
                                          height: 64.0,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.stretch,
                                          children: [
                                            Text(
                                              'Anonym User',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleLarge
                                                  .override(
                                                    font:
                                                        GoogleFonts.albertSans(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleLarge
                                                              .fontStyle,
                                                    ),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w600,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontStyle,
                                                  ),
                                            ),
                                            Text(
                                              'Please login',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelMedium
                                                  .override(
                                                    font:
                                                        GoogleFonts.albertSans(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelMedium
                                                              .fontStyle,
                                                    ),
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelMedium
                                                            .fontStyle,
                                                  ),
                                            ),
                                          ].divide(SizedBox(height: 2.0)),
                                        ),
                                      ),
                                      FFButtonWidget(
                                        onPressed: () async {
                                          context.pushNamed(
                                            StartedWidget.routeName,
                                            queryParameters: {
                                              'isFirstStep': serializeParam(
                                                false,
                                                ParamType.bool,
                                              ),
                                            }.withoutNulls,
                                          );
                                        },
                                        text: 'Login',
                                        options: FFButtonOptions(
                                          height: 40.0,
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  20.0, 0.0, 20.0, 0.0),
                                          iconPadding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 0.0, 0.0, 0.0),
                                          color: FlutterFlowTheme.of(context)
                                              .primary,
                                          textStyle: FlutterFlowTheme.of(
                                                  context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.albertSans(
                                                  fontWeight: FontWeight.w600,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .info,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w600,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                              ),
                                          elevation: 0.0,
                                          borderRadius:
                                              BorderRadius.circular(50.0),
                                        ),
                                        showLoadingIndicator: false,
                                      ),
                                    ].divide(SizedBox(width: 12.0)),
                                  ),
                                ),
                              ),
                            );
                          }
                        },
                      ),
                      Stack(
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(24.0),
                              child: Container(
                                width: double.infinity,
                                height: 80.0,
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
                                  borderRadius: BorderRadius.circular(24.0),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: Container(
                              width: double.infinity,
                              height: 80.0,
                              child: custom_widgets.RippleBuilderWidget(
                                width: double.infinity,
                                height: 80.0,
                                backgroundColor: Colors.transparent,
                                hoverColor:
                                    FlutterFlowTheme.of(context).rippleHover,
                                rippleColor:
                                    FlutterFlowTheme.of(context).ripple,
                                radiusTopLeft: 24.0,
                                radiusTopRight: 24.0,
                                radiusBottomLeft: 24.0,
                                radiusBottomRight: 24.0,
                                action: () async {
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
                                builder: () => ProfileProButtonWidget(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'General',
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                            ),
                            ListView(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 24.0,
                                    radiusTopRight: 24.0,
                                    radiusBottomLeft: 8.0,
                                    radiusBottomRight: 8.0,
                                    action: () async {
                                      context
                                          .pushNamed(LocationWidget.routeName);
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'Location',
                                      borderRadius: ButtonRadius.First,
                                      icon: Icon(
                                        FFIcons.kmapPinFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: FFAppState().Location.code,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 8.0,
                                    radiusTopRight: 8.0,
                                    radiusBottomLeft: 8.0,
                                    radiusBottomRight: 8.0,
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
                                              child: TemperatureWidget(),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'Temperature Unit',
                                      borderRadius: ButtonRadius.Simple,
                                      icon: Icon(
                                        FFIcons.kthermometerSimpleFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: valueOrDefault<String>(
                                        FFAppState().Temperature ==
                                                TemperatureUnits.metric
                                            ? '°C'
                                            : '°F',
                                        ' °C',
                                      ),
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 8.0,
                                    radiusTopRight: 8.0,
                                    radiusBottomLeft: 24.0,
                                    radiusBottomRight: 24.0,
                                    action: () async {
                                      context.pushNamed(
                                          AppSettingsWidget.routeName);
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'App Settings',
                                      borderRadius: ButtonRadius.Last,
                                      icon: Icon(
                                        FFIcons.kgearSixFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: ' ',
                                    ),
                                  ),
                                ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 0.0, 16.0, 0.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Other',
                              style: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                            ),
                            ListView(
                              padding: EdgeInsets.zero,
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              children: [
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 24.0,
                                    radiusTopRight: 24.0,
                                    radiusBottomLeft: 8.0,
                                    radiusBottomRight: 8.0,
                                    action: () async {
                                      context.pushNamed(
                                          PrivacyPolicyWidget.routeName);
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'Privacy policy',
                                      borderRadius: ButtonRadius.First,
                                      icon: Icon(
                                        FFIcons.kfileTextFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: ' ',
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 8.0,
                                    radiusTopRight: 8.0,
                                    radiusBottomLeft: 8.0,
                                    radiusBottomRight: 8.0,
                                    action: () async {
                                      context
                                          .pushNamed(TermsUseWidget.routeName);
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'Terms of use',
                                      borderRadius: ButtonRadius.Simple,
                                      icon: Icon(
                                        FFIcons.kfileTextFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: ' ',
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 8.0,
                                    radiusTopRight: 8.0,
                                    radiusBottomLeft: 8.0,
                                    radiusBottomRight: 8.0,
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
                                              child: FeedbackWidget(),
                                            ),
                                          );
                                        },
                                      ).then((value) => safeSetState(() {}));
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'Send feedback',
                                      borderRadius: ButtonRadius.Simple,
                                      icon: Icon(
                                        FFIcons.kchatTextFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: ' ',
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 8.0,
                                    radiusTopRight: 8.0,
                                    radiusBottomLeft: 8.0,
                                    radiusBottomRight: 8.0,
                                    action: () async {
                                      context
                                          .pushNamed(SupportWidget.routeName);
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'Contact support',
                                      borderRadius: ButtonRadius.Simple,
                                      icon: Icon(
                                        FFIcons.kheadphonesFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: ' ',
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  height: 60.0,
                                  child: custom_widgets.RippleBuilderWidget(
                                    width: double.infinity,
                                    height: 60.0,
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).accent1,
                                    hoverColor: FlutterFlowTheme.of(context)
                                        .rippleHover,
                                    rippleColor:
                                        FlutterFlowTheme.of(context).ripple,
                                    radiusTopLeft: 8.0,
                                    radiusTopRight: 8.0,
                                    radiusBottomLeft: loggedIn ? 8.0 : 24.0,
                                    radiusBottomRight: loggedIn ? 8.0 : 24.0,
                                    action: () async {
                                      await actions.requestAppReview();
                                    },
                                    builder: () => ProfileButtonIconWidget(
                                      title: 'Rate the app',
                                      borderRadius: loggedIn
                                          ? ButtonRadius.Simple
                                          : ButtonRadius.Last,
                                      icon: Icon(
                                        FFIcons.kstarFill,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        size: 24.0,
                                      ),
                                      subtitle: ' ',
                                    ),
                                  ),
                                ),
                                if (loggedIn)
                                  Container(
                                    width: double.infinity,
                                    height: 60.0,
                                    child: custom_widgets.RippleBuilderWidget(
                                      width: double.infinity,
                                      height: 60.0,
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).accent1,
                                      hoverColor: FlutterFlowTheme.of(context)
                                          .rippleHover,
                                      rippleColor:
                                          FlutterFlowTheme.of(context).ripple,
                                      radiusTopLeft: 8.0,
                                      radiusTopRight: 8.0,
                                      radiusBottomLeft: 24.0,
                                      radiusBottomRight: 24.0,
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
                                                FocusScope.of(context)
                                                    .unfocus();
                                                FocusManager
                                                    .instance.primaryFocus
                                                    ?.unfocus();
                                              },
                                              child: Padding(
                                                padding:
                                                    MediaQuery.viewInsetsOf(
                                                        context),
                                                child: LogoutWidget(),
                                              ),
                                            );
                                          },
                                        ).then((value) => safeSetState(() {}));
                                      },
                                      builder: () => ProfileButtonIconWidget(
                                        title: 'Logout',
                                        borderRadius: ButtonRadius.Last,
                                        icon: Icon(
                                          FFIcons.ksignOutBold,
                                          color: FlutterFlowTheme.of(context)
                                              .error,
                                          size: 24.0,
                                        ),
                                        color:
                                            FlutterFlowTheme.of(context).error,
                                        subtitle: ' ',
                                      ),
                                    ),
                                  ),
                              ].divide(SizedBox(height: 4.0)),
                            ),
                          ].divide(SizedBox(height: 8.0)),
                        ),
                      ),
                      Text(
                        'Plantis - App Version v1.0.0',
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
                                ),
                      ),
                      SafeArea(
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(0.0),
                          ),
                        ),
                      ),
                    ]
                        .divide(SizedBox(height: 12.0))
                        .addToStart(SizedBox(height: 12.0))
                        .addToEnd(SizedBox(height: isiOS ? 80.0 : 88.0)),
                  ),
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: wrapWithModel(
                model: _model.navigationModel,
                updateCallback: () => safeSetState(() {}),
                child: NavigationWidget(
                  page: Navigation.Profile,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
