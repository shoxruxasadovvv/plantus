// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter/cupertino.dart';

/// Time Picker Custom Widget
class TimePickerWidget extends StatefulWidget {
  final double width;
  final double height;
  final Function(DateTime time) onTimeSelected;
  final DateTime? initialTime;
  final Color textColor;

  const TimePickerWidget(
      {Key? key,
      required this.width,
      required this.height,
      required this.onTimeSelected,
      this.initialTime,
      required this.textColor})
      : super(key: key);

  @override
  State<TimePickerWidget> createState() => _TimePickerWidgetState();
}

class _TimePickerWidgetState extends State<TimePickerWidget> {
  late FixedExtentScrollController _hourController;
  late FixedExtentScrollController _minuteController;

  int selectedHour = 0;
  int selectedMinute = 0;

  @override
  void initState() {
    super.initState();

    if (widget.initialTime != null) {
      selectedHour = widget.initialTime!.hour;
      selectedMinute = widget.initialTime!.minute;
    }

    _hourController = FixedExtentScrollController(
      initialItem: selectedHour,
    );

    _minuteController = FixedExtentScrollController(
      initialItem: selectedMinute,
    );
  }

  @override
  void dispose() {
    _hourController.dispose();
    _minuteController.dispose();
    super.dispose();
  }

  void _updateTime() {
    final now = DateTime.now();
    final selectedDateTime = DateTime(
      now.year,
      now.month,
      now.day,
      selectedHour,
      selectedMinute,
    );
    widget.onTimeSelected(selectedDateTime);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Stack(
        children: [
          // Selection overlay background - YAXLIT BITTA QATOR
          Center(
            child: Container(
              height: 56,
              margin: EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Color(0xFFF5F5F6),
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          // Pickers (on top of overlay)
          Row(
            children: [
              // Hour picker (00-23)
              Expanded(
                flex: 2,
                child: CupertinoPicker(
                  scrollController: _hourController,
                  itemExtent: 50,
                  selectionOverlay: SizedBox.shrink(),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      selectedHour = index;
                    });
                    _updateTime();
                  },
                  backgroundColor: Colors.transparent,
                  children: List.generate(24, (index) {
                    return Center(
                      child: Text(
                        index.toString().padLeft(2, '0'),
                        style: TextStyle(
                          fontFamily: 'Albert Sans',
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: widget.textColor,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Colon separator
              Container(
                width: 40,
                alignment: Alignment.center,
                child: Text(
                  ':',
                  style: TextStyle(
                    fontFamily: 'Albert Sans',
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: widget.textColor,
                  ),
                ),
              ),

              // Minute picker (00-59)
              Expanded(
                flex: 2,
                child: CupertinoPicker(
                  scrollController: _minuteController,
                  itemExtent: 50,
                  selectionOverlay: SizedBox.shrink(),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      selectedMinute = index;
                    });
                    _updateTime();
                  },
                  backgroundColor: Colors.transparent,
                  children: List.generate(60, (index) {
                    return Center(
                      child: Text(
                        index.toString().padLeft(2, '0'),
                        style: TextStyle(
                          fontFamily: 'Albert Sans',
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          color: widget.textColor,
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
