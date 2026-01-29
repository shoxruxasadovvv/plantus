import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'loading_image_garden1_model.dart';
export 'loading_image_garden1_model.dart';

class LoadingImageGarden1Widget extends StatefulWidget {
  const LoadingImageGarden1Widget({
    super.key,
    required this.loading,
  });

  final bool? loading;

  @override
  State<LoadingImageGarden1Widget> createState() =>
      _LoadingImageGarden1WidgetState();
}

class _LoadingImageGarden1WidgetState extends State<LoadingImageGarden1Widget>
    with TickerProviderStateMixin {
  late LoadingImageGarden1Model _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoadingImageGarden1Model());

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            color: valueOrDefault<Color>(
              widget.loading!
                  ? FlutterFlowTheme.of(context).ripple
                  : Colors.transparent,
              Colors.transparent,
            ),
            angle: 0.524,
          ),
        ],
      ),
    });
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12.0),
      child: Container(
        width: 72.0,
        height: 72.0,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).accent4,
          borderRadius: BorderRadius.circular(12.0),
        ),
        alignment: AlignmentDirectional(0.0, 0.0),
        child: Opacity(
          opacity: 0.5,
          child: Icon(
            FFIcons.kplantFill,
            color: FlutterFlowTheme.of(context).secondaryText,
            size: 24.0,
          ),
        ),
      ),
    ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation']!);
  }
}
