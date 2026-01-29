import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chat_widget.dart' show ChatWidget;
import 'package:flutter/material.dart';

class ChatModel extends FlutterFlowModel<ChatWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? image;

  bool loading = false;

  MessagesStruct? savedMessage;
  void updateSavedMessageStruct(Function(MessagesStruct) updateFn) {
    updateFn(savedMessage ??= MessagesStruct());
  }

  FFUploadedFile? savedImage;

  bool sendMessage = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Typing widget.
  FocusNode? typingFocusNode;
  TextEditingController? typingTextController;
  String? Function(BuildContext, String?)? typingTextControllerValidator;
  bool isDataUploading_uploadedImageChat = false;
  FFUploadedFile uploadedLocalFile_uploadedImageChat =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedImageChat = '';

  // Stores action output result for [Backend Call - Update Row(s)] action in IconButton widget.
  List<AiRow>? newMessage;
  // Stores action output result for [Custom Action - chatAssistant] action in IconButton widget.
  MessagesStruct? aiSolve;
  // Stores action output result for [Backend Call - Update Row(s)] action in IconButton widget.
  List<AiRow>? newAiMessage;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    typingFocusNode?.dispose();
    typingTextController?.dispose();
  }
}
