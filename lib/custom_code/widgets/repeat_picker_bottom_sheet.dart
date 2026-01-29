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

/// Main Custom Widget
class RepeatPickerBottomSheet extends StatefulWidget {
  final double width;
  final double height;
  final Function(RepeatStruct repeat) onConfirm;
  final RepeatStruct? initialValue;
  final Color textColor;

  const RepeatPickerBottomSheet(
      {Key? key,
      required this.width,
      required this.height,
      required this.onConfirm,
      this.initialValue,
      required this.textColor})
      : super(key: key);

  @override
  State<RepeatPickerBottomSheet> createState() =>
      _RepeatPickerBottomSheetState();
}

class _RepeatPickerBottomSheetState extends State<RepeatPickerBottomSheet> {
  late FixedExtentScrollController _valueController;
  late FixedExtentScrollController _typeController;

  int selectedValue = 1;
  TimeType selectedType = TimeType.day;

  final List<TimeType> types = [
    TimeType.day,
    TimeType.week,
    TimeType.month,
    TimeType.year,
  ];

  final List<String> typeLabels = ['Day', 'Week', 'Month', 'Year'];

  @override
  void initState() {
    super.initState();

    if (widget.initialValue != null) {
      selectedValue = widget.initialValue!.value;
      selectedType = widget.initialValue!.type;
    }

    _valueController = FixedExtentScrollController(
      initialItem: selectedValue - 1,
    );

    _typeController = FixedExtentScrollController(
      initialItem: types.indexOf(selectedType),
    );
  }

  @override
  void dispose() {
    _valueController.dispose();
    _typeController.dispose();
    super.dispose();
  }

  void _updateValue() {
    final result = RepeatStruct(
      value: selectedValue,
      type: selectedType,
    );
    widget.onConfirm(result);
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
              height: 52,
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
              // "Every" label (1st column)
              Expanded(
                flex: 2,
                child: Center(
                  child: Text(
                    'Every',
                    style: TextStyle(
                      fontFamily: 'Albert Sans',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: widget.textColor,
                    ),
                  ),
                ),
              ),

              // Value picker (2nd column - 1-30)
              Expanded(
                flex: 2,
                child: CupertinoPicker(
                  scrollController: _valueController,
                  itemExtent: 50,
                  selectionOverlay: SizedBox.shrink(),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      selectedValue = index + 1;
                    });
                    _updateValue();
                  },
                  backgroundColor: Colors.transparent,
                  children: List.generate(30, (index) {
                    return Center(
                      child: Text(
                        '${index + 1}',
                        style: TextStyle(
                          fontFamily: 'Albert Sans',
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: widget.textColor,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              // Type picker (3rd column - Day/Week/Month/Year)
              Expanded(
                flex: 2,
                child: CupertinoPicker(
                  scrollController: _typeController,
                  itemExtent: 50,
                  selectionOverlay: SizedBox.shrink(),
                  onSelectedItemChanged: (index) {
                    setState(() {
                      selectedType = types[index];
                    });
                    _updateValue();
                  },
                  backgroundColor: Colors.transparent,
                  children: typeLabels.map((label) {
                    return Center(
                      child: Text(
                        label,
                        style: TextStyle(
                          fontFamily: 'Albert Sans',
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: widget.textColor,
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
