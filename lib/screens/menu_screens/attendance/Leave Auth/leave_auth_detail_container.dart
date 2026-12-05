import 'package:flutter/material.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave%20Auth/show_leave_data_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave%20Auth/tab_view/leave_history_tab_view.dart';

class LeaveAuthDetailContainer extends StatefulWidget {
  final String type,
      userMasterId,
      fromDate,
      todate,
      leaveDays,
      name,
      branch,
      department,
      designation,
      division,
      workingArea,
      referenceId,
      authrequestid,
      authType,
      employeeCode,
      attachmentPath;

  const LeaveAuthDetailContainer({
    Key? key,
    required this.userMasterId,
    required this.type,
    required this.fromDate,
    required this.todate,
    required this.leaveDays,
    required this.name,
    required this.referenceId,
    required this.authrequestid,
    required this.authType,
    required this.employeeCode,
    required this.attachmentPath,
    required this.branch,
    required this.department,
    required this.designation,
    required this.division,
    required this.workingArea,
  }) : super(key: key);

  @override
  State<LeaveAuthDetailContainer> createState() => _LeaveAuthDetailContainerState();
}

class _LeaveAuthDetailContainerState extends State<LeaveAuthDetailContainer> with SingleTickerProviderStateMixin {
  TabController? _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Leave Authorization",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          isScrollable: false,
          physics: NeverScrollableScrollPhysics(),
          tabs: const [
            Tab(text: "Details"),
            Tab(text: "History"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        physics: NeverScrollableScrollPhysics(),
        children: [
          ShowLeaveData(
            userMasterId: widget.userMasterId,
            type: widget.type,
            fromDate: widget.fromDate,
            todate: widget.todate,
            leaveDays: widget.leaveDays,
            name: widget.name,
            referenceId: widget.referenceId,
            authrequestid: widget.authrequestid,
            authType: widget.authType,
            employeeCode: widget.employeeCode,
            attachmentPath: widget.attachmentPath,
            branch: widget.branch,
            department: widget.department,
            designation: widget.designation,
            division: widget.division,
            workingArea: widget.workingArea,
          ),
          LeaveHistoryInnerView(userMasterId: widget.userMasterId),
        ],
      ),
    );
  }
}
