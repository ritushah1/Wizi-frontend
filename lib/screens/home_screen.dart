import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/custom_widgets/dummy_home.dart';
import 'package:hrms/provider/home/home_screen_provider.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/map_file.dart';
import 'package:hrms/screens/misc/change_password_screen.dart';
import 'package:hrms/screens/misc/notification_screen.dart';
import 'package:hrms/screens/misc/profile_screen.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../base/app_colors.dart';
import '../base/constants.dart';
import '../main.dart';
import '../provider/permission/permission_provider.dart';
import 'menu_screens/menu_screen.dart';

int totalNotifications = 0;

class HomeScreen extends StatefulWidget {
  final int navIndex;

  const HomeScreen({
    Key? key,
    required this.navIndex,
  }) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeTab {
  final String title;
  final Widget screen;
  final BottomNavigationBarItem navItem;
  final bool hasAppBar;
  final List<Widget> Function(BuildContext context)? actions;

  _HomeTab({
    required this.title,
    required this.screen,
    required this.navItem,
    this.hasAppBar = true,
    this.actions,
  });
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  int _selectedIndex = 0;
  bool _loading = true;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this); // Add lifecycle observer
    _selectedIndex = widget.navIndex;
    isCheckPermissionCalled = false;
    update();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // Remove lifecycle observer
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    if (state == AppLifecycleState.paused) {
      // App went to background - save timestamp for chatbot expiry
      _saveChatbotCloseTime();
      debugPrint('HomeScreen: App paused - saved chatbot close time');
    }
  }

  Future<void> _saveChatbotCloseTime() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('chatbot_last_closed', DateTime.now().millisecondsSinceEpoch);
    } catch (e) {
      debugPrint('HomeScreen: Error saving chatbot close time: $e');
    }
  }

  void update() async {
    if (!mounted) return;
    await Provider.of<ProfileFieldsProvider>(context, listen: false).loadVisibleFields();
    await Provider.of<HomeScreenProvider>(context, listen: false).initDeviceCapabilities();
    await checkPermission();
  }

  Future<void> checkPermission() async {
    try {
      final provider = Provider.of<PermissionProvider>(context, listen: false);
      await provider.updatePermission(forceUpdate: true);
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint(e.toString());
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  List<_HomeTab> _buildTabs(BuildContext context, double width) {
    final provider = Provider.of<PermissionProvider>(context, listen: false);

    BottomNavigationBarItem createItem(String label, String iconPath, {double scale = 0.05}) {
      return BottomNavigationBarItem(
        icon: Padding(
          padding: const EdgeInsets.only(bottom: 3.0),
          child: ImageIcon(
            AssetImage(iconPath),
            size: responsiveUi().IncreaseWidth(width) * scale,
          ),
        ),
        label: label,
      );
    }

    BottomNavigationBarItem createCircularItem(String label, String iconPath, {double scale = 0.05}) {
      final size = responsiveUi().IncreaseWidth(width) * scale;
      return BottomNavigationBarItem(
        label: label,
        icon: SizedBox(
          width: size,
          height: size,
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.menuIconColor.withOpacity(0.5),
              border: Border.all(
                color: _loading ? Colors.white : AppColors.menuIconColor,
                width: 1,
              ),
            ),
            child: ClipOval(
              child: Stack(
                children: [
                  Positioned.fill(
                    right: -0,
                    bottom: -5,
                    child: Transform.scale(
                      scale: 1.2,
                      child: Image.asset(
                        iconPath,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    final mapScreen = MapScreen(
      hrDashboardVisible: provider.hrDashboardVisible,
      birthDayVisiblePermission: provider.birthDayVisiblePermission,
      sentimentVisiblePermission: provider.sentimentVisible,
      workAnniversaryVisiblePermission: provider.workAnniversaryVisiblePermission,
      attendanceInsightVisible: provider.attendanceInsightsVisible,
      myTeamListVisiblePermission: provider.teamListVisible,
    );

    final tabs = <_HomeTab>[
      _HomeTab(
        title: "Home",
        screen: mapScreen,
        navItem: createItem("Home", "assets/images/home.png"),
        hasAppBar: false,
      ),
      _HomeTab(
        title: "Menu",
        screen: const GridDashBoard(),
        navItem: createItem("Menu", "assets/images/option.png"),
        actions: (ctx) => [
          setIconStyle(
            ctx,
            icon: provider.isListView ? Icons.list : Icons.grid_on,
            onTap: () async => provider.updateListView(),
          ),
        ],
      ),
    ];

    tabs.add(
      _HomeTab(
        title: "Profile",
        screen: const ProfileScreen(),
        navItem: createItem("Profile", "assets/images/profile.png"),
        actions: (ctx) => [
          setIconStyle(
            ctx,
            icon: Icons.settings,
            onTap: () async {
              bool result = await checkConnectivity();
              if (result && ctx.mounted) {
                Navigator.push(
                  ctx,
                  MaterialPageRoute(
                    builder: (context) => const ChangePasswordScreen(),
                  ),
                );
              } else {
                customToast(AppColors.connectError);
              }
            },
          ),
        ],
      ),
    );

    return tabs;
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final tabs = _buildTabs(context, width);

    // Ensure index is valid
    if (_selectedIndex >= tabs.length) {
      _selectedIndex = 0;
    }

    return Scaffold(
      appBar: _buildAppBar(context, tabs),
      body: _loading ? const Skeletonizer(child: DummyMapScreen()) : Center(child: tabs[_selectedIndex].screen),
      bottomNavigationBar: _buildBottomNavBar(context, tabs),
    );
  }

  PreferredSizeWidget? _buildAppBar(BuildContext context, List<_HomeTab> tabs) {
    if (_selectedIndex >= tabs.length || !tabs[_selectedIndex].hasAppBar || _loading) {
      return null;
    }

    final currentTab = tabs[_selectedIndex];
    final double height = MediaQuery.of(context).size.height;

    return AppBar(
      title: Text(currentTab.title, style: setAppBarStyle(context)),
      centerTitle: false,
      automaticallyImplyLeading: false,
      leadingWidth: MediaQuery.of(context).size.width * 0.10,
      toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
      actions: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (currentTab.actions != null) ...currentTab.actions!(context),
            _buildNotificationIcon(context),
            const SizedBox(width: 15),
          ],
        )
      ],
    );
  }

  Widget _buildNotificationIcon(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return InkWell(
      onTap: () async {
        var result = await checkConnectivity();
        if (!result) {
          connectionToast(context);
          return;
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const NotificationScreen(fromNotification: false),
          ),
        ).then((_) {
          if (mounted) {
            setState(() {
              totalNotifications = 0;
            });
          }
        });
      },
      child: Stack(
        children: [
          const Icon(Icons.notifications),
          if (totalNotifications > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                height: responsiveUi().adjustWidth(width) * 0.035,
                width: responsiveUi().adjustWidth(width) * 0.035,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.black,
                ),
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: FittedBox(
                      child: Text("$totalNotifications"),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context, List<_HomeTab> tabs) {
    final navItems = tabs.map((tab) => tab.navItem).toList();

    if (_loading) {
      return Skeletonizer(
        child: BottomNavigationBar(
          items: navItems,
          currentIndex: _selectedIndex,
          selectedItemColor: AppColors.menuIconColor,
          type: BottomNavigationBarType.fixed,
          selectedFontSize: setBottomBarTextStyle(context),
          unselectedFontSize: setBottomBarTextStyle(context),
          onTap: (val) {},
        ),
      );
    }

    return BottomNavigationBar(
      items: navItems,
      currentIndex: _selectedIndex,
      selectedItemColor: AppColors.menuIconColor,
      onTap: _onItemTapped,
      type: BottomNavigationBarType.fixed,
      selectedFontSize: setBottomBarTextStyle(context),
      unselectedFontSize: setBottomBarTextStyle(context),
    );
  }
}
