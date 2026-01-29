import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'loading_image_garden3_model.dart';
export 'loading_image_garden3_model.dart';

class LoadingImageGarden3Widget extends StatefulWidget {
  const LoadingImageGarden3Widget({super.key});

  @override
  State<LoadingImageGarden3Widget> createState() =>
      _LoadingImageGarden3WidgetState();
}

class _LoadingImageGarden3WidgetState extends State<LoadingImageGarden3Widget> {
  late LoadingImageGarden3Model _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoadingImageGarden3Model());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 52.0,
      height: 52.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).accent2,
        borderRadius: BorderRadius.circular(12.0),
      ),
      alignment: AlignmentDirectional(0.0, 0.0),
      child: Opacity(
        opacity: 0.3,
        child: Icon(
          FFIcons.kplantFill,
          color: FlutterFlowTheme.of(context).secondaryText,
          size: 20.0,
        ),
      ),
    );
  }
}
