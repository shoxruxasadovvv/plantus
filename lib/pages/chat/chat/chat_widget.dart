import '/auth/supabase_auth/auth_util.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_expanded_image_view.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/upload_data.dart';
import '/pages/chat/chat_widget/chat_widget_widget.dart';
import '/tabs/assistant/chat_media/chat_media_widget.dart';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'chat_model.dart';
export 'chat_model.dart';

class ChatWidget extends StatefulWidget {
  const ChatWidget({super.key});

  static String routeName = 'Chat';
  static String routePath = '/chat';

  @override
  State<ChatWidget> createState() => _ChatWidgetState();
}

class _ChatWidgetState extends State<ChatWidget> {
  late ChatModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await actions.scrollToEnd(
        context,
      );
    });

    _model.typingTextController ??= TextEditingController();
    _model.typingFocusNode ??= FocusNode();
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
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: Align(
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
          title: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Text(
                'Mr. Oliver',
                style: FlutterFlowTheme.of(context).titleMedium.override(
                      font: GoogleFonts.albertSans(
                        fontWeight: FontWeight.w600,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleMedium.fontStyle,
                      ),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 3.0, 0.0, 0.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Always Online',
                      style: FlutterFlowTheme.of(context).labelSmall.override(
                            font: GoogleFonts.albertSans(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .fontStyle,
                            ),
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .labelSmall
                                .fontStyle,
                            lineHeight: 1.0,
                          ),
                    ),
                    Container(
                      width: 6.0,
                      height: 6.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).primary,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ]
                      .divide(SizedBox(width: 8.0))
                      .addToStart(SizedBox(width: 8.0)),
                ),
              ),
            ],
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 16.0, 0.0),
              child: InkWell(
                splashColor: Colors.transparent,
                focusColor: Colors.transparent,
                hoverColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () async {
                  context.pushNamed(ChatProfileWidget.routeName);
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50.0),
                  child: Image.asset(
                    'assets/images/Oliver.png',
                    width: 40.0,
                    height: 40.0,
                    fit: BoxFit.cover,
                    alignment: Alignment(0.0, -1.0),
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
              child: Align(
                alignment: AlignmentDirectional(0.0, 1.0),
                child: Container(
                  width: double.infinity,
                  height: 0.5,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).border,
                  ),
                ),
              ),
            ),
          ),
          centerTitle: true,
        ),
        body: FutureBuilder<List<AiRow>>(
          future: AiTable().querySingleRow(
            queryFn: (q) => q.eqOrNull(
              'user',
              currentUserUid,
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
            List<AiRow> containerAiRowList = snapshot.data!;

            final containerAiRow =
                containerAiRowList.isNotEmpty ? containerAiRowList.first : null;

            return Container(
              width: double.infinity,
              height: double.infinity,
              decoration: BoxDecoration(),
              child: Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    child: custom_widgets.AutoScrollWidget(
                      width: double.infinity,
                      height: double.infinity,
                      endSpacing: _model.image != null &&
                              (_model.image?.bytes?.isNotEmpty ?? false)
                          ? 235.0
                          : (isiOS ? 120.0 : 105.0),
                      child: () => ChatWidgetWidget(
                        loading: _model.loading,
                        messages: containerAiRow!.messages,
                      ),
                    ),
                  ),
                  Align(
                    alignment: AlignmentDirectional(0.0, 1.0),
                    child: Padding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                          16.0,
                          0.0,
                          16.0,
                          valueOrDefault<double>(
                            isiOS ? 5.0 : 16.0,
                            0.0,
                          )),
                      child: SafeArea(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32.0),
                          child: Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).accent1,
                              borderRadius: BorderRadius.circular(32.0),
                              border: Border.all(
                                color: FlutterFlowTheme.of(context).border,
                                width: 2.0,
                              ),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (_model.image != null &&
                                    (_model.image?.bytes?.isNotEmpty ?? false))
                                  Stack(
                                    alignment: AlignmentDirectional(1.0, -1.0),
                                    children: [
                                      Padding(
                                        padding: EdgeInsetsDirectional.fromSTEB(
                                            10.0, 10.0, 0.0, 5.0),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          focusColor: Colors.transparent,
                                          hoverColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () async {
                                            await Navigator.push(
                                              context,
                                              PageTransition(
                                                type: PageTransitionType.fade,
                                                child:
                                                    FlutterFlowExpandedImageView(
                                                  image: Image.memory(
                                                    _model.image?.bytes ??
                                                        Uint8List.fromList([]),
                                                    fit: BoxFit.contain,
                                                  ),
                                                  allowRotation: false,
                                                  tag: 'imageTag2',
                                                  useHeroAnimation: true,
                                                ),
                                              ),
                                            );
                                          },
                                          child: Hero(
                                            tag: 'imageTag2',
                                            transitionOnUserGestures: true,
                                            child: ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(20.0),
                                              child: Image.memory(
                                                _model.image?.bytes ??
                                                    Uint8List.fromList([]),
                                                width: 100.0,
                                                height: 100.0,
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          _model.image = null;
                                          safeSetState(() {});
                                        },
                                        child: Transform.translate(
                                          offset: Offset(8.0, 4.0),
                                          child: Container(
                                            width: 20.0,
                                            height: 20.0,
                                            decoration: BoxDecoration(
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryBackground,
                                              borderRadius:
                                                  BorderRadius.circular(50.0),
                                              border: Border.all(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .accent3,
                                                width: 1.0,
                                              ),
                                            ),
                                            child: Icon(
                                              FFIcons.kxBold,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              size: 12.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                Stack(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  children: [
                                    Align(
                                      alignment: AlignmentDirectional(0.0, 0.0),
                                      child: Container(
                                        width: double.infinity,
                                        child: TextFormField(
                                          controller:
                                              _model.typingTextController,
                                          focusNode: _model.typingFocusNode,
                                          autofocus: false,
                                          enabled: true,
                                          textInputAction: TextInputAction.done,
                                          obscureText: false,
                                          decoration: InputDecoration(
                                            isDense: false,
                                            hintText: 'Message...',
                                            hintStyle: FlutterFlowTheme.of(
                                                    context)
                                                .labelLarge
                                                .override(
                                                  font: GoogleFonts.albertSans(
                                                    fontWeight: FontWeight.w500,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                  ),
                                                  color: FlutterFlowTheme.of(
                                                          context)
                                                      .secondaryText,
                                                  fontSize: 18.0,
                                                  letterSpacing: 0.0,
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                            enabledBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 0.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(50.0),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color: Color(0x00000000),
                                                width: 0.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(50.0),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 0.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(50.0),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                              borderSide: BorderSide(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .error,
                                                width: 0.0,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(50.0),
                                            ),
                                            filled: true,
                                            fillColor: Colors.transparent,
                                            contentPadding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    60.0, 15.0, 52.0, 15.0),
                                          ),
                                          style: FlutterFlowTheme.of(context)
                                              .bodyLarge
                                              .override(
                                                font: GoogleFonts.albertSans(
                                                  fontWeight: FontWeight.w500,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyLarge
                                                          .fontStyle,
                                                ),
                                                color: _model.sendMessage
                                                    ? FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText
                                                    : FlutterFlowTheme.of(
                                                            context)
                                                        .secondaryText,
                                                fontSize: 18.0,
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w500,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyLarge
                                                        .fontStyle,
                                              ),
                                          maxLines: 4,
                                          minLines: 1,
                                          cursorColor:
                                              FlutterFlowTheme.of(context)
                                                  .primaryText,
                                          enableInteractiveSelection: true,
                                          validator: _model
                                              .typingTextControllerValidator
                                              .asValidator(context),
                                        ),
                                      ),
                                    ),
                                    Opacity(
                                      opacity: _model.sendMessage ? 1.0 : 0.5,
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(-1.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  6.0, 6.0, 0.0, 6.0),
                                          child: FlutterFlowIconButton(
                                            borderRadius: 50.0,
                                            borderWidth: 1.0,
                                            buttonSize: 46.0,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .primary,
                                            icon: Icon(
                                              FFIcons.kcameraFill,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .info,
                                              size: 24.0,
                                            ),
                                            onPressed: () async {
                                              if (!_model.sendMessage) {
                                                return;
                                              }
                                              await showModalBottomSheet(
                                                isScrollControlled: true,
                                                backgroundColor:
                                                    Colors.transparent,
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
                                                      padding: MediaQuery
                                                          .viewInsetsOf(
                                                              context),
                                                      child: ChatMediaWidget(
                                                        callback:
                                                            (image) async {
                                                          _model.image = image;
                                                          safeSetState(() {});
                                                        },
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ).then((value) =>
                                                  safeSetState(() {}));
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    Opacity(
                                      opacity: _model.sendMessage ? 1.0 : 0.5,
                                      child: Align(
                                        alignment:
                                            AlignmentDirectional(1.0, 0.0),
                                        child: Padding(
                                          padding:
                                              EdgeInsetsDirectional.fromSTEB(
                                                  0.0, 6.0, 6.0, 6.0),
                                          child: FlutterFlowIconButton(
                                            borderRadius: 50.0,
                                            borderWidth: 1.0,
                                            buttonSize: 46.0,
                                            fillColor:
                                                FlutterFlowTheme.of(context)
                                                    .accent3,
                                            icon: Icon(
                                              FFIcons.kpaperPlaneRightFill,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .textShade,
                                              size: 24.0,
                                            ),
                                            onPressed: () async {
                                              var _shouldSetState = false;
                                              if (!((_model.typingTextController
                                                              .text !=
                                                          '') &&
                                                  _model.sendMessage)) {
                                                if (_shouldSetState)
                                                  safeSetState(() {});
                                                return;
                                              }
                                              _model.sendMessage = false;
                                              _model.savedImage = _model.image;
                                              _model.updateSavedMessageStruct(
                                                (e) => e
                                                  ..message = _model
                                                      .typingTextController.text
                                                  ..whom = MessageType.user
                                                  ..created =
                                                      getCurrentTimestamp
                                                  ..hasPhoto = _model
                                                              .savedImage !=
                                                          null &&
                                                      (_model.savedImage?.bytes
                                                              ?.isNotEmpty ??
                                                          false)
                                                  ..photo = null,
                                              );
                                              safeSetState(() {});
                                              safeSetState(() {
                                                _model.typingTextController
                                                    ?.clear();
                                              });
                                              _model.image = null;
                                              safeSetState(() {});
                                              if (_model.savedImage != null &&
                                                  (_model.savedImage?.bytes
                                                          ?.isNotEmpty ??
                                                      false)) {
                                                {
                                                  safeSetState(() => _model
                                                          .isDataUploading_uploadedImageChat =
                                                      true);
                                                  var selectedUploadedFiles =
                                                      <FFUploadedFile>[];
                                                  var selectedMedia =
                                                      <SelectedFile>[];
                                                  var downloadUrls = <String>[];
                                                  try {
                                                    selectedUploadedFiles =
                                                        _model
                                                                .savedImage!
                                                                .bytes!
                                                                .isNotEmpty
                                                            ? [
                                                                _model
                                                                    .savedImage!
                                                              ]
                                                            : <FFUploadedFile>[];
                                                    selectedMedia =
                                                        selectedFilesFromUploadedFiles(
                                                      selectedUploadedFiles,
                                                      storageFolderPath:
                                                          currentUserUid,
                                                    );
                                                    downloadUrls =
                                                        await uploadSupabaseStorageFiles(
                                                      bucketName: 'chat',
                                                      selectedFiles:
                                                          selectedMedia,
                                                    );
                                                  } finally {
                                                    _model.isDataUploading_uploadedImageChat =
                                                        false;
                                                  }
                                                  if (selectedUploadedFiles
                                                              .length ==
                                                          selectedMedia
                                                              .length &&
                                                      downloadUrls.length ==
                                                          selectedMedia
                                                              .length) {
                                                    safeSetState(() {
                                                      _model.uploadedLocalFile_uploadedImageChat =
                                                          selectedUploadedFiles
                                                              .first;
                                                      _model.uploadedFileUrl_uploadedImageChat =
                                                          downloadUrls.first;
                                                    });
                                                  } else {
                                                    safeSetState(() {});
                                                    return;
                                                  }
                                                }

                                                _model.updateSavedMessageStruct(
                                                  (e) => e
                                                    ..photo = _model
                                                        .uploadedFileUrl_uploadedImageChat,
                                                );
                                                safeSetState(() {});
                                              }
                                              await AiTable().update(
                                                data: {
                                                  'messages':
                                                      functions.newMessage(
                                                          _model.savedMessage!,
                                                          containerAiRow!
                                                              .messages
                                                              .toList()),
                                                },
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'user',
                                                  currentUserUid,
                                                ),
                                              );
                                              _shouldSetState = true;
                                              FFAppState().chatScrollToEnd =
                                                  !(FFAppState()
                                                          .chatScrollToEnd ??
                                                      true);
                                              safeSetState(() {});
                                              await actions.scrollToEnd(
                                                context,
                                              );
                                              safeSetState(() {});
                                              _model.loading = true;
                                              safeSetState(() {});
                                              _model.aiSolve =
                                                  await actions.chatAssistant(
                                                _model.savedMessage!.message,
                                                _model.savedImage,
                                                functions
                                                    .jsonParseMessages(
                                                        containerAiRow.messages
                                                            .toList())
                                                    .toList(),
                                                ' AIzaSyDx7DohCRNpa2mwihFrNfQdzSyY5cN6WrA',
                                              );
                                              _shouldSetState = true;
                                              await Future.delayed(
                                                Duration(
                                                  milliseconds: 1000,
                                                ),
                                              );
                                              await AiTable().update(
                                                data: {
                                                  'messages': functions.newMessage(
                                                      _model.aiSolve!,
                                                      functions
                                                          .newMessage(
                                                              _model
                                                                  .savedMessage!,
                                                              containerAiRow
                                                                  .messages
                                                                  .toList())
                                                          .toList()),
                                                },
                                                matchingRows: (rows) =>
                                                    rows.eqOrNull(
                                                  'user',
                                                  currentUserUid,
                                                ),
                                              );
                                              _shouldSetState = true;
                                              _model.image = null;
                                              _model.loading = false;
                                              _model.savedMessage = null;
                                              _model.savedImage = null;
                                              _model.sendMessage = true;
                                              safeSetState(() {});
                                              await actions.scrollToEnd(
                                                context,
                                              );
                                              if (_shouldSetState)
                                                safeSetState(() {});
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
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
    );
  }
}
