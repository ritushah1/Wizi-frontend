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

class OrgMenuScreen extends StatefulWidget {
  const OrgMenuScreen({super.key});

  @override
  State<OrgMenuScreen> createState() => _OrgMenuScreenState();
}

class _OrgMenuScreenState extends State<OrgMenuScreen> {
  bool _loading = false;

  // Organization menu items
  final List<OrgItems> orgMenuItems = [
    OrgItems(
      route: setAuthRoute,
      title: "Set Authorization",
      svgIcon: 'assets/menu_icons/person_check.svg',
      permissionName: 'Authorization',
    ),
    OrgItems(
      route: orgAuthRoute,
      title: "Set Organization Authorization",
      svgIcon: 'assets/menu_icons/shield.svg',
      permissionName: 'OrganizationAuthorization',
    ),
    OrgItems(
      route: rolesMasterScreen,
      title: "Roles",
      svgIcon: 'assets/menu_icons/Id Card.svg',
      permissionName: 'RoleMaster',
    ),
    OrgItems(
      route: userPermission,
      title: "User Permission",
      svgIcon: 'assets/menu_icons/key.svg',
      permissionName: 'UserPermission',
    ),
    OrgItems(
      route: changePasswordMaster,
      title: "Change Password",
      svgIcon: 'assets/menu_icons/password_lock.svg',
      permissionName: 'changepassword',
    ),
    OrgItems(
      route: authReplace,
      title: "Replace Authorization",
      svgIcon: 'assets/menu_icons/refresh_check.svg',
      permissionName: 'AuthorizationReplace',
    ),
    OrgItems(
      route: orgStructureScreen,
      title: "Organization Structure",
      svgIcon: 'assets/menu_icons/Branch_m.svg',
      permissionName: 'OrganizationStructure',
    ),
    OrgItems(
      route: anonymousFeedbackList,
      title: "Anonymous FeedBack",
      svgIcon: 'assets/menu_icons/notepad.svg',
      permissionName: 'AnonymousFeedback',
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
          orgMenuItems.removeWhere((item) {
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
          'Organisation',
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
              child: CommonMenuBuilder<OrgItems>(
                items: orgMenuItems,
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

class OrgItems {
  final String title;
  final String svgIcon;
  final String route;
  final String permissionName;

  OrgItems({
    required this.title,
    required this.svgIcon,
    required this.route,
    required this.permissionName,
  });
}
