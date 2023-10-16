import 'package:flutter/material.dart';

class ExamDateTimePicker extends StatefulWidget {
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
        ElevatedButton(
          onPressed: () => _selectDate(context),
          child: Text('Select Date'),
        ),
        ElevatedButton(
          onPressed: () => _selectTime(context),
          child: Text('Select Time'),
        ),
        // SizedBox(height: 16),
        // Text('Selected Date: ${_selectedDate.toLocal()}'),
        // Text('Selected Time: $_selectedTime'),
        // SizedBox(height: 16),
        ElevatedButton(
          onPressed: () => _convertToTimestamp(),
          child: Text('Convert to Timestamp (Node.js)'),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(DateTime.now().year + 1),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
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

void main() {
  runApp(MaterialApp(
    home: Scaffold(
      appBar: AppBar(
        title: Text('Exam DateTime Picker'),
      ),
      body: Center(
        child: ExamDateTimePicker(),
      ),
    ),
  ));
}
