import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/network/network.dart';
import 'package:provider/provider.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/models/master_menu_permission_model.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/app_text_styles.dart';
import '../../base/navigation_route_constants.dart';
import '../../base/session_expire_alert.dart';
import '../../models/menu/main_menu_permission_model.dart';

class GridDashBoard extends StatefulWidget {
  const GridDashBoard({super.key});

  @override
  State<GridDashBoard> createState() => _GridDashBoardState();
}

class _GridDashBoardState extends State<GridDashBoard> {
  bool loading = true;
  List<MasterMenuData> permissionList = [];
  List<Items> mainMenuList = [];
  bool connectionChecked = false;

  // Categorized menu items
  final Map<String, List<Items>> categorizedMenus = {
    'MY OVERVIEW': [
      Items(
        route: '/me',
        title: "Me",
        visibility: false,
        svgIcon: "assets/menu_icons/main_menu_icons/Me_40.svg",
        permissionName: "Me",
      ),
      Items(
        route: myTeamMenuScreen,
        title: "My Team",
        visibility: false,
        svgIcon: "assets/menu_icons/main_menu_icons/My Team_40.svg",
        permissionName: 'MyTeam',
      ),
    ],
    'WORKFORCE & PAYROLL': [
      Items(
        route: '/attendanceMenu',
        title: "Attendance",
        visibility: false,
        svgIcon: "assets/menu_icons/main_menu_icons/Attendance_40.svg",
        permissionName: 'AttendanceMain',
      ),
      Items(
        route: Overtimemenu,
        title: 'Overtime',
        visibility: true,
        svgIcon: "assets/menu_icons/main_menu_icons/Overtime_40.svg",
        permissionName: 'Overtime',
      ),
    ],
    'ENTERPRISE MANAGEMENT': [
      Items(
        route: '/organisation',
        title: "Organisation",
        visibility: false,
        svgIcon: "assets/menu_icons/main_menu_icons/Organisation_40.svg",
        permissionName: "Org",
      ),
      Items(
        route: moodTrackerMenu,
        title: 'Mood Tracker',
        visibility: true,
        svgIcon: "assets/menu_icons/main_menu_icons/Mood Tracker_40.svg",
        permissionName: 'MoodTracker',
      ),
    ],
    'TALENT & PERFORMANCE': [
      Items(
        route: skillSetsMenu,
        title: 'Skill Sets',
        visibility: false,
        svgIcon: "assets/menu_icons/main_menu_icons/Skillset_40.svg",
        permissionName: 'SkillSets',
      ),
    ],
  };

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      Network.currentPermission = '';
      await _loadPermissionData();
    });
  }

  Future<MainMenuPermissionModel>? objPermissions;
  Future<void> _loadPermissionData() async {
    if (mounted) {
      setState(() {
        loading = true;
      });
    }

    try {
      var provider = Provider.of<PermissionProvider>(context, listen: false);
      await provider.loadPermissionData(forceUpdate: true);

      var resp = await provider.objPermissions;
      if (resp != null && resp.status == sessionTimeout) {
        if (mounted) SessionExpireAlert().show(context);
      }

      if (mounted) {
        setState(() {
          connectionChecked = true;
          loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
      _catchError(e);
    }
  }

  void _catchError(Object e) {
    if (mounted) {
      setState(() {
        loading = false;
      });
    }
    if (mounted) customToast(AppColors.serverError);
  }

  Map<String, List<Items>> _getFilteredCategories(PermissionProvider provider) {
    Map<String, List<Items>> filtered = {};

    categorizedMenus.forEach((category, items) {
      List<Items> filteredItems = items.where((element) {
        return provider.masterMenuNames.contains(element.permissionName);
      }).toList();

      if (filteredItems.isNotEmpty) {
        filtered[category] = filteredItems;
      }
    });

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<PermissionProvider>(context);
    double width = MediaQuery.of(context).size.width;

    return loading
        ? loadingProgressbar()
        : provider.masterMenuNames.isEmpty && !loading && connectionChecked
            ? const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(
                  child: Text(
                    noMenuPermissionMsg,
                    softWrap: true,
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            : SafeArea(
                child: Builder(
                  builder: (context) {
                    Map<String, List<Items>> filteredCategories = _getFilteredCategories(provider);

                    return provider.isListView
                        ? _buildListView(filteredCategories, width)
                        : _buildGridView(filteredCategories, width);
                  },
                ),
              );
  }

  Widget _buildListView(Map<String, List<Items>> categories, double width) {
    return Container(
      color: const Color(0xFFF5F5F5),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: width * 0.04,
        ),
        itemCount: categories.length,
        itemBuilder: (context, categoryIndex) {
          String categoryName = categories.keys.elementAt(categoryIndex);
          List<Items> items = categories[categoryName]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 0,
                  bottom: width * 0.04,
                  top: categoryIndex == 0 ? 0 : width * 0.05,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 3,
                      height: 16,
                      decoration: BoxDecoration(
                        color: AppColors.menuItemIconColor,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    SizedBox(width: width * 0.025),
                    Text(
                      categoryName,
                      style: context.menuCategoryHeader,
                    ),
                  ],
                ),
              ),
              ...items.map((item) => _buildListItem(item, width)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildListItem(Items item, double width) {
    return InkWell(
      onTap: () {
        Network().setCurrentMenuPermission(item.permissionName);
        Navigator.pushNamed(context, item.route);
      },
      child: Container(
        margin: EdgeInsets.only(
          bottom: width * 0.025,
        ),
        padding: EdgeInsets.all(width * 0.03),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: const Color(0xFFC4C6D2).withValues(alpha: 0.2),
            width: 1,
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0D000000),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: width * 0.11,
                  height: width * 0.11,
                  child: SvgPicture.asset(
                    item.svgIcon,
                    fit: BoxFit.contain,
                    allowDrawingOutsideViewBox: true,
                    placeholderBuilder: (context) => const SizedBox(),
                    colorFilter: const ColorFilter.mode(
                      AppColors.menuItemIconColor,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                SizedBox(width: width * 0.03),
                Text(
                  item.title,
                  style: context.menuListItemTitle,
                ),
              ],
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: width * 0.04,
              color: const Color(0xFFBDBDBD),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGridView(Map<String, List<Items>> categories, double width) {
    return Container(
      color: const Color(0xFFF5F5F5),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.04,
          vertical: width * 0.04,
        ),
        itemCount: categories.length,
        itemBuilder: (context, categoryIndex) {
          String categoryName = categories.keys.elementAt(categoryIndex);
          List<Items> items = categories[categoryName]!;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  left: 0,
                  bottom: width * 0.025,
                  top: categoryIndex == 0 ? 0 : width * 0.05,
                ),
                child: Text(
                  categoryName,
                  style: context.menuCategoryHeader,
                ),
              ),
              Wrap(
                spacing: width * 0.035,
                runSpacing: width * 0.025,
                children: items.map((item) => _buildGridItem(item, width)).toList(),
              ),
              SizedBox(height: width * 0.06),
            ],
          );
        },
      ),
    );
  }

  Widget _buildGridItem(Items item, double width) {
    return InkWell(
      onTap: () {
        Network().setCurrentMenuPermission(item.permissionName);
        Navigator.pushNamed(context, item.route);
      },
      child: SizedBox(
        width: width * 0.20,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: width * 0.11,
              height: width * 0.11,
              child: SvgPicture.asset(
                item.svgIcon,
                fit: BoxFit.contain,
                allowDrawingOutsideViewBox: true,
                placeholderBuilder: (context) => const SizedBox(),
                colorFilter: const ColorFilter.mode(
                  AppColors.menuItemIconColor,
                  BlendMode.srcIn,
                ),
              ),
            ),
            SizedBox(height: width * 0.01),
            Text(
              item.title,
              style: context.menuGridItemTitle,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class Items {
  final String title;
  bool visibility;
  final String svgIcon;
  final String route;
  final String permissionName;

  Items({
    required this.title,
    required this.visibility,
    required this.svgIcon,
    required this.route,
    required this.permissionName,
  });
}
