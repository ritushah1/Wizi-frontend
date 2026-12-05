import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:provider/provider.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/navigation_route_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/app_text_styles.dart';
import 'package:hrms/custom_widgets/common_menu_widgets.dart';

class OverTime_Menu extends StatefulWidget {
  const OverTime_Menu({super.key});

  @override
  State<OverTime_Menu> createState() => _OverTime_MenuState();
}

class _OverTime_MenuState extends State<OverTime_Menu> {
  bool _loading = false;

  // Overtime menu items
  final List<OverTimeMenu> overtimeItems = [
    OverTimeMenu(
      route: myOvertimeRoute,
      title: "My Overtime",
      svgIcon: 'assets/menu_icons/person_setting.svg',
      permissionName: "MyOvertime",
    ),
    OverTimeMenu(
      route: Overtimereq,
      title: "OverTime Request",
      svgIcon: 'assets/menu_icons/time_plus.svg',
      permissionName: "OvertimeRequest",
    ),
    OverTimeMenu(
      route: overtimeReport,
      title: "OverTime Report",
      svgIcon: 'assets/menu_icons/chart_6.svg',
      permissionName: "OvertimeReport",
    ),
    OverTimeMenu(
      route: userwiseOvertime,
      title: "Userwise Overtime",
      svgIcon: 'assets/menu_icons/person_setting.svg',
      permissionName: "OvertimeRequest",
    ),
    OverTimeMenu(
      route: consolidateOvertimeReport,
      title: "Consolidate Overtime Report",
      svgIcon: 'assets/menu_icons/chart_4.svg',
      permissionName: "ConsolidateOverTimeReport",
    ),
    OverTimeMenu(
      route: dailyOvertimeReport,
      title: "Daily Overtime Report",
      svgIcon: 'assets/menu_icons/calender_wait.svg',
      permissionName: "DailyOvertimeReport",
    ),
    OverTimeMenu(
      route: teamOvertimePlanningRoute,
      title: "Team Overtime Planning",
      svgIcon: 'assets/menu_icons/person_setting.svg',
      permissionName: "TeamOvertimePlanning",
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
          // Filter items based on permissions
          overtimeItems.removeWhere((item) {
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
    final provider = Provider.of<PermissionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Overtime',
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
              child: CommonMenuBuilder<OverTimeMenu>(
                items: overtimeItems,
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

class OverTimeMenu {
  final String title;
  final String svgIcon;
  final String route;
  final String permissionName;

  OverTimeMenu({
    required this.title,
    required this.svgIcon,
    required this.route,
    required this.permissionName,
  });
}
