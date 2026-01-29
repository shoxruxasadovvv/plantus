import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'loading_query_garden_item_model.dart';
export 'loading_query_garden_item_model.dart';

class LoadingQueryGardenItemWidget extends StatefulWidget {
  const LoadingQueryGardenItemWidget({super.key});

  @override
  State<LoadingQueryGardenItemWidget> createState() =>
      _LoadingQueryGardenItemWidgetState();
}

class _LoadingQueryGardenItemWidgetState
    extends State<LoadingQueryGardenItemWidget> with TickerProviderStateMixin {
  late LoadingQueryGardenItemModel _model;

  final animationsMap = <String, AnimationInfo>{};

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => LoadingQueryGardenItemModel());

    animationsMap.addAll({
      'containerOnPageLoadAnimation': AnimationInfo(
        loop: true,
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          ShimmerEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 600.0.ms,
            color: FlutterFlowTheme.of(context).shimmer,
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
    return Container(
      width: double.infinity,
      height: 98.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).accent3,
        borderRadius: BorderRadius.circular(20.0),
      ),
    ).animateOnPageLoad(animationsMap['containerOnPageLoadAnimation']!);
  }
}
