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

class SkillSetsMenuScreen extends StatefulWidget {
  const SkillSetsMenuScreen({super.key});

  @override
  State<SkillSetsMenuScreen> createState() => _SkillSetsMenuScreenState();
}

class _SkillSetsMenuScreenState extends State<SkillSetsMenuScreen> {
  bool _loading = false;

  // Skill sets menu items
  final List<SkillSetsItem> skillSetsItems = [
    SkillSetsItem(
      route: skillSetsScreenRoute,
      title: 'My Skill Sets Form',
      svgIcon: "assets/menu_icons/person_juggle.svg",
      permissionName: 'MySkillSetsForm',
    ),
    SkillSetsItem(
      route: skillSetsAuthForm,
      title: 'Skill Sets Authorization Form',
      svgIcon: "assets/menu_icons/book_2.svg",
      permissionName: 'SkillSetsFormAuthorization',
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
          skillSetsItems.removeWhere((item) {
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
          'Skill Sets',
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
              child: CommonMenuBuilder<SkillSetsItem>(
                items: skillSetsItems,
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

class SkillSetsItem {
  final String title;
  final String svgIcon;
  final String route;
  final String permissionName;

  SkillSetsItem({
    required this.title,
    required this.svgIcon,
    required this.route,
    required this.permissionName,
  });
}
