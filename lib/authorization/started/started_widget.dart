import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/widgets/button_started/button_started_widget.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'started_model.dart';
export 'started_model.dart';

class StartedWidget extends StatefulWidget {
  const StartedWidget({
    super.key,
    required this.isFirstStep,
  });

  final bool? isFirstStep;

  static String routeName = 'Started';
  static String routePath = '/started';

  @override
  State<StartedWidget> createState() => _StartedWidgetState();
}

class _StartedWidgetState extends State<StartedWidget> {
  late StartedModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => StartedModel());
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
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: Visibility(
            visible: !widget.isFirstStep!,
            child: Align(
              alignment: AlignmentDirectional(0.0, 0.0),
              child: FlutterFlowIconButton(
                borderRadius: 50.0,
                buttonSize: 44.0,
                icon: Icon(
                  FFIcons.karrowLeftBold,
                  color: FlutterFlowTheme.of(context).primaryText,
                  size: 24.0,
                ),
                onPressed: () async {
                  context.safePop();
                },
              ),
            ),
          ),
          actions: [
            Visibility(
              visible: widget.isFirstStep ?? true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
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
                          true,
                          ParamType.bool,
                        ),
                      }.withoutNulls,
                    );

                    FFAppState().isFirstStep = false;
                    safeSetState(() {});
                  },
                  child: Container(
                    width: 57.0,
                    height: 24.0,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Skip',
                          style:
                              FlutterFlowTheme.of(context).titleSmall.override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                        ),
                        Icon(
                          FFIcons.karrowRightBold,
                          color: FlutterFlowTheme.of(context).primary,
                          size: 20.0,
                        ),
                      ].divide(SizedBox(width: 4.0)),
                    ),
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
                color: FlutterFlowTheme.of(context).primaryBackground,
              ),
            ),
          ),
          centerTitle: true,
          elevation: 0.0,
        ),
        body: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(0.0),
                        child: Image.asset(
                          'assets/images/Icon.png',
                          height: 48.0,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 0.0, 0.0),
                        child: Text(
                          'Sign Up',
                          style: FlutterFlowTheme.of(context)
                              .headlineLarge
                              .override(
                                font: GoogleFonts.albertSans(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineLarge
                                      .fontStyle,
                                ),
                                fontSize: 30.0,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .headlineLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .headlineLarge
                                    .fontStyle,
                              ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 12.0, 16.0, 0.0),
                        child: Text(
                          'To continue using our app, please login to your account',
                          textAlign: TextAlign.center,
                          style:
                              FlutterFlowTheme.of(context).labelLarge.override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w500,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelLarge
                                        .fontStyle,
                                  ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: ListView(
                      padding: EdgeInsets.zero,
                      primary: false,
                      shrinkWrap: true,
                      scrollDirection: Axis.vertical,
                      children: [
                        Container(
                          width: double.infinity,
                          height: 56.0,
                          child: custom_widgets.RippleBuilderWidget(
                            width: double.infinity,
                            height: 56.0,
                            backgroundColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            hoverColor:
                                FlutterFlowTheme.of(context).rippleHover,
                            rippleColor: FlutterFlowTheme.of(context).ripple,
                            radiusTopLeft: 12.0,
                            radiusTopRight: 12.0,
                            radiusBottomLeft: 12.0,
                            radiusBottomRight: 12.0,
                            action: () async {
                              context.pushNamed(SignupWidget.routeName);
                            },
                            builder: () => ButtonStartedWidget(
                              icon: Icon(
                                FFIcons.kenvelopeSimpleBold,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 24.0,
                              ),
                              text: 'Continue with Email',
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: 56.0,
                          child: custom_widgets.RippleBuilderWidget(
                            width: double.infinity,
                            height: 56.0,
                            backgroundColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            hoverColor:
                                FlutterFlowTheme.of(context).rippleHover,
                            rippleColor: FlutterFlowTheme.of(context).ripple,
                            radiusTopLeft: 12.0,
                            radiusTopRight: 12.0,
                            radiusBottomLeft: 12.0,
                            radiusBottomRight: 12.0,
                            action: () async {
                              GoRouter.of(context).prepareAuthEvent();
                              final user =
                                  await authManager.signInWithGoogle(context);
                              if (user == null) {
                                return;
                              }
                              _model.hasUserGoggleStarted =
                                  await UsersTable().queryRows(
                                queryFn: (q) => q.eqOrNull(
                                  'id',
                                  currentUserUid,
                                ),
                              );
                              if (_model.hasUserGoggleStarted != null &&
                                  (_model.hasUserGoggleStarted)!.isNotEmpty) {
                                FFAppState().updateUserCollectionStruct(
                                  (e) => e
                                    ..id = currentUserUid
                                    ..email = currentUserEmail
                                    ..name = _model
                                        .hasUserGoggleStarted?.firstOrNull?.name
                                    ..image = _model.hasUserGoggleStarted
                                        ?.firstOrNull?.image,
                                );
                                safeSetState(() {});
                              } else {
                                await UsersTable().insert({
                                  'email': currentUserEmail,
                                  'id': currentUserUid,
                                  'created_at': supaSerialize<DateTime>(
                                      getCurrentTimestamp),
                                  'name': 'James',
                                  'image': null,
                                });
                                await GroupsTable().insert({
                                  'name': 'General',
                                  'user': currentUserUid,
                                  'deletemode': false,
                                });
                                FFAppState().updateUserCollectionStruct(
                                  (e) => e
                                    ..id = currentUserUid
                                    ..email = currentUserEmail
                                    ..name = 'James'
                                    ..image = null,
                                );
                                safeSetState(() {});
                              }

                              context.goNamedAuth(
                                  HomeWidget.routeName, context.mounted);

                              safeSetState(() {});
                            },
                            builder: () => ButtonStartedWidget(
                              icon: FaIcon(
                                FontAwesomeIcons.google,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 22.0,
                              ),
                              text: 'Continue with Google',
                            ),
                          ),
                        ),
                        Container(
                          width: double.infinity,
                          height: 56.0,
                          child: custom_widgets.RippleBuilderWidget(
                            width: double.infinity,
                            height: 56.0,
                            backgroundColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            hoverColor:
                                FlutterFlowTheme.of(context).rippleHover,
                            rippleColor: FlutterFlowTheme.of(context).ripple,
                            radiusTopLeft: 12.0,
                            radiusTopRight: 12.0,
                            radiusBottomLeft: 12.0,
                            radiusBottomRight: 12.0,
                            action: () async {
                              GoRouter.of(context).prepareAuthEvent();
                              final user =
                                  await authManager.signInWithApple(context);
                              if (user == null) {
                                return;
                              }
                              _model.hasUserAppleStarted =
                                  await UsersTable().queryRows(
                                queryFn: (q) => q.eqOrNull(
                                  'id',
                                  currentUserUid,
                                ),
                              );
                              if (_model.hasUserAppleStarted != null &&
                                  (_model.hasUserAppleStarted)!.isNotEmpty) {
                                FFAppState().updateUserCollectionStruct(
                                  (e) => e
                                    ..id = currentUserUid
                                    ..email = currentUserEmail
                                    ..name = _model
                                        .hasUserAppleStarted?.firstOrNull?.name
                                    ..image = _model.hasUserAppleStarted
                                        ?.firstOrNull?.image,
                                );
                                safeSetState(() {});
                              } else {
                                await UsersTable().insert({
                                  'email': currentUserEmail,
                                  'id': currentUserUid,
                                  'created_at': supaSerialize<DateTime>(
                                      getCurrentTimestamp),
                                  'name': 'James',
                                  'image': null,
                                });
                                await GroupsTable().insert({
                                  'name': 'General',
                                  'user': currentUserUid,
                                  'deletemode': false,
                                });
                                FFAppState().updateUserCollectionStruct(
                                  (e) => e
                                    ..id = currentUserUid
                                    ..email = currentUserEmail
                                    ..name = 'James'
                                    ..image = null,
                                );
                                safeSetState(() {});
                              }

                              context.goNamedAuth(
                                  HomeWidget.routeName, context.mounted);

                              safeSetState(() {});
                            },
                            builder: () => ButtonStartedWidget(
                              icon: FaIcon(
                                FontAwesomeIcons.apple,
                                color: FlutterFlowTheme.of(context).primaryText,
                                size: 24.0,
                              ),
                              text: 'Continue with Apple',
                            ),
                          ),
                        ),
                        RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: 'Already have an account? ',
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text: 'Log In',
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      font: GoogleFonts.albertSans(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .fontStyle,
                                    ),
                                mouseCursor: SystemMouseCursors.click,
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    context.pushNamed(SigninWidget.routeName);
                                  },
                              )
                            ],
                            style: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.albertSans(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                  lineHeight: 1.4,
                                ),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ].divide(SizedBox(height: 16.0)),
                    ),
                  ),
                ].divide(SizedBox(height: 16.0)),
              ),
            ),
            SafeArea(
              child: Container(
                decoration: BoxDecoration(),
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(
                      16.0,
                      0.0,
                      16.0,
                      valueOrDefault<double>(
                        isiOS ? 0.0 : 16.0,
                        0.0,
                      )),
                  child: RichText(
                    textScaler: MediaQuery.of(context).textScaler,
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'By continuing, you agree to our ',
                          style: TextStyle(),
                        ),
                        TextSpan(
                          text: 'Terms of Service',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                    decoration: TextDecoration.underline,
                                    lineHeight: 1.4,
                                  ),
                          mouseCursor: SystemMouseCursors.click,
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              context.pushNamed(TermsUseWidget.routeName);
                            },
                        ),
                        TextSpan(
                          text: ' and ',
                          style: TextStyle(),
                        ),
                        TextSpan(
                          text: 'Privacy Policy',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.albertSans(
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.normal,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                    decoration: TextDecoration.underline,
                                    lineHeight: 1.4,
                                  ),
                          mouseCursor: SystemMouseCursors.click,
                          recognizer: TapGestureRecognizer()
                            ..onTap = () async {
                              context.pushNamed(PrivacyPolicyWidget.routeName);
                            },
                        )
                      ],
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.albertSans(
                              fontWeight: FontWeight.normal,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.normal,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                            lineHeight: 1.4,
                          ),
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
