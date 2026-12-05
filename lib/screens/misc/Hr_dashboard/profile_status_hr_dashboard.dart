import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/permission_const.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/misc/Hr_dashboard/profile_status.dart';
import 'dashboard_view_pages/assign_biometric_code/assign_biometric_code_screen.dart';
import 'dashboard_view_pages/assigned_shift/assign_shift_screen.dart';
import 'dashboard_view_pages/expiry_joining_document/expiry_joining_doc_screen.dart';
import 'dashboard_view_pages/unassigned_biometric_code/unassign_biometric_code_screen.dart';
import 'expiry_document_screen.dart';
import 'expiry_org_doc_screen.dart';
import 'hr_dashboard_screen.dart';
import 'to_be_confirmed_screen.dart';

class HrDashBoardAndProfileStatus extends StatefulWidget {
  final bool appBar;
  const HrDashBoardAndProfileStatus({super.key, this.appBar = false});

  @override
  State<HrDashBoardAndProfileStatus> createState() => _HrDashBoardAndProfileStatusState();
}

class _HrDashBoardAndProfileStatusState extends State<HrDashBoardAndProfileStatus> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 9, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Network().setCurrentMenuPermission(
        FromPermissionName.hrDashboard,
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: !widget.appBar
          ? AppBar(
              title: Text("Hr Dashboard", style: setAppBarStyle(context)),
              leadingWidth: MediaQuery.of(context).size.width * 0.10,
              centerTitle: true,
              toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
              iconTheme: setIconThemeStyle(context),
            )
          : null,
      body: Column(
        children: [
          Container(
            color: Colors.white,
            child: TabBar(
              isScrollable: true,
              controller: _tabController,
              indicatorColor: AppColors.primaryBtnColor,
              labelColor: AppColors.primaryBtnColor,
              unselectedLabelColor: Colors.grey,
              unselectedLabelStyle: setGreySub2TitleStyle(context),
              labelStyle: setGreySub2TitleStyle(context),
              tabs: const [
                Tab(text: 'Dashboard'),
                Tab(text: 'Profile Status'),
                Tab(text: 'Expiry Document'),
                Tab(text: 'Expiry Joining Document'),
                Tab(text: 'Expiry Organization Documents'),
                Tab(text: 'To Be Confirm Employee'),
                Tab(text: 'Assign Biometric Code to User'),
                Tab(text: 'Un-Assigned Biometric Code'),
                Tab(text: 'Assigned Shift'),
              ],
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                HRDashboardScreen(
                  appBarVisible: false,
                ),
                ProfileStatusScreen(),
                ExpiryDocumentScreen(),
                ExpiryJoiningDocHrDashboardScreen(),
                ExpiryOrgDocumentScreen(),
                ToBeConfirmedScreen(),
                AssignBiometricCodeScreen(),
                UnassignBiometricCodeScreen(),
                AssignShiftScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
