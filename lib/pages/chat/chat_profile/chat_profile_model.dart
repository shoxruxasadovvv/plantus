import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'chat_profile_widget.dart' show ChatProfileWidget;
import 'package:flutter/material.dart';

class ChatProfileModel extends FlutterFlowModel<ChatProfileWidget> {
  ///  Local state fields for this page.

  FFUploadedFile? image;

  bool loading = false;

  MessagesStruct? savedMessage;
  void updateSavedMessageStruct(Function(MessagesStruct) updateFn) {
    updateFn(savedMessage ??= MessagesStruct());
  }

  FFUploadedFile? savedImage;

  bool sendMessage = true;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
