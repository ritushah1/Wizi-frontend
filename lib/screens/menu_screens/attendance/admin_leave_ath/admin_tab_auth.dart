import 'package:flutter/material.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave%20Auth/show_leave_data_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave%20Auth/tab_view/leave_history_tab_view.dart';
import 'models/admin_leave_model.dart' as al;
import 'view_leave_auth.dart';

class AdminLeaveAuthTabScreen extends StatefulWidget {
  final al.Data leaveData;
  final String referenceId;
  const AdminLeaveAuthTabScreen({
    Key? key,
    required this.leaveData,
    required this.referenceId,
  }) : super(key: key);

  @override
  State<AdminLeaveAuthTabScreen> createState() => _AdminLeaveAuthTabScreenState();
}

class _AdminLeaveAuthTabScreenState extends State<AdminLeaveAuthTabScreen> with SingleTickerProviderStateMixin {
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
          ViewAdminLeaveScreen(
            leaveData: widget.leaveData,
            referenceId: widget.referenceId,
          ),
          LeaveHistoryInnerView(
            userMasterId: widget.leaveData.userMaster!.userMasterID.toString(),
          ),
        ],
      ),
    );
  }
}
