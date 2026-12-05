import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/app_text_styles.dart';
import 'package:hrms/custom_widgets/common_menu_widgets.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:provider/provider.dart';
import '../../../base/navigation_route_constants.dart';

class MeScreen extends StatefulWidget {
  const MeScreen({super.key});

  @override
  State<MeScreen> createState() => _MeScreenState();
}

class _MeScreenState extends State<MeScreen> {
  final bool _loading = false;

  final List<MeItem> meList = [
    MeItem(
      route: faceVerificationScreen,
      title: 'Add Face',
      svgIcon: 'assets/menu_icons/Add Face.svg',
    ),
    MeItem(
      route: addressRoute,
      title: 'Address',
      svgIcon: 'assets/menu_icons/Address.svg',
    ),
    MeItem(
      route: branchRoute,
      title: 'Branch',
      svgIcon: 'assets/menu_icons/Branch.svg',
    ),
    MeItem(
      route: departmentRoute,
      title: 'Department',
      svgIcon: 'assets/menu_icons/Building.svg',
    ),
    MeItem(
      route: designationRoute,
      title: 'Designation',
      svgIcon: 'assets/menu_icons/Card.svg',
    ),
    MeItem(
      route: anonymousFeedback,
      title: 'Anonymous Feedback',
      svgIcon: 'assets/menu_icons/Anonymous Feedback.svg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    final provider = Provider.of<PermissionProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Me',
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
              child: CommonMenuBuilder<MeItem>(
                items: meList,
                isListView: provider.isListView,
                width: width,
                getTitle: (item) => item.title,
                getSvgIcon: (item) => item.svgIcon,
                getRoute: (item) => item.route,
                getPermissionName: (item) => "",
              ),
            ),
    );
  }
}

class MeItem {
  final String title;
  final String svgIcon;
  final String route;

  MeItem({
    required this.title,
    required this.svgIcon,
    required this.route,
  });
}
