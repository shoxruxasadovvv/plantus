import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'chat_media_model.dart';
export 'chat_media_model.dart';

class ChatMediaWidget extends StatefulWidget {
  const ChatMediaWidget({
    super.key,
    required this.callback,
  });

  final Future Function(FFUploadedFile image)? callback;

  @override
  State<ChatMediaWidget> createState() => _ChatMediaWidgetState();
}

class _ChatMediaWidgetState extends State<ChatMediaWidget> {
  late ChatMediaModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ChatMediaModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          color: Colors.black,
        ),
        child: Align(
          alignment: AlignmentDirectional(0.0, 1.0),
          child: Container(
            width: double.infinity,
            height: MediaQuery.sizeOf(context).height * 0.945,
            child: custom_widgets.ChatsCameraWidget(
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.945,
              closeIcon: Icon(
                FFIcons.kxBold,
                color: FlutterFlowTheme.of(context).info,
                size: 28.0,
              ),
              activeLightIcon: Icon(
                FFIcons.klightningFill,
                color: FlutterFlowTheme.of(context).info,
                size: 28.0,
              ),
              disabledLightIcon: Icon(
                FFIcons.klightningBold,
                color: FlutterFlowTheme.of(context).info,
                size: 28.0,
              ),
              rotateCameraIcon: Icon(
                FFIcons.kcameraRotateBold,
                color: FlutterFlowTheme.of(context).info,
                size: 28.0,
              ),
              onCapture: (uploadedFile) async {
                await widget.callback?.call(
                  uploadedFile,
                );
                Navigator.pop(context);
              },
              onClose: () async {
                Navigator.pop(context);
              },
            ),
          ),
        ),
      ),
    );
  }
}
