import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

List<DateTime> generateDates(int days) {
  final now = DateTime.now();
  return List.generate(days, (i) => now.add(Duration(days: i)));
}

class DateSelectorWidget extends StatefulWidget {
  const DateSelectorWidget({super.key});

  @override
  State<DateSelectorWidget> createState() => _DateSelectorWidgetState();
}

class _DateSelectorWidgetState extends State<DateSelectorWidget> {
  late List<DateTime> _dates;
  late DateTime _selectedDate;

  // Define your custom colors
  final Color selectedColor = Colors.black;
  final Color defaultColor = const Color(0xFFC7FF33); // A bright lime green
  final Color selectedTextColor = Colors.white;
  final Color defaultTextColor = Colors.black;

  @override
  void initState() {
    super.initState();
    _dates = generateDates(30);
    _selectedDate = _dates[0];
  }

  Widget _buildDateTile(DateTime date) {
    final isSelected =
        date.day == _selectedDate.day && date.month == _selectedDate.month;

    final bgColor = isSelected ? selectedColor : defaultColor;
    final primaryTextColor = isSelected ? selectedTextColor : defaultTextColor;
    final secondaryTextColor = isSelected
        ? selectedTextColor
        : defaultTextColor;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedDate = date;
        });
      },
      child: Container(
        width: 50,
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10.0),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    DateFormat('E').format(date)[0],
                    style: TextStyle(
                      color: primaryTextColor,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    DateFormat('d').format(date),
                    style: TextStyle(
                      color: secondaryTextColor,
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            if (isSelected)
              Container(
                margin: const EdgeInsets.only(top: 4),
                width: 5,
                height: 5,
                decoration: BoxDecoration(
                  color: selectedColor,
                  shape: BoxShape.circle,
                ),
              ),
            if (!isSelected) const SizedBox(height: 9),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _dates.length,
        itemBuilder: (context, index) {
          return _buildDateTile(_dates[index]);
        },
      ),
    );
  }
}
