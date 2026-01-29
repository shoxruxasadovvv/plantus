import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'loading_image_garden2_model.dart';
export 'loading_image_garden2_model.dart';

class LoadingImageGarden2Widget extends StatefulWidget {
  const LoadingImageGarden2Widget({super.key});

  @override
  State<LoadingImageGarden2Widget> createState() =>
      _LoadingImageGarden2WidgetState();
}

class _LoadingImageGarden2WidgetState extends State<LoadingImageGarden2Widget> {
  late LoadingImageGarden2Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoadingImageGarden2Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62.0,
      height: 62.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).accent3,
        borderRadius: BorderRadius.circular(12.0),
      ),
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Opacity(
        opacity: 0.4,
        child: Icon(
          FFIcons.kplantFill,
          color: FlutterFlowTheme.of(context).secondaryText,
          size: 22.0,
        ),
      ),
    );
  }
}
