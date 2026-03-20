import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

const _bg = Color(0xFF0C0A12);
const _pur = Color(0xFF7F77DD);
const _sand = Color(0xFFF5EDD9);
const _wg = Color(0xFF8C8070);

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime selectedDay = DateTime.now();
  DateTime focusedDay = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: TableCalendar(
            focusedDay: focusedDay,
            firstDay: DateTime(2000),
            lastDay: DateTime(2100),
            selectedDayPredicate: (day) => isSameDay(selectedDay, day),
            calendarFormat: CalendarFormat.month,

            onDaySelected: (selected, focused) {
              setState(() {
                selectedDay = selected;
                focusedDay = focused;
              });
            },

            calendarStyle: CalendarStyle(
              todayDecoration: BoxDecoration(
                color: _pur,
                shape: BoxShape.circle,
              ),
              selectedDecoration: const BoxDecoration(
                color: _pur,
                shape: BoxShape.circle,
              ),
              defaultTextStyle: TextStyle(color: Colors.white),
              weekendTextStyle: TextStyle(color: Colors.white),
              outsideTextStyle: TextStyle(color: Colors.white),
              todayTextStyle: const TextStyle(color: _sand),
              selectedTextStyle: const TextStyle(color: Colors.white),
            ),

            headerStyle: const HeaderStyle(
              titleCentered: true,
              formatButtonVisible: false,
              titleTextStyle: TextStyle(color: _sand, fontSize: 18),
              leftChevronIcon: Icon(Icons.chevron_left, color: _wg),
              rightChevronIcon: Icon(Icons.chevron_right, color: _wg),
            ),

            daysOfWeekStyle: const DaysOfWeekStyle(
              weekdayStyle: TextStyle(color: _wg, fontSize: 12),
              weekendStyle: TextStyle(color: _wg, fontSize: 12),
            ),
          ),
        ),
      ),
    );
  }
}
