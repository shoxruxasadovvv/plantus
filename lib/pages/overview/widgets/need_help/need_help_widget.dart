import '/auth/supabase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'need_help_model.dart';
export 'need_help_model.dart';

class NeedHelpWidget extends StatefulWidget {
  const NeedHelpWidget({super.key});

  @override
  State<NeedHelpWidget> createState() => _NeedHelpWidgetState();
}

class _NeedHelpWidgetState extends State<NeedHelpWidget> {
  late NeedHelpModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NeedHelpModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          var _shouldSetState = false;
          if (!loggedIn) {
            context.pushNamed(SigninWidget.routeName);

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
          if (!(_model.chat != null && (_model.chat)!.isNotEmpty)) {
            _model.newChat = await AiTable().insert({
              'user': currentUserUid,
              'messages': functions.firstNewMessage(MessagesStruct(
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
        child: Container(
          width: double.infinity,
          height: 84.0,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).primaryBackground,
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Icon(
                FFIcons.ksparkleFill,
                color: FlutterFlowTheme.of(context).primary,
                size: 40.0,
              ),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Need more help?',
                      style: FlutterFlowTheme.of(context).titleLarge.override(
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
                    Text(
                      'Ask from Herbely AI assistant ',
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            font: GoogleFonts.albertSans(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelMedium
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelMedium
                                .fontStyle,
                          ),
                    ),
                  ].divide(SizedBox(height: 4.0)),
                ),
              ),
              Icon(
                FFIcons.kcaretRightBold,
                color: FlutterFlowTheme.of(context).secondaryText,
                size: 20.0,
              ),
            ]
                .divide(SizedBox(width: 12.0))
                .addToStart(SizedBox(width: 16.0))
                .addToEnd(SizedBox(width: 16.0)),
          ),
        ),
      ),
    );
  }
}
