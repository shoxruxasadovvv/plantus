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

import 'package:intl/intl.dart';

/// Calendar Picker Custom Widget
class CalendarPickerWidget extends StatefulWidget {
  final double width;
  final double height;
  final Function(DateTime time) onDateSelected;
  final DateTime? initialDate;
  final Color inactiveColor;
  final Color activeColor;
  final Color textColor;

  const CalendarPickerWidget({
    Key? key,
    required this.width,
    required this.height,
    required this.onDateSelected,
    this.initialDate,
    required this.inactiveColor,
    required this.activeColor,
    required this.textColor,
  }) : super(key: key);

  @override
  State<CalendarPickerWidget> createState() => _CalendarPickerWidgetState();
}

class _CalendarPickerWidgetState extends State<CalendarPickerWidget> {
  late DateTime currentMonth;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    selectedDate = widget.initialDate ?? DateTime.now();
    currentMonth = DateTime(selectedDate.year, selectedDate.month, 1);
  }

  void _previousMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + 1, 1);
    });
  }

  void _selectDate(DateTime date) {
    setState(() {
      selectedDate = date;
    });
    widget.onDateSelected(date);
  }

  List<DateTime> _getDaysInMonth() {
    final firstDay = currentMonth;
    final lastDay = DateTime(currentMonth.year, currentMonth.month + 1, 0);

    // Get first day of week (Monday = 1, Sunday = 7)
    final firstWeekday = firstDay.weekday;

    // Days from previous month
    final previousMonthDays = <DateTime>[];
    for (int i = firstWeekday - 1; i > 0; i--) {
      previousMonthDays.add(firstDay.subtract(Duration(days: i)));
    }

    // Days of current month
    final currentMonthDays = <DateTime>[];
    for (int i = 0; i < lastDay.day; i++) {
      currentMonthDays
          .add(DateTime(currentMonth.year, currentMonth.month, i + 1));
    }

    // Days from next month
    final nextMonthDays = <DateTime>[];
    final totalDays = previousMonthDays.length + currentMonthDays.length;
    final remainingDays = 42 - totalDays; // 6 rows * 7 days
    for (int i = 1; i <= remainingDays; i++) {
      nextMonthDays.add(DateTime(currentMonth.year, currentMonth.month + 1, i));
    }

    return [...previousMonthDays, ...currentMonthDays, ...nextMonthDays];
  }

  bool _isSelected(DateTime date) {
    return date.year == selectedDate.year &&
        date.month == selectedDate.month &&
        date.day == selectedDate.day;
  }

  bool _isCurrentMonth(DateTime date) {
    return date.month == currentMonth.month && date.year == currentMonth.year;
  }

  @override
  Widget build(BuildContext context) {
    final days = _getDaysInMonth();
    final monthYear = DateFormat('MMMM, yyyy').format(currentMonth);

    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        children: [
          // Header with month/year and navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: _previousMonth,
                icon: Icon(Icons.chevron_left, size: 28),
                color: widget.textColor,
              ),
              Text(
                monthYear,
                style: TextStyle(
                  fontFamily: 'Albert Sans',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: widget.textColor,
                ),
              ),
              IconButton(
                onPressed: _nextMonth,
                icon: Icon(Icons.chevron_right, size: 28),
                color: widget.textColor,
              ),
            ],
          ),

          SizedBox(height: 20),

          // Weekday headers (inactive color)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun']
                .map((day) => SizedBox(
                      width: (widget.width - 32) / 7,
                      child: Center(
                        child: Text(
                          day,
                          style: TextStyle(
                            fontFamily: 'Albert Sans',
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: widget.inactiveColor,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),

          SizedBox(height: 16),

          // Calendar grid
          Expanded(
            child: GridView.builder(
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemCount: days.length,
              itemBuilder: (context, index) {
                final date = days[index];
                final isCurrentMonth = _isCurrentMonth(date);
                final isSelected = _isSelected(date);

                return GestureDetector(
                  onTap: () => _selectDate(date),
                  child: Container(
                    decoration: BoxDecoration(
                      color:
                          isSelected ? widget.activeColor : Colors.transparent,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      '${date.day}',
                      style: TextStyle(
                        fontFamily: 'Albert Sans',
                        fontSize: 16,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : isCurrentMonth
                                ? widget.textColor
                                : widget.inactiveColor,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
