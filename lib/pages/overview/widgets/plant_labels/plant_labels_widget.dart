import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'plant_labels_model.dart';
export 'plant_labels_model.dart';

class PlantLabelsWidget extends StatefulWidget {
  const PlantLabelsWidget({
    super.key,
    required this.labels,
  });

  final List<String>? labels;

  @override
  State<PlantLabelsWidget> createState() => _PlantLabelsWidgetState();
}

class _PlantLabelsWidgetState extends State<PlantLabelsWidget> {
  late PlantLabelsModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PlantLabelsModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 12.0),
      child: Builder(
        builder: (context) {
          final labels = widget.labels!.toList();

          return SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: List.generate(labels.length, (labelsIndex) {
                final labelsItem = labels[labelsIndex];
                return Container(
                  height: 36.0,
                  decoration: BoxDecoration(
                    color: labelsIndex == 0
                        ? FlutterFlowTheme.of(context).errorContainer
                        : FlutterFlowTheme.of(context).accent3,
                    borderRadius: BorderRadius.circular(50.0),
                  ),
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                    child: Text(
                      labelsItem,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            font: GoogleFonts.albertSans(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                            color: labelsIndex == 0
                                ? FlutterFlowTheme.of(context).error
                                : FlutterFlowTheme.of(context).textShade,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                );
              })
                  .divide(SizedBox(width: 12.0))
                  .addToStart(SizedBox(width: 16.0))
                  .addToEnd(SizedBox(width: 16.0)),
            ),
          );
        },
      ),
    );
  }
}
