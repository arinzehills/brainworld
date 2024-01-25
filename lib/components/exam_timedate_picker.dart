import 'package:brainworld/components/utilities_widgets/mydate_formatter.dart';
import 'package:brainworld/constants/constant.dart';
import 'package:flutter/material.dart';

class ExamDateTimePicker extends StatefulWidget {
  Function(DateTime) onChangeDate;

  ExamDateTimePicker({
    Key? key,
    required this.onChangeDate,
  }) : super(key: key);
  @override
  _ExamDateTimePickerState createState() => _ExamDateTimePickerState();
}

class _ExamDateTimePickerState extends State<ExamDateTimePicker> {
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            IconButton(
              onPressed: () => _selectDate(context),
              icon: Icon(
                Icons.calendar_month_sharp,
                color: myhomepageBlue.withOpacity(0.73),
              ),
            ),
            // Text('${_selectedDate.toLocal()}'),
            Text('${MyDateFormatter.dateFormatter(datetime: _selectedDate)}'),
            IconButton(
              onPressed: () => _selectTime(context),
              icon: Icon(
                Icons.timer,
                color: myhomepageBlue.withOpacity(0.73),
              ),
            ),
            Text('$_selectedTime'),
          ],
        ),

        // SizedBox(height: 16),
        // Text('Selected Date: ${_selectedDate.toLocal()}'),
        // Text('Selected Time: $_selectedTime'),
        // SizedBox(height: 16),
        // ElevatedButton(
        //   onPressed: () => _convertToTimestamp(),
        //   child: Text('Convert to Timestamp (Node.js)'),
        // ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
      builder: _pickerBuilderColor,
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
        widget.onChangeDate(_selectedDate);
      });
    }
  }

  Widget _pickerBuilderColor(BuildContext context, Widget? child, {color}) {
    return Theme(
      data: ThemeData.light().copyWith(
        primaryColor: myhomepageBlue
            .withOpacity(0.73), // Change this to the desired color
        // accentColor: Colors.teal, // Change this to the desired color
        colorScheme:
            ColorScheme.light(primary: myhomepageBlue.withOpacity(0.73)),
        buttonTheme: ButtonThemeData(textTheme: ButtonTextTheme.primary),
      ),
      child: child!,
    );
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      builder: _pickerBuilderColor,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
        _selectedDate = DateTime(
          _selectedDate.year,
          _selectedDate.month,
          _selectedDate.day,
          _selectedTime.hour,
          _selectedTime.minute,
        );
        widget.onChangeDate(_selectedDate);
      });
    }
  }

  void _convertToTimestamp() {
    final DateTime selectedDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    // Convert to milliseconds since the Unix epoch (for Node.js)
    final int timestamp = selectedDateTime.millisecondsSinceEpoch;

    print('Selected DateTime: $selectedDateTime');
    print('Timestamp for Node.js: $timestamp');
  }
}
