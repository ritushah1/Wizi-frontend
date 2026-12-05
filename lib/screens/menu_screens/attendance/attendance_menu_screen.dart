import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:provider/provider.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/navigation_route_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/custom_widgets/common_menu_widgets.dart';

class AttendanceMenuScreen extends StatefulWidget {
  const AttendanceMenuScreen({super.key});

  @override
  State<AttendanceMenuScreen> createState() => _AttendanceMenuScreenState();
}

class _AttendanceMenuScreenState extends State<AttendanceMenuScreen> {
  bool _loading = false;

  // Attendance menu items
  final List<AttendanceItems> attendanceItems = [
    AttendanceItems(
      route: attendanceTabMenu,
      title: "Attendance",
      svgIcon: 'assets/menu_icons/calender_check.svg',
      permissionName: "AttendanceTab",
    ),
    AttendanceItems(
      route: attendanceScreenRoute,
      title: "Attendance",
      svgIcon: 'assets/menu_icons/calender_check.svg',
      permissionName: "Attendance",
    ),
    AttendanceItems(
      route: AttendancesummaryRoute,
      title: "Attendance Summary",
      svgIcon: 'assets/menu_icons/calender_check.svg',
      permissionName: 'MyAttendanceSummary',
    ),
    AttendanceItems(
      route: '/leave',
      title: "Leave Application",
      svgIcon: 'assets/menu_icons/calender_edit.svg',
      permissionName: 'LeaveApplication',
    ),
    AttendanceItems(
      route: '/leave_authorization',
      title: "Leave Authorization",
      svgIcon: 'assets/menu_icons/calender_check.svg',
      permissionName: 'LeaveAuthRequest',
    ),
    AttendanceItems(
      route: adminLeaveAuthScreenRoute,
      title: "Admin Leave Authorization",
      svgIcon: 'assets/menu_icons/calender_check.svg',
      permissionName: 'AdminLeaveAuthorization',
    ),
    AttendanceItems(
      route: leavebalanceRoute,
      title: "My Leave Balance",
      svgIcon: 'assets/menu_icons/wallet.svg',
      permissionName: 'MyLeaveBalance',
    ),
    AttendanceItems(
      route: punchInOutForTdayRoute,
      title: "Punch-In/Out For Today",
      svgIcon: 'assets/menu_icons/calender_x.svg',
      permissionName: 'PunchInPunchOutForToday',
    ),
    AttendanceItems(
      route: dailyAttendanceRoute,
      title: "Daily Attendance",
      svgIcon: 'assets/menu_icons/notepad_check.svg',
      permissionName: 'DailyAttendance',
    ),
    AttendanceItems(
      route: teamDailyAttendanceFilterRoute,
      title: "Team Daily Attendance",
      svgIcon: 'assets/menu_icons/person_multiple.svg',
      permissionName: 'TeamDailyAttendance',
    ),
    AttendanceItems(
      route: leaveCancellation,
      title: "Leave Cancellation",
      svgIcon: 'assets/menu_icons/calender_x.svg',
      permissionName: 'LeaveCancellation',
    ),
    AttendanceItems(
      route: addManualLeaveRoute,
      title: "Add Manual Leave",
      svgIcon: 'assets/menu_icons/notes_plus.svg',
      permissionName: 'AddManualLeave',
    ),
    AttendanceItems(
      route: myCompensatoryOffScreenRoute,
      title: "My Compensatory Off",
      svgIcon: 'assets/menu_icons/time_dotted.svg',
      permissionName: 'MyCompensatoryOff',
    ),
    AttendanceItems(
      route: CompensatoryOffAuthScreenRoute,
      title: "Compensatory Off Authorization",
      svgIcon: 'assets/menu_icons/check_cirlce.svg',
      permissionName: 'CompensatoryOffAuthorization',
    ),
    AttendanceItems(
      route: adminCompOffAuthScreenRoute,
      title: "Admin Compensatory Off Authorization",
      svgIcon: 'assets/menu_icons/check_cirlce.svg',
      permissionName: 'AdminCompensatoryOffAuthorization',
    ),
    AttendanceItems(
      route: attendanceCorrection,
      title: "Attendance Correction",
      svgIcon: 'assets/menu_icons/calender_edit.svg',
      permissionName: 'AttendanceCorrectionRequest',
    ),
    AttendanceItems(
      route: attendancecorrectionauthorizations,
      title: "Attendance Correction Auth",
      svgIcon: 'assets/menu_icons/check_icon.svg',
      permissionName: 'AttendanceCorrectionAuthorization',
    ),
    AttendanceItems(
      route: adminAttendanceCorrectionAuthRoute,
      title: "Admin Attendance Correction Authorization",
      svgIcon: 'assets/menu_icons/calender_check.svg',
      permissionName: 'AdminAttendanceCorrectionAuthorization',
    ),
    AttendanceItems(
      route: myOutDoorDutyRoute,
      title: "My Outdoor Duty",
      svgIcon: 'assets/menu_icons/person_worker.svg',
      permissionName: 'MyOutdoorDuty',
    ),
    AttendanceItems(
      route: outDoorDutyAuthRoute,
      title: "Outdoor Duty Authorization",
      svgIcon: 'assets/menu_icons/location_check.svg',
      permissionName: 'OutdoorDutyAuthorization',
    ),
    AttendanceItems(
      route: adminOutdoorDutyAuthRoute,
      title: "Admin Outdoor Duty Authorization",
      svgIcon: 'assets/menu_icons/check_icon.svg',
      permissionName: 'AdminOutdoorDutyAuthorization',
    ),
    AttendanceItems(
      route: outDoorDutyCancellationRoute,
      title: "Outdoor Duty Cancellation",
      svgIcon: 'assets/menu_icons/location_deny.svg',
      permissionName: 'OutdoorDutyCancellation',
    ),
    AttendanceItems(
      route: myShortLeave,
      title: "Short Leave Application",
      svgIcon: 'assets/menu_icons/notepad_time.svg',
      permissionName: 'MyShortLeaveApplication',
    ),
    AttendanceItems(
      route: shortAuthLeave,
      title: "Short Leave Authorization",
      svgIcon: 'assets/menu_icons/person_check.svg',
      permissionName: 'ShortLeaveAuthorization',
    ),
    AttendanceItems(
      route: adminShortLeaveAuthRoute,
      title: "Admin Short Leave Authorization",
      svgIcon: 'assets/menu_icons/notepad_time.svg',
      permissionName: 'AdminShortLeaveAuthorization',
    ),
    AttendanceItems(
      route: shortAuthCancellation,
      title: "Short Leave Cancellation",
      svgIcon: 'assets/menu_icons/calender_x.svg',
      permissionName: 'ShortLeaveCancellation',
    ),
    AttendanceItems(
      route: myWfhScreenRoute,
      title: "My Work From Home",
      svgIcon: 'assets/menu_icons/laptop.svg',
      permissionName: 'MyWorkFromHome',
    ),
    AttendanceItems(
      route: myWfhAuthScreenRoute,
      title: "Work From Home Authorization",
      svgIcon: 'assets/menu_icons/check_cirlce.svg',
      permissionName: 'WorkFromHomeAuthorization',
    ),
    AttendanceItems(
      route: extraDayAuthScreenRoute,
      title: "Extra Days Authorization",
      svgIcon: 'assets/menu_icons/calender_plus.svg',
      permissionName: 'ExtraDaysAuthorization',
    ),
    AttendanceItems(
      route: adminExtraDayAuthScreenRoute,
      title: "Admin Extra Days Authorization",
      svgIcon: 'assets/menu_icons/check_cirlce.svg',
      permissionName: 'AdminExtraDaysAuthorization',
    ),
    AttendanceItems(
      route: myOutsideAttendanceRoute,
      title: "My Outside Attendance",
      svgIcon: 'assets/menu_icons/location_person.svg',
      permissionName: 'MyOutsideAttendance',
    ),
    AttendanceItems(
      route: teamOutsideAttendanceRoute,
      title: "Team Outside Attendance",
      svgIcon: 'assets/menu_icons/person_multiple.svg',
      permissionName: 'TeamOutsideAttendancePermission',
    ),
    AttendanceItems(
      route: shiftRoasterFilter,
      title: "Shift Roster",
      svgIcon: 'assets/menu_icons/grill.svg',
      permissionName: 'ShiftRoster',
    ),
    AttendanceItems(
      route: reporteeWiseShiftRoaster,
      title: "Reportee Wise Shift Roster",
      svgIcon: 'assets/menu_icons/person_worker.svg',
      permissionName: 'ReporteeWiseShiftRoster',
    ),
    AttendanceItems(
      route: biometricList,
      title: "Biometric List",
      svgIcon: 'assets/menu_icons/thumb_print.svg',
      permissionName: 'Biometric',
    ),
    AttendanceItems(
      route: pendingAttendanceSyncRoute,
      title: "Pending Attendance Sync",
      svgIcon: 'assets/menu_icons/sync_cloud.svg',
      permissionName: 'BiometricAttendance',
    ),
  ];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadPermissionData();
    });
  }

  Future<void> _loadPermissionData() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    try {
      var provider = Provider.of<PermissionProvider>(context, listen: false);
      await provider.objPermissions!.then((resp) {
        if (resp.status == 200) {
          List<String> pName = [];

          // Check for special attendance permissions
          for (var value in resp.master!) {
            if (value == 'Attendance' || value == 'MyAttendanceSummary') {
              if (!pName.contains(value)) {
                pName.add(value);
              }
            }
          }

          // Filter items based on permissions
          attendanceItems.removeWhere((item) {
            // Special handling for AttendanceTab
            if (pName.contains('Attendance') && pName.contains('MyAttendanceSummary')) {
              if (item.permissionName == 'Attendance' || item.permissionName == 'MyAttendanceSummary') {
                return true; // Remove these items
              }
              if (item.permissionName == 'AttendanceTab') {
                return false; // Keep AttendanceTab
              }
            }

            return !resp.master!.contains(item.permissionName);
          });

          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _loading = false;
            });
            SessionExpireAlert().show(context);
          }
        } else {
          if (mounted) {
            setState(() {
              _loading = false;
            });
            customToast(resp.message.toString());
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(e.toString());
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    var provider = Provider.of<PermissionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Attendance',
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: width * 0.10,
        toolbarHeight: height * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setIconStyle(
            context,
            icon: provider.isListView ? Icons.grid_view : Icons.list,
            onTap: () {
              provider.updateListView();
            },
          ),
        ],
      ),
      body: _loading
          ? loadingProgressbar()
          : Container(
              color: const Color(0xFFF5F5F5),
              child: CommonMenuBuilder<AttendanceItems>(
                items: attendanceItems,
                isListView: provider.isListView,
                width: width,
                getTitle: (item) => item.title,
                getSvgIcon: (item) => item.svgIcon,
                getRoute: (item) => item.route,
                getPermissionName: (item) => item.permissionName,
              ),
            ),
    );
  }
}

class AttendanceItems {
  final String title;
  final String svgIcon;
  final String route;
  final String permissionName;

  AttendanceItems({
    required this.title,
    required this.svgIcon,
    required this.route,
    required this.permissionName,
  });
}
