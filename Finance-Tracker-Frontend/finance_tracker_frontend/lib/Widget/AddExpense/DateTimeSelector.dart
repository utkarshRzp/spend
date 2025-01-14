import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DateTimeSelector extends StatefulWidget {
  final DateTime initialDate;
  final TimeOfDay initialTime;
  final Function(DateTime, TimeOfDay) onDateTimeChanged;

  DateTimeSelector({
    required this.initialDate,
    required this.initialTime,
    required this.onDateTimeChanged,
  });

  @override
  _DateTimeSelectorState createState() => _DateTimeSelectorState();
}

class _DateTimeSelectorState extends State<DateTimeSelector> {
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;

  @override
  void initState() {
    super.initState();
    _selectedDate = widget.initialDate;
    _selectedTime = widget.initialTime;
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;
      });
      _selectTime(context); // Automatically show the time picker after selecting the date
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (pickedTime != null && pickedTime != _selectedTime) {
      setState(() {
        _selectedTime = pickedTime;
      });
      widget.onDateTimeChanged(_selectedDate, _selectedTime);
    }
  }

  String _formatDate(DateTime date) {
    final day = date.day;
    final month = DateFormat('MMMM').format(date);
    final year = DateFormat('yyyy').format(date);

    final suffix = _getDaySuffix(day);
    return '$day$suffix $month $year';
  }

  String _formatTime(TimeOfDay time) {
    final now = DateTime.now();
    final dateTime = DateTime(now.year, now.month, now.day, time.hour, time.minute);
    return DateFormat('h:mm a').format(dateTime);
  }

  String _getDaySuffix(int day) {
    if (!(day >= 1 && day <= 31)) {
      return '';
    }
    if (day >= 11 && day <= 13) {
      return 'th';
    }
    switch (day % 10) {
      case 1:
        return 'st';
      case 2:
        return 'nd';
      case 3:
        return 'rd';
      default:
        return 'th';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => _selectDate(context),
      child: Container(
        margin: EdgeInsets.only(left: 10),
        child: Row(
          children: [
            Icon(Icons.calendar_today),
            SizedBox(width: 20),
            Text(
              '${_formatDate(_selectedDate)}, ${_formatTime(_selectedTime)}',
            ),
          ],
        ),
      ),
    );
  }
}
