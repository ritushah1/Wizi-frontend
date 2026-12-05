import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrms/network/network.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../provider/permission/permission_provider.dart';
import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/menu_screens/attendance/Leave Auth/leave_authorization_screen.dart';
import '../screens/menu_screens/attendance/comp_off_auth/comp_off_auth.dart';
import '../screens/menu_screens/attendance/leave_screen.dart';
import '../screens/menu_screens/attendance/work_from_home/wfh_auth/wfh_auth_screen.dart';
import '../screens/menu_screens/skillsets/skillSetsAuthorizationform/skill_sets_auth.dart';
import '../screens/menu_screens/skillsets/skillSetsForm/skillset.dart';
import '../screens/misc/notification_screen.dart';

/// Service to handle navigation from notifications
class NotificationNavigationService {
  final GlobalKey<NavigatorState> navigatorKey;

  NotificationNavigationService({required this.navigatorKey});

  /// Navigate to the appropriate screen based on notification data
  Future<void> navigateFromNotification(Map<String, dynamic> navigationData) async {
    debugPrint('=== NAVIGATE FROM NOTIFICATION ===');
    debugPrint('Navigation Data: $navigationData');

    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool userLoggedIn = prefs.getBool('userlogin') ?? false;
    debugPrint('User logged in: $userLoggedIn');

    if (!userLoggedIn) {
      await _navigateToLogin();
      return;
    }

    // Handle missing screen field from backend
    String? screenIdentifier = navigationData['screen'];
    if (screenIdentifier == null || screenIdentifier.isEmpty) {
      debugPrint('WARNING: No screen identifier in notification data - navigating to home');
      await _navigateToHome();
      return;
    }

    String screenName = _getPermissionName(screenIdentifier);
    debugPrint('Screen identifier: $screenIdentifier');
    debugPrint('Permission name: $screenName');

    bool shouldRoute = await _loadPermissionData(screenName);
    debugPrint('Has permission to route: $shouldRoute');

    if (shouldRoute) {
      debugPrint('Routing to screen: $screenIdentifier');
      Network().setCurrentMenuPermission(
        screenName,
      );
      await _routeToScreen(navigationData, prefs);
    } else {
      debugPrint('No permission - navigating to home screen');
      await _navigateToHome();
    }
    debugPrint('=== END NAVIGATE FROM NOTIFICATION ===\n');
  }

  /// Load permission data for a given screen
  Future<bool> _loadPermissionData(String permission) async {
    if (permission == "default") {
      return true;
    }

    try {
      BuildContext? validContext = Get.context ?? navigatorKey.currentContext;

      if (validContext == null || !validContext.mounted) {
        debugPrint("Error loading permissions for nav: No valid context available");
        return false;
      }

      var provider = Provider.of<PermissionProvider>(validContext, listen: false);
      await provider.loadPermissionData();

      return provider.masterMenuNames.contains(permission);
    } catch (e) {
      debugPrint("Error loading permissions for nav: $e");
      return false;
    }
  }

  /// Get permission name from screen identifier
  String _getPermissionName(String screenTitle) {
    switch (screenTitle) {
      case 'chat':
      case 'announcement':
        return "default";
      case 'visit':
        return 'Visit';
      case 'leave':
        return 'LeaveApplication';
      case 'leaveauth':
        return 'LeaveAuthRequest';
      case 'expense':
        return 'Expense';
      case 'expenserequest':
        return 'ExpenseRequest';
      case 'gatepass':
        return 'MyGatePass';
      case 'gatepassadmin':
        return 'GatePassEntry';
      case 'task':
        return 'MyTask';
      case 'tour':
        return 'Tour';
      case 'myskillset':
        return 'MySkillSetsForm';
      case 'skillsetAuth':
        return 'SkillSetsFormAuthorization';
      case 'ticketraise':
      case 'ticketstatus':
        return 'Ticket';
      case 'hrpreboarding':
        return 'HRPre-BoardingRequest';
      case 'preboarding':
        return 'UserPre-BoardingRequest';
      case 'coffauth':
        return 'CompensatoryOffAuthorization';
      case 'workFromHome':
        return 'WorkFromHomeAuthorization';
      case 'loan':
        return 'LoanAuthorization';
      case 'PerformanceImprovementPlanRequest':
        return 'PerformanceImprovementPlanRequest';
      default:
        return "";
    }
  }

  /// Route to the appropriate screen based on notification screen type
  Future<void> _routeToScreen(Map<String, dynamic> navigationData, SharedPreferences prefs) async {
    debugPrint('Routing to screen: ${navigationData['screen']}');

    switch (navigationData['screen']) {
      case 'chat':
        await _handleChatNavigation(navigationData, prefs);
        break;

      case 'announcement':
        await _navigateTo(const NotificationScreen(fromNotification: true));
        break;
      case 'leave':
        await _navigateTo(const LeaveScreen(fromNotification: true));
        break;

      case 'leaveauth':
        await _navigateTo(const Leave_Authorization(fromNotification: true));
        break;

      case 'myskillset':
        await _navigateTo(const SkillSetsScreen(fromNotification: true));
        break;

      case 'skillsetAuth':
        await _navigateTo(const SkillSetsAuthorizationForm(fromNotification: true));
        break;
      case 'coffauth':
        await _navigateTo(const CompensatoryOffAuthScreen(fromNotification: true));
        break;

      case 'workFromHome':
        await _navigateTo(const WfhAuthScreen(fromNotification: true));
        break;
      default:
        await _navigateToHome();
        break;
    }
  }

  /// Handle special navigation logic for chat
  Future<void> _handleChatNavigation(Map<String, dynamic> navigationData, SharedPreferences prefs) async {
    BuildContext? validContext = Get.context ?? navigatorKey.currentContext;

    if (validContext != null && validContext.mounted) {
      var provider = Provider.of<PermissionProvider>(validContext, listen: false);
      await provider.updatePermission();

      if (provider.chatVisiblePermission) {
        await prefs.setBool('fromChat', true);
        await prefs.setInt('ChatSenderUserId', int.parse(navigationData['senderID']));
        await _navigateTo(const HomeScreen(navIndex: 2));
      } else {
        await _navigateToHome();
      }
    } else {
      await _navigateToHome();
    }
  }

  /// Navigate to a specific widget screen
  Future<void> _navigateTo(Widget screen) async {
    await navigatorKey.currentState?.pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => screen),
      (Route<dynamic> route) => false,
    );
  }

  /// Navigate to home screen
  Future<void> _navigateToHome() async {
    BuildContext? validContext = Get.context ?? navigatorKey.currentContext;
    if (validContext != null && validContext.mounted) {
      var provider = Provider.of<PermissionProvider>(validContext, listen: false);
      await provider.updatePermission();
    }

    await _navigateTo(const HomeScreen(navIndex: 0));
  }

  /// Navigate to login screen
  Future<void> _navigateToLogin() async {
    await _navigateTo(const LogInScreen());
  }
}
