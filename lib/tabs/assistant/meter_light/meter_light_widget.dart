import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'package:flutter/material.dart';
import 'meter_light_model.dart';
export 'meter_light_model.dart';

class MeterLightWidget extends StatefulWidget {
  const MeterLightWidget({super.key});

  @override
  State<MeterLightWidget> createState() => _MeterLightWidgetState();
}

class _MeterLightWidgetState extends State<MeterLightWidget> {
  late MeterLightModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MeterLightModel());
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
            child: custom_widgets.LightMeterWidget(
              width: double.infinity,
              height: MediaQuery.sizeOf(context).height * 0.945,
              onLightChange: (luxValue) async {},
            ),
          ),
        ),
      ),
    );
  }
}
