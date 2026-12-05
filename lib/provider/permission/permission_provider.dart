import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/models/auth/login_model.dart';
import 'package:hrms/models/master_menu_permission_model.dart';
import 'package:hrms/network/network.dart';
import '../../base/app_colors.dart';
import '../../base/constants.dart';
import '../../main.dart';

class PermissionProvider with ChangeNotifier {
  // State variables
  bool isListView = false; // Default to grid view
  bool _viewPreferenceLoaded = false;

  // Permission visibility states
  bool chatVisiblePermission = false;
  bool aiChatbotVisiblePermission = false;
  bool birthDayVisiblePermission = false;
  bool hrDashboardVisible = false;
  bool attendanceInsightsVisible = false;
  bool workAnniversaryVisiblePermission = false;
  bool leaveApplicationVisible = false;
  bool attendanceCorrectionVisible = false;
  bool workFromHomeVisible = false;
  bool outdoorDutyVisible = false;
  bool shortLeaveVisible = false;
  bool sentimentVisible = false;
  bool teamListVisible = false;
  bool sendBirthdayWishVisible = false;
  bool sendWorkAnniversaryWishVisible = false;

  static const String createPermission = 'Create';
  // Permission keys
  static const String leavePermission = 'LeaveApplication';
  static const String attendanceCorrectionPermission = 'AttendanceCorrectionRequest';
  static const String workFromHomePermission = 'MyWorkFromHome';
  static const String outdoorDutyPermission = 'MyOutdoorDuty';
  static const String chatPermission = 'Chat';
  static const String aiChatbotPermission = 'AiChatbot';
  static const String hrDashboardPermission = 'HrDashboard';
  static const String attendanceInsightsPermission = 'AttendanceInsights';
  static const String birthDayPermission = 'BirthdayList';
  static const String workAnniversaryPermission = 'WorkAnniversaryList';
  static const String shortLeavePermission = 'MyShortLeaveApplication';
  static const String sentimentPermission = 'MySentiment';
  static const String teamListPermission = 'TeamList';
  static const String sendBirthdayWishPermission = 'SendBirthdayWish';
  static const String sendWorkAnniversaryWishPermission = 'SendWorkAnniversaryWish';

  // Permissions data
  Future<MasterMenuPermissionModel>? objPermissions;
  List<String> masterMenuNames = [];

  /// Toggles list view state and saves to SharedPreferences
  void updateListView() async {
    isListView = !isListView;
    notifyListeners();
    await _saveViewPreference();
  }

  /// Saves the view preference to SharedPreferences
  Future<void> _saveViewPreference() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('isListView', isListView);
    } catch (e) {
      print("Error saving view preference: $e");
    }
  }

  /// Loads the view preference from SharedPreferences
  Future<void> loadViewPreference() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      bool? savedPreference = prefs.getBool('isListView');
      if (savedPreference != null) {
        isListView = savedPreference;
        notifyListeners();
      }
    } catch (e) {
      print("Error loading view preference: $e");
    }
  }

  /// Updates the permission data for notifications
  void updatePermissionForNotification(MasterMenuPermissionModel obj) {
    objPermissions = Future(() => obj);
    notifyListeners();
  }

  checkPermissionFromLogin(List<Permission>? permission) async {
    List<MasterMenuData> stringPermissions = [];
    if (permission != null) {
      permission.forEach((element) {
        if (element.formMaster != null) {
          stringPermissions
              .add(MasterMenuData(formName: element.formMaster?.formName ?? '', operationName: [createPermission]));
        }
      });
    }

    objPermissions =
        Future(() => MasterMenuPermissionModel(data: stringPermissions, master: [], message: '', status: 200));
  }

  /// Resets all permission visibility states
  void resetPermissions() {
    chatVisiblePermission = false;
    aiChatbotVisiblePermission = false;
    birthDayVisiblePermission = false;
    hrDashboardVisible = false;
    attendanceInsightsVisible = false;
    workAnniversaryVisiblePermission = false;
    leaveApplicationVisible = false;
    attendanceCorrectionVisible = false;
    workFromHomeVisible = false;
    outdoorDutyVisible = false;
    shortLeaveVisible = false;
    sentimentVisible = false;
    teamListVisible = false;
    sendBirthdayWishVisible = false;
    sendWorkAnniversaryWishVisible = false;

    // Clear current menu permission
    Network.currentPermission = '';
  }

  /// Updates permissions from the server or cache
  Future<void> updatePermission({bool forceUpdate = false}) async {
    resetPermissions();
    await loadPermissionData(forceUpdate: forceUpdate);
    notifyListeners();
  }

  /// Calls API to fetch master menu permissions
  Future<void> callMasterPermission(String url, String body) async {
    objPermissions = null;
    objPermissions = Network().getMasterMenuPermission(url, body);
    await updatePermission();
    notifyListeners();
  }

  /// Loads permission data and updates visibility states
  Future<void> loadPermissionData({bool forceUpdate = false}) async {
    try {
      // Load view preference on first call
      if (!_viewPreferenceLoaded) {
        await loadViewPreference();
        _viewPreferenceLoaded = true;
      }

      // Try loading from local first
      if (objPermissions == null) {
        var localData = await loadPermissionsFromLocal();
        if (localData != null) {
          objPermissions = Future.value(localData);
          if (localData.master != null) {
            masterMenuNames = localData.master!;
          }
          await applyPermissions(localData.data ?? []);
          notifyListeners();
        }
      }

      // If we have data (from local or state) AND we don't want to force update, skip network
      if (objPermissions != null && !forceUpdate) {
        return;
      }

      var result = await checkConnectivity();
      if (result) {
        SharedPreferences prefs = await SharedPreferences.getInstance();
        String? userMasterID = prefs.getString('userid');

        if (userMasterID != null) {
          await fetchMasterPermissions(userMasterID);
        }
      } else {
        // customToast(AppColors.connectError); // Optional: warn offline
      }
    } catch (e) {
      resetPermissions();
    }
  }

  /// Fetches master permissions from the server
  Future<void> fetchMasterPermissions(String userId) async {
    try {
      String url = "${AppColors.baseURL}$masterMenuPermissionUrl";
      var body = {"userMasterID": userId};

      objPermissions = Network().getMasterMenuPermission(url, jsonEncode(body));
      final resp = await objPermissions;

      if (resp?.status == 200) {
        // Handle operation-specific visibility
        await applyPermissions(resp?.data ?? []);

        // Update master list and save
        if (resp?.master != null) {
          masterMenuNames = resp!.master!;
        }
        await savePermissionsToLocal(resp!);

        notifyListeners();
      } else {
        customToast(resp?.message ?? "Failed to fetch permissions");
      }
    } catch (e) {
      print("Permission fetch error: ${e.toString()}");
    }
  }

  Future<void> savePermissionsToLocal(MasterMenuPermissionModel data) async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String jsonString = jsonEncode(data.toJson());
      await prefs.setString('saved_permissions', jsonString);
    } catch (e) {
      print("Error saving permissions locally: $e");
    }
  }

  Future<MasterMenuPermissionModel?> loadPermissionsFromLocal() async {
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? jsonString = prefs.getString('saved_permissions');
      if (jsonString != null) {
        return MasterMenuPermissionModel.fromJson(jsonDecode(jsonString));
      }
    } catch (e) {
      print("Error loading local permissions: $e");
    }
    return null;
  }

  Future<void> applyPermissions(List<MasterMenuData> data) async {
    data.forEach((value) {
      final form = value.formName;
      final ops = value.operationName ?? [];

      if (form == leavePermission && ops.contains(createPermission)) {
        leaveApplicationVisible = true;
      }
      if (form == attendanceCorrectionPermission && ops.contains(createPermission)) {
        attendanceCorrectionVisible = true;
      }
      if (form == workFromHomePermission && ops.contains(createPermission)) {
        workFromHomeVisible = true;
      }
      if (form == outdoorDutyPermission && ops.contains(createPermission)) {
        outdoorDutyVisible = true;
      }
      if (form == shortLeavePermission && ops.contains(createPermission)) {
        shortLeaveVisible = true;
      }
      if (form == sentimentPermission && ops.contains(createPermission)) {
        sentimentVisible = true;
      }
      if (form == chatPermission) {
        chatVisiblePermission = true;
      }
      if (form == aiChatbotPermission) {
        aiChatbotVisiblePermission = true;
      }
      if (form == teamListPermission) {
        teamListVisible = true;
      }
      if (form == hrDashboardPermission) {
        hrDashboardVisible = true;
      }
      if (form == attendanceInsightsPermission) {
        attendanceInsightsVisible = true;
      }
      if (form == birthDayPermission) {
        birthDayVisiblePermission = true;
      }
      if (form == workAnniversaryPermission) {
        workAnniversaryVisiblePermission = true;
      }
      if (form == sendBirthdayWishPermission && ops.contains(createPermission)) {
        sendBirthdayWishVisible = true;
      }
      if (form == sendWorkAnniversaryWishPermission && ops.contains(createPermission)) {
        sendWorkAnniversaryWishVisible = true;
      }
    });
  }
}
