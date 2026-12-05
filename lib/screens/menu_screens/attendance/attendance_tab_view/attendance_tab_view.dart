import 'package:flutter/material.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/attedance_summary_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_screen.dart';

class AttendanceTabViewScreen extends StatefulWidget {
  const AttendanceTabViewScreen({super.key});

  @override
  State<AttendanceTabViewScreen> createState() => _AttendanceTabViewScreenState();
}

class _AttendanceTabViewScreenState extends State<AttendanceTabViewScreen> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Attendance",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        bottom: TabBar(
          controller: _tabController,
          tabAlignment: TabAlignment.fill,
          unselectedLabelColor: Colors.white,
          labelColor: Colors.white,
          labelStyle: setButtonTextStyle(context).copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          unselectedLabelStyle: setTitleStylee(context).copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          indicatorColor: Colors.white,
          tabs: const [
            Tab(text: 'Attendance'),
            Tab(text: 'Attendance Summary'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          AttendanceScreen(
            showAppbar: false,
          ),
          AttedanceSummaryScreen(
            showAppbar: false,
          ),
        ],
      ),
    );
  }
}
