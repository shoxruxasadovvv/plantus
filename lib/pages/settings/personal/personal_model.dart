import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'personal_widget.dart' show PersonalWidget;
import 'package:flutter/material.dart';

class PersonalModel extends FlutterFlowModel<PersonalWidget> {
  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadedImageUserLocal = false;
  FFUploadedFile uploadedLocalFile_uploadedImageUserLocal =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // State field(s) for Name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for Email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  bool isDataUploading_uploadedImageUser = false;
  FFUploadedFile uploadedLocalFile_uploadedImageUser =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadedImageUser = '';

  // Stores action output result for [Backend Call - Update Row(s)] action in Button widget.
  List<UsersRow>? outputUser;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    emailFocusNode?.dispose();
    emailTextController?.dispose();
  }
}
