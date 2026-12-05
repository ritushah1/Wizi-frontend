import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class dummyCalenderScreen extends StatefulWidget {
  const dummyCalenderScreen({
    super.key,
  });

  @override
  State<dummyCalenderScreen> createState() => _dummyCalenderScreenState();
}

class _dummyCalenderScreenState extends State<dummyCalenderScreen> with WidgetsBindingObserver {
  @override
  Widget build(BuildContext context) {
    return SfCalendar(
      headerHeight: MediaQuery.of(context).size.height * 0.035,
      viewHeaderHeight: MediaQuery.of(context).size.height * 0.030,
      view: CalendarView.month,
      todayHighlightColor: Colors.white,

      // showNavigationArrow: true,
      // showTodayButton: true,
      allowAppointmentResize: true,
      viewNavigationMode: ViewNavigationMode.none,
      // monthViewSettings: const MonthViewSettings(
      //   appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
      // ),
      // maxDate: DateTime.now(),
      headerStyle: const CalendarHeaderStyle(
        textAlign: TextAlign.center,
      ),
    );
  }
}
