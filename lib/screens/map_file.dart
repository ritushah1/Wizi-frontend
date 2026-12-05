import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:ui' as ui;
import 'package:app_settings/app_settings.dart';
import 'package:hrms/custom_widgets/map_file_components/punch_card_widget.dart';
import 'package:hrms/models/misc/acceptance_document_model.dart';
import 'package:hrms/models/misc/user_working_hrs_model.dart' as uw;
import 'package:intl/intl.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:hrms/custom_widgets/misc_dialog/alert_dialog.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/dashboard.dart';
import 'package:hrms/models/immediate_my_team/immediate_my_team.dart' as Immediate;
import 'package:hrms/models/misc/punch_branch_model.dart' as pb;
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/home/home_screen_provider.dart';
import 'package:hrms/provider/home/tab_provider.dart';
import 'package:hrms/custom_widgets/map_file_components/anniversary_wish_screen/anniversary_wish_screen.dart';
import 'package:hrms/custom_widgets/map_file_components/birthday_wish_screen/birthday_wish_screen.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/custom_widgets/map_file_components/anniversary_wish_screen/anniversary_screen.dart';
import 'package:hrms/screens/misc/attendance_insight/attendance_insight_screen.dart';
import 'package:hrms/custom_widgets/map_file_components/birthday_wish_screen/birthday_screen.dart';

import 'package:hrms/custom_widgets/map_file_components/my_team_widget.dart';
import 'package:hrms/custom_widgets/map_file_components/birthday_widget.dart';
import 'package:hrms/custom_widgets/map_file_components/anniversary_widget.dart';
import 'package:hrms/custom_widgets/map_file_components/sentiment_bubble_widget.dart';
import 'package:hrms/custom_widgets/map_file_components/home_app_bar_actions.dart';

import 'package:hrms/custom_widgets/map_file_components/biometric_details_dialog.dart';
import 'package:hrms/custom_widgets/map_file_components/punch_status_bar_widget.dart';

import 'package:hrms/screens/punch_flow_mixin.dart';
import 'package:hrms/custom_widgets/misc_dialog/document_acceptance_dialog.dart';

import 'package:hrms/screens/misc/tf_lite.dart';
import 'package:info_popup/info_popup.dart';

import 'package:package_info_plus/package_info_plus.dart';

import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:store_redirect/store_redirect.dart';
import '../../mixins/connectivity_mixin.dart';

import '../base/constants.dart';
import '../base/navigation_route_constants.dart';
import '../base/session_expire_alert.dart';
import '../custom_widgets/calender.dart';
import '../custom_widgets/dummy_calender.dart';
import '../custom_widgets/misc/custom_button.dart';
import '../custom_widgets/misc/custom_home_title.dart';
import '../models/NewBirthdayModel.dart' as te;
import '../models/WorkAnniversaryModel.dart' as we;
import '../models/attendance_status_model.dart';
import '../models/misc/notification_count_model.dart';
import '../provider/permission/field_visibility_provider.dart';
import '../provider/permission/permission_provider.dart';
import '../responsive_ui/responsive_ui.dart';
import 'misc/Hr_dashboard/profile_status_hr_dashboard.dart';

final scaffoldKey = GlobalKey(debugLabel: "HomeScreenKey");

class MapScreen extends StatefulWidget {
  final bool hrDashboardVisible;
  final bool attendanceInsightVisible;
  final bool birthDayVisiblePermission;
  final bool workAnniversaryVisiblePermission;
  final bool sentimentVisiblePermission;
  final bool myTeamListVisiblePermission;
  const MapScreen({
    Key? key,
    required this.hrDashboardVisible,
    required this.attendanceInsightVisible,
    required this.birthDayVisiblePermission,
    required this.workAnniversaryVisiblePermission,
    required this.sentimentVisiblePermission,
    required this.myTeamListVisiblePermission,
  }) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver, ConnectivityMixin, PunchFlowMixin {
  static const String _myTeamCacheKey = 'my_team_data';
  TabController? _tabController;

  bool loading = false;
  List<Immediate.Child> immediateMyTeam = [];
  Immediate.Data? immediateUserData;
  List<pb.Data> branchs = [];
  GoogleMapController? mapController;
  late Uint8List customMarker;
  Future<Dashboard>? dashboardResponse;
  AnimationController? animationController;
  late Animation<double> animation;
  var value = 0.0;
  Color onColor = Colors.green;
  Color offColor = Colors.red;
  IconData onIcon = Icons.arrow_forward;
  IconData offIcon = Icons.arrow_back;
  bool isFaceAttendance = false;
  String direction = '';
  String? punchInOutLocation = "";
  var punchInTime;
  var punchOutTime;
  bool isContinuePunchEnable = true;
  bool isPermissionDialogOpen = false;
  bool isCheckPermissionCalled = false;
  String? singlemultiplepunchinpuchout = "";
  int faceStatus = 0; // 1 no recognition // 2 - recognition
  List<te.Data> dataList = [];

  List<we.Data> WorkAnniversaryList = [];

  // UI States
  UiState _birthdayState = UiState.initializing;
  UiState _anniversaryState = UiState.initializing;
  UiState _teamState = UiState.initializing;

  bool isInternetEnable = true;
  bool faceSelfieVerification = false;
  bool rawPunchInRemarks = false;
  @override
  bool get punchInRemarks {
    final bool isContinueEnabled =
        isContinuePunchEnable && isContinuePunchEnableFromAttendanceStatus && singlemultiplepunchinpuchout != 'Single';
    final inputType = isContinueEnabled ? continuePunchInInputType : punchInInputType;
    return rawPunchInRemarks || inputType == "remarks";
  }

  bool punchOutRemarks = false;
  @override
  String? punchInInputType;
  @override
  String? punchOutInputType;
  @override
  String? continuePunchInInputType;
  @override
  int? policyCompanyMasterID;
  String isBiometric = "-1"; // 1 = true , 0 = false ,-1 = default
  String bioMetricSerialNo = '';
  String bioMetricCode = '';
  bool isContinuePunchEnableFromAttendanceStatus = false;
  bool showUserWorkingHours = false;
  final TextEditingController remarkController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Network.currentPermission = "";
    // Animation setup
    animationController = AnimationController(
      vsync: this,
      lowerBound: 0.0,
      upperBound: 1.0,
      duration: const Duration(seconds: 1),
    );
    animation = CurvedAnimation(
      parent: animationController!,
      curve: Curves.easeInOut,
    );
    animationController?.addListener(() {
      if (mounted) {
        setState(() => value = animation.value);
      }
    });

    // Tab controller
    try {
      final tabCount = [
        true,
        widget.hrDashboardVisible,
        widget.attendanceInsightVisible,
      ].where((e) => e).length;

      _tabController = TabController(length: tabCount, vsync: this);

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<TabState>().setTab(0);
        }
      });

      _tabController!.animation!.addListener(() {
        final animValue = _tabController!.animation!.value;

        // Determine the nearest tab index
        final index = animValue.round();

        // Update provider only when tab actually changes
        if (index != context.read<TabState>().selectedTab) {
          context.read<TabState>().setTab(index);
        }
      });
    } catch (e) {
      debugPrint(e.toString());
    }
    WidgetsBinding.instance.addObserver(this);
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      showUserWorkingHours = prefs.getBool('showUserWorkingHours') ?? false;

      final connection = await checkConnectivity(force: true);
      if (connection) {
        debugPrint("[InitState] Internet check passed");
        if (mounted) {
          setState(() {
            loading = true;
            isInternetEnable = true;
          });
        }
        await initLoad();
      } else {
        debugPrint("[InitState] Internet check failed");
        setState(() {
          loading = false;
          isInternetEnable = false;
        });
        Future.delayed(const Duration(seconds: 1), () async {
          if (!mounted || isInternetEnable) return;

          final retry = await checkInternetConnectivity(force: true);
          if (retry) {
            await connectionRestore();
          }
        });
      }
    });
  }

  @override
  void dispose() {
    animationController?.dispose();
    remarkController.dispose();
    mapController?.dispose();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Future<void> onConnectionRestored() async {
    connectionRestore();
  }

  Future<void> connectionRestore() async {
    if (!mounted) return;

    // ✅ Only restore when UI is offline
    if (isInternetEnable) return;

    final connection = await checkInternetConnectivity(force: true);
    if (!connection || !mounted) return;

    setState(() {
      loading = true;
      isInternetEnable = true;
    });

    await initLoad();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    // Immediately expire the punch dialog when the app goes to background on iOS.
    // This prevents users from bypassing the 60-second limit on iOS
    // (iOS suspends Timer.periodic when backgrounded) and also prevents
    // the resume API calls from breaking the dialog's action buttons.
    if (state == AppLifecycleState.paused) {
      if (Platform.isIOS) {
        if (isPunchDialogOpen) {
          onPunchTimeout?.call();
        }
      }
    }

    if (state == AppLifecycleState.resumed) {
      // Skip heavy operations if the punch dialog is still open — the
      // timeout callback above will have already expired it, but the
      // dialog may not have been dismissed yet by the time resumed fires.
      if (isPunchDialogOpen) return;

      if (isCheckPermissionCalled && !isPermissionDialogOpen) {
        checkPermission();
      }

      checkPreciseLocation();
      if (wasOffline) {
        await connectionRestore();
      } else {
        Future.delayed(
          const Duration(seconds: 1),
          () {
            attendanceStatusApiCall();
          },
        );
      }
    }
  }

  Future<void> initLoad() async {
    try {
      final homeProvider = Provider.of<HomeScreenProvider>(context, listen: false);
      customMarker = await getBytesFromAsset(path: 'assets/images/company.png', width: 90);
      homeProvider.setCustomMarker(customMarker);
      await load();
    } catch (e, st) {
      debugPrint("initLoad error: $e\n$st");
    }
  }

  Future<void> load() async {
    if (mounted) {
      setState(() => loading = true);
    }
    attendanceStatusApiCall();
    if (widget.myTeamListVisiblePermission) loadMyTeam();
    Future.wait([
      getUserInboxList().catchError((e) => debugPrint("Inbox failed: $e")),
      if (widget.birthDayVisiblePermission) _loadBirthdateData(),
      if (widget.workAnniversaryVisiblePermission) getAnniversaryList(),
      if (widget.sentimentVisiblePermission) fetchSentiment().catchError((e) => debugPrint("Sentiment failed: $e")),
      getNotificationCount().catchError((e) => debugPrint("Notifications failed: $e")),
      getAcceptanceDocument().catchError((e) => debugPrint("Acceptance failed: $e")),
      getUserBranches().catchError((e) => debugPrint("Branches failed: $e")),
    ]);
    await getFirebaseToken();
    await dashboardChecks();
    if (showUserWorkingHours) getUserTimeLog().catchError((e) => debugPrint("UserLogs failed: $e"));
    if (mounted) {
      setState(() => loading = false);
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _updateWidgetHeight();
    });
  }

  bool showLoader = false;

  static const String _birthdayCacheKey = 'birthday_data';
  static const String _anniversaryCacheKey = 'anniversary_data';

  Future<void> _loadBirthdateData() async {
    if (mounted) setState(() => _birthdayState = UiState.loading);

    // 2. Fetch from network
    var connection = await checkConnectivity();
    if (connection) {
      String url = AppColors.baseURL + getbirthdaywish;
      Network().getBirthdayList(url).then((response) {
        if (response.status == 200) {
          if (mounted) {
            setState(() {
              dataList.clear();
              List<te.Data> filteredList = [];
              for (var element in response.data ?? []) {
                if (element.day == "Today") filteredList.add(element);
              }
              dataList = filteredList;
              _birthdayState = dataList.isNotEmpty ? UiState.ready : UiState.empty;
            });
          }
        } else {
          if (mounted && dataList.isEmpty) setState(() => _birthdayState = UiState.empty);
        }
      }).catchError((e) {
        debugPrint("Birthday failed: $e");
        if (mounted && dataList.isEmpty) setState(() => _birthdayState = UiState.empty);
      });
    } else {
      if (mounted && dataList.isEmpty) setState(() => _birthdayState = UiState.empty);
    }
  }

  Future<void> getAnniversaryList() async {
    if (mounted) setState(() => _anniversaryState = UiState.loading);

    // 2. Fetch from network
    var connection = await checkConnectivity();
    if (connection) {
      String anniversaryUrl = AppColors.baseURL + workAnniversaryUrl;
      Network().getAnniversaryList(anniversaryUrl).then((resp) async {
        if (resp.status == 200) {
          if (mounted) {
            setState(() {
              WorkAnniversaryList.clear();
              List<we.Data> filteredList = [];
              for (var data in resp.data ?? []) {
                if (data.day == 'Today') filteredList.add(data);
              }
              WorkAnniversaryList = filteredList;
              _anniversaryState = WorkAnniversaryList.isNotEmpty ? UiState.ready : UiState.empty;
            });
          }
        } else {
          if (mounted && WorkAnniversaryList.isEmpty) setState(() => _anniversaryState = UiState.empty);
        }
      }).catchError((e) {
        debugPrint("Anniversary failed: $e");
        if (mounted && WorkAnniversaryList.isEmpty) setState(() => _anniversaryState = UiState.empty);
      });
    } else {
      if (mounted && WorkAnniversaryList.isEmpty) setState(() => _anniversaryState = UiState.empty);
    }
  }

  Future<void> getUserBranches() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? saved = prefs.getStringList('branches');
    if (saved != null && saved.isNotEmpty) {
      debugPrint("Branches loaded from SharedPreferences, API not called.");
      return;
    }
    debugPrint("No branches in prefs. Calling API...");
    String? userid = prefs.getString("userid");
    String url = "${AppColors.baseURL}empbranch/v1/getEmployeeBranchByAttendacePolicy/$userid";

    Network.getRequest<pb.PunchBranchModel>(
      url: url,
      fromJson: (json) => pb.PunchBranchModel.fromJson(json),
      passedCurrentPermission: "",
    ).then((resp) async {
      if (resp.data != null && resp.data!.isNotEmpty) {
        saveBranchListToPrefs(resp.data ?? []);
      }
    }).catchError((e) {
      debugPrint("Error :  ${e.toString()}");
    });
  }

  uw.Data? userWorkingHoursData;

  Future<void> getUserTimeLog() async {
    String url = "${AppColors.baseURL}attendanceTransaction/v1/userCompletedWorkingHours";

    Network.postRequest<uw.UserWorkingHoursModel>(
      url: url,
      fromJson: (json) => uw.UserWorkingHoursModel.fromJson(json),
      body: jsonEncode({}),
      passedCurrentPermission: "",
    ).then((resp) async {
      if (resp.data != null) {
        userWorkingHoursData = resp.data;
      }
      setState(() => loading = false);
    }).catchError((e) {
      debugPrint("Error :  ${e.toString()}");
    });
  }

  void _populateMyTeamList(Immediate.Data data) {
    immediateMyTeam.clear();
    immediateUserData = data;

    for (final element in data.child ?? []) {
      final alreadyExists = immediateMyTeam.any(
        (item) => item.userMasterID == element.userMasterID,
      );
      if (!alreadyExists) {
        immediateMyTeam.add(element);
      }
    }
  }

  Future<void> loadMyTeam() async {
    if (immediateUserData != null) {
      if (mounted) setState(() => _teamState = UiState.ready);
    } else {
      if (mounted) setState(() => _teamState = UiState.loading);
    }

    try {
      final hasConnection = await checkConnectivity();
      if (!hasConnection) {
        if (immediateUserData == null && mounted) setState(() => _teamState = UiState.empty);
        return;
      }

      if (_teamState == UiState.ready && mounted) {
        setState(() => _teamState = UiState.refreshing);
      }

      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('userid') ?? '';

      final url = '${AppColors.baseURL}reportTo/v1/reportstoImmediateChild?$paramUserMasterId=$userId';

      final resp = await Network.getRequest<Immediate.ImmediateMyTeamModel>(
        url: url,
        fromJson: (json) => Immediate.ImmediateMyTeamModel.fromJson(json),
        passedCurrentPermission: "",
      );

      if (resp.status == 200) {
        if (resp.data != null) {
          _populateMyTeamList(resp.data!);
          if (mounted) setState(() => _teamState = UiState.ready);
        } else {
          if (mounted) setState(() => _teamState = UiState.empty);
        }
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
        if (mounted && immediateUserData == null) setState(() => _teamState = UiState.empty);
      } else {
        debugPrint("loadMyTeam failed with status ${resp.status}");
        if (mounted && immediateUserData == null) setState(() => _teamState = UiState.empty);
      }
    } catch (e, st) {
      debugPrint("loadMyTeam error: $e\n$st");
      // Fallback to cache on error
      if (mounted && immediateUserData == null) setState(() => _teamState = UiState.empty);
    }
  }

  bool attendanceLoading = true;

  Future<void> attendanceStatusApiCall() async {
    if (mounted) {
      setState(() {
        attendanceLoading = true;
      });
    }
    try {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userid') ?? '';
      String url = '${AppColors.baseURL}attendanceTransaction/v2/attendancestatus';

      Map req = {paramUserMasterId: userId.toString()};

      punchInTime = prefs.getString('logTimeIn') ?? '';
      punchOutTime = prefs.getString('logTimeOut') ?? '';

      Network.postRequest<AttendanceStatusModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AttendanceStatusModel.fromJson(json),
        passedCurrentPermission: "",
      ).then((resp) async {
        if (resp.status == 200) {
          isContinuePunchEnableFromAttendanceStatus = resp.continuePunchIN ?? false;
          SharedPreferences prefs = await SharedPreferences.getInstance();
          if (resp.data?.inData != null || resp.data?.outData != null) {
            if (resp.data?.inData != null && resp.data?.outData == null) {
              String? dateTime = resp.data?.inData?.logDateTime ?? '';
              punchInOutLocation = resp.data?.inData?.address ?? "";

              if (dateTime != '') {
                punchInTime = DateFormat("dd/MM/yyyy hh:mm a").format(DateTime.parse(dateTime).toLocal());
              } else {
                punchInTime = '';
              }
              prefs.setString('logTimeIn', punchInTime);
              prefs.setString('logTimeOut', '');
              punchOutTime = "";
              direction = "out";

              prefs.setString("direction", "out");
            } else {
              if (resp.data?.inData != null) {
                String? dateTime = resp.data?.inData?.logDateTime ?? '';
                if (dateTime != '') {
                  punchInTime = DateFormat("dd/MM/yyyy hh:mm a").format(DateTime.parse(dateTime).toLocal());
                } else {
                  punchInTime = '';
                }
                prefs.setString('logTimeIn', punchInTime);
              }
              String dateTime = resp.data?.outData?.logDateTime ?? "";
              punchInOutLocation = resp.data?.outData?.address ?? "";

              if (dateTime != "") {
                punchOutTime = DateFormat("dd/MM/yyyy hh:mm a").format(DateTime.parse(dateTime).toLocal());
              } else {
                punchOutTime = "Missed Punch Out";
              }
              prefs.setString('logTimeOut', punchOutTime);
              direction = "in";
              prefs.setString("direction", "in");
            }
          } else {
            isContinuePunchEnable = false;
            direction = "in";
            prefs.setString("direction", "in");
          }
          final myProvider = Provider.of<HomeScreenProvider>(context, listen: false);
          myProvider.setMapReadyLoader(false);

          if (mounted) {
            setState(() {
              attendanceLoading = false;
            });
          }
          setAnimationDirection();
          if (resp.userFaces != null && resp.userFaces!.isNotEmpty) {
            await FaceStorage.savePath(resp.userFaces!.first);
            try {
              if (resp.facePhotoArray != null &&
                  resp.facePhotoArray!.isNotEmpty &&
                  resp.facePhotoArray!.length == AppColors.faceEmbeddingSize) {
                final facePhotoArray = resp.facePhotoArray!.map((e) => double.parse(e.toString())).toList();
                await FaceStorage.saveEmbedding(facePhotoArray);
              }
            } catch (e) {
              debugPrint("Error in saving face image path: $e");
            }
          } else {
            await FaceStorage.clear();
          }

          if (immediateUserData != null && immediateUserData!.currentUser != null) {
            final trans = Immediate.AttendanceTransactions(
              inDatetime: resp.data?.inData?.logDateTime,
              outDateTime: resp.data?.outData?.logDateTime,
            );
            immediateUserData!.currentUser!.attendanceTransactions = [trans];

            final teamModel = Immediate.ImmediateMyTeamModel(
              status: 200,
              data: immediateUserData,
              childCount: immediateMyTeam.length,
            );
            if (mounted) setState(() {});
          }
          setState(() {
            attendanceLoading = false;
          });
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            attendanceLoading = false;
          });
        }
        debugPrint('Attendance Status Error: $e');
        if (mounted) {
          customToast(AppColors.baseError);
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          attendanceLoading = false;
        });
      }
      debugPrint("Attendance Status in $e");
    }
  }

  Future<void> dashboardChecks() async {
    if (mounted) {
      setState(() {
        loading = true;
      });
    }

    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      final deviceInfo = DeviceInfoPlugin();

      String version = packageInfo.version;
      String appbuild = packageInfo.buildNumber;
      String deviceType = "";
      String operatingSystem = "";
      String deviceModel = "";

      if (Platform.isAndroid) {
        version = version + appbuild;
        deviceType = 'android';

        final android = await deviceInfo.androidInfo;
        operatingSystem = "Android ${android.version.release}";
        deviceModel = "${android.manufacturer} ${android.model} (${android.device})";

        debugPrint("Android - $version | $operatingSystem | $deviceModel");
      } else if (Platform.isIOS) {
        deviceType = 'ios';
        final ios = await deviceInfo.iosInfo;
        operatingSystem = "iOS ${ios.systemVersion}";
        deviceModel = "Apple ${ios.utsname.machine}"; // Example: iPhone14,3

        debugPrint("iOS - $version | $operatingSystem | $deviceModel");
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userid') ?? '';
      String token = prefs.getString('refreshToken') ?? "";
      String url = '${AppColors.baseURL}auth/v1/dashboardcheck';

      Map req = {
        paramUserMasterId: userId.toString(),
        "deviceType": deviceType,
        "appVersion": version,
        "FirebaseToken": token,
        "deviceModel": deviceModel,
        "operatingSystem": operatingSystem,
      };

      dashboardResponse = Network.postRequest<Dashboard>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => Dashboard.fromJson(json),
        passedCurrentPermission: "",
      );

      await dashboardResponse?.then((response) async {
        if (response.status == 200) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('tracking', response.data.tracking ?? false);
          bool setStatusMonitoring = response.data.statusMonitoring == 1 ? true : false;
          await prefs.setBool('userStatusMonitoring', setStatusMonitoring);
          faceStatus = response.data.attendancepolicy?.selfieWithFaceDetection ?? 0;
          faceSelfieVerification = faceStatus == 0 ? false : true;
          punchInInputType = response.data.punchInInputType ?? response.data.attendancepolicy?.punchInInputType;
          punchOutInputType = response.data.punchOutInputType ?? response.data.attendancepolicy?.punchOutInputType;
          continuePunchInInputType =
              response.data.continuePunchInInputType ?? response.data.attendancepolicy?.continuePunchInInputType;
          policyCompanyMasterID = response.data.attendancepolicy?.companyMasterID;
          rawPunchInRemarks = response.data.punchInRemarks ?? false;
          punchOutRemarks = (response.data.punchOutRemarks ?? false) || punchOutInputType == "remarks";
          //save customize profile fields
          final List<String> fieldsFromApi = response.data.customizeProfileFields ?? [];
          context.read<ProfileFieldsProvider>().saveVisibleFields(fieldsFromApi);

          if (response.data.attendancepolicy?.selfieAttendance != null) {
            isFaceAttendance = response.data.attendancepolicy?.selfieAttendance == 1 ? true : false;
          }

          await prefs.setInt('expensesubmittedindays', response.data.expensesubmittedindays ?? 0);

          await prefs.setString('attendanceInForm', response.data.attendancepolicy?.attendanceInMobile ?? "InOut");
          isBiometric = response.data.attendanceFrom == 'biometric' ? '1' : "0";
          await prefs.setBool(
              'useLocalCalenderData',
              response.data.biometricSerialNo != null && response.data.biometricSerialNo.toString().trim() != ""
                  ? false
                  : true);
          bioMetricSerialNo = response.data.biometricSerialNo ?? '';
          bioMetricCode = response.data.biometricCode ?? '';
          singlemultiplepunchinpuchout = response.data.attendancepolicy!.singleMultiplePunchInPunchOut.toString();
          showUserWorkingHours = response.data.attendancepolicy!.showHomeWorkingHours ?? false;
          await prefs.setBool('showUserWorkingHours', showUserWorkingHours);
          // Visit customer setting
          String? storedOption = prefs.getString("customer_visibility_option");
          // Fetch from API
          String newOption = response.data.customerListPreference ?? '';
          debugPrint("Current Customer $storedOption - $newOption");
          // Store the new option
          await prefs.setString("customer_visibility_option", newOption);
          if (response.data.tracking == true) {
            prefs.setString('trackingInterval', response.data.trackingInterval ?? '180');
          }
          if (prefs.getBool(isFirstLaunch) == true) {
            double width = MediaQuery.of(context).size.width;
            await showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) => WillPopScope(
                      onWillPop: () async => false,
                      child: AlertDialog(
                        insetPadding: EdgeInsets.symmetric(
                          horizontal: 0.10 * responsiveUi().adjustWidth(width),
                        ),
                        title: Text(
                          Platform.isAndroid ? locationPermissionMsg : IosLocationPermissionMsg,
                          style: TextStyle(
                            fontSize: responsiveUi().adjustWidth(width) / 24,
                          ),
                          textAlign: TextAlign.start,
                        ),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        actions: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              ConstrainedBox(
                                constraints: BoxConstraints(
                                  maxWidth: 0.4 * responsiveUi().adjustWidth(width),
                                ),
                                child: CustomButton(
                                    title: "   Next",
                                    onPressed: () async {
                                      prefs.setBool(isFirstLaunch, false);
                                      Navigator.pop(context);
                                      await checkPermission();
                                    }),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ));
          } else {
            await checkPermission();
          }
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
        } else if (response.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
          SessionExpireAlert().show(context);
        } else if (response.status == 501) {
          showDialog(
              barrierDismissible: false,
              context: context,
              builder: (context) {
                return SingleButtonAlertDialog(
                  onPressed: () {
                    SystemChannels.platform.invokeMethod('SystemNavigator.pop');
                  },
                  text: 'User not found, please contact your company',
                  buttonText: 'Ok',
                );
              });
        } else if (response.status == 401) {
          if (response.message == 'Please subscribe any plan..') {
            showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return SingleButtonAlertDialog(
                    onPressed: () {
                      SystemChannels.platform.invokeMethod('SystemNavigator.pop');
                    },
                    text: 'Not subscribed, Please subscribe any plan',
                    buttonText: 'Ok',
                  );
                });
          } else if (response.message == 'Please update app version.') {
            // showDialog(
            //     barrierDismissible: false,
            //     context: context,
            //     builder: (context) {
            //       return SingleButtonAlertDialog(
            //         onPressed: () {
            //           StoreRedirect.redirect(
            //             androidAppId: AppColors.androidAppId,
            //             iOSAppId: AppColors.iOSAppId,
            //           );
            //         },
            //         text: 'Update available, please update your app',
            //         buttonText: 'Update',
            //       );
            //     });
            customToast('Update available, please update your app');
          } else if (response.message == 'Company is deactivated.') {
            showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return SingleButtonAlertDialog(
                    onPressed: () {},
                    text: 'Company is deactivated, please contact your company.',
                    buttonText: 'Ok',
                  );
                });
          }
        } else {
          customToast(response.message);
        }
      });
    } on SocketException {
      customToast(AppColors.baseError);
    } catch (e) {
      debugPrint('dashboard check error: $e');
      if (mounted) {
        customToast(AppColors.baseError);
      }
    }
  }

  bool showSentiment = false;
  bool sentimentButtonLoad = false;

  Future<void> sendSentimentAnalysis({required String mood}) async {
    setState(() {
      sentimentButtonLoad = true;
    });
    var result = await checkConnectivity();
    if (result) {
      try {
        String messageUrl = AppColors.baseURL + sentimentAnalysisApi;

        Map req = {"mood": mood};
        Network()
            .sentimentAnalysisApi(
          url: messageUrl,
          body: jsonEncode(req),
        )
            .then((resp) async {
          if (resp.data != null) {
            infoController.dismissInfoPopup();
            customToast('${resp.message}');
            setState(() {
              sentimentButtonLoad = false;
              showSentiment = false;
            });
          } else if (resp.status == sessionTimeout) {
            infoController.dismissInfoPopup();
            customToast('${resp.message}');
            setState(() {
              sentimentButtonLoad = false;
              showSentiment = false;
            });

            SessionExpireAlert().show(context);
          } else {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
              content: Text(
                "${resp.message}",
                textAlign: TextAlign.center,
              ),
              duration: const Duration(seconds: 2),
            ));
            infoController.dismissInfoPopup();
            customToast('${resp.message}');
            setState(() {
              sentimentButtonLoad = false;
              showSentiment = false;
            });
          }
        }).whenComplete(() {
          infoController.dismissInfoPopup();
          setState(() {
            sentimentButtonLoad = false;
            showSentiment = false;
          });
        });
      } on SocketException {
        infoController.dismissInfoPopup();

        setState(() {
          sentimentButtonLoad = false;
          showSentiment = false;
        });

        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Check Your Internet Connection',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 2),
        ));
      } catch (e) {
        infoController.dismissInfoPopup();

        setState(() {
          sentimentButtonLoad = false;
          showSentiment = false;
        });
      }
    } else {
      infoController.dismissInfoPopup();
      setState(() {
        sentimentButtonLoad = false;
        showSentiment = false;
      });
    }
  }

  Future<void> fetchSentiment() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('userid') ?? '';
    final currentDate = DateTime.now();
    final formattedDate = DateFormat('yyyy-MM-dd').format(currentDate);

    // Skip if already filed for today
    if (prefs.getString('lastSentimentDate') == formattedDate) {
      return;
    }

    try {
      final url =
          '${AppColors.baseURL}sentimentPunchIn/v1?page=1&pageSize=10&userMasterID=$userId&startDate=$formattedDate&endDate=$formattedDate';

      final resp = await Network().fetchSentiment(url);

      if (resp.data?.length != 1) {
        if (mounted) {
          setState(() => showSentiment = true);
        }
      } else {
        await prefs.setString('lastSentimentDate', formattedDate);
        debugPrint("Sentiment filed for today.");
      }
    } on SocketException {
      debugPrint("Sentiment SocketException");
    } catch (e, st) {
      debugPrint("Sentiment fetch error: $e\n$st");
    }
  }

  setAnimationDirection() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    final direction = prefs.getString('direction');

    animationController?.stop();

    if (direction == 'out') {
      if (animationController?.isCompleted ?? false) {
        animationController?.reset();
      }
      animationController?.forward();
    } else if (direction == 'in') {
      if (animationController?.isDismissed ?? false) {
        animationController?.forward();
      }
      animationController?.reverse();
    }

    if (mounted) {
      setState(() {
        punchInTime = prefs.getString('logTimeIn');
        punchOutTime = prefs.getString('logTimeOut');
      });
    }
  }

  bool isAlertShown = false;

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> getFirebaseToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    try {
      await _firebaseMessaging.getToken().then((token) async {
        await prefs.setString('refreshToken', token ?? "");
      });
    } on FirebaseException catch (e) {
      debugPrint("FirebaseToken error => $e");
    } catch (e) {
      debugPrint("FirebaseToken error => $e");
    }
  }

  late InfoPopupController infoController;
  int selectedIndex = -1;
  final GlobalKey _myWidgetKey = GlobalKey();
  double _widgetHeight = 0.0;
  String inboxCount = "0";

  void handleTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  void _updateWidgetHeight() {
    if (mounted && widget.sentimentVisiblePermission && showSentiment) {
      final RenderBox? renderBox = _myWidgetKey.currentContext?.findRenderObject() as RenderBox?;
      if (renderBox != null) {
        if (_widgetHeight != renderBox.size.height) {
          setState(() {
            _widgetHeight = renderBox.size.height;
          });
        }
      }
    }
  }

  Future<void> getNotificationCount() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString('userid') ?? '';
    String url = '${AppColors.baseURL}announcement/v1/countUnreadAnnouncement';
    Map req = {"userMasterID": userId};
    await Network.postRequest<NotificationCountModel>(
            url: url,
            body: jsonEncode(req),
            fromJson: (json) => NotificationCountModel.fromJson(json),
            passedCurrentPermission: "")
        .then((resp) {
      if (resp.status == 200) {
        totalNotifications = resp.data ?? 0;
      }
    }).catchError((e) {
      customToast(e.toString());
    });
  }

  Future<void> getAcceptanceDocument() async {
    try {
      String url = '${AppColors.baseURL}orgDocumentAcceptance/v1/getRemainingAcceptanceOrgDocument';
      final resp = await Network.getRequest<AcceptanceDocumentModel>(
        url: url,
        fromJson: (json) => AcceptanceDocumentModel.fromJson(json),
        passedCurrentPermission: "",
      );

      if (resp.status == 200 && resp.data != null && resp.data!.isNotEmpty) {
        if (!mounted) return;

        // Loop to wait until all other initialization dialogs are resolved
        // This ensures the DocumentAcceptanceDialog appears last.
        bool canShow = false;
        int retryCount = 0;
        const int maxRetries = 60; // 30 seconds max wait

        while (!canShow && retryCount < maxRetries) {
          if (!mounted) return;

          // Check if any dialog is currently open or likely to show based on system status
          bool anyDialogPending = await _isAnyInitializationDialogPending();

          if (!anyDialogPending) {
            canShow = true;
          } else {
            await Future.delayed(const Duration(milliseconds: 500));
            retryCount++;
          }
        }

        if (canShow && mounted) {
          await showDialog(
            context: context,
            barrierDismissible: false,
            builder: (context) => DocumentAcceptanceDialog(
              documents: resp.data!,
              onAllAccepted: () {
                if (mounted) {
                  setState(() {});
                }
              },
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('Error fetching acceptance documents: $e');
    }
  }

  /// Helper logic to check if any system/permission/tracking dialogs are active or about to show.
  Future<bool> _isAnyInitializationDialogPending() async {
    // 1. Check current UI blocking flags
    if (isPermissionDialogOpen || isAlertShown) return true;

    // 2. Check if main initialization sequence is still running
    if (loading || attendanceLoading) return true;

    SharedPreferences prefs = await SharedPreferences.getInstance();

    // 3. Check for First Launch dialog
    if (prefs.getBool(isFirstLaunch) == true) return true;

    // Basic Location Permission
    var status = await Permission.locationWhenInUse.status;
    if (!status.isGranted) return true;

    return false;
  }

  Future getUserInboxList() async {
    try {
      String url = "${AppColors.baseURL}userInbox/v1/getUserInboxCount";
      Network().getUserInboxApi(url).then((resp) async {
        if (resp.status == 200) {
          if (resp.totalcount.toString() != inboxCount.toString()) {
            if ((resp.totalcount ?? 0) > 100) {
              if (mounted) {
                setState(() {
                  inboxCount = "99+";
                });
              }
            } else {
              if (mounted) {
                setState(() {
                  inboxCount = resp.totalcount!.toString();
                });
              }
            }
          }
        }
      });
    } catch (e) {
      debugPrint('inbox count error: $e');
    }
  }

  List<Widget> appBarActions(BuildContext context) {
    return [
      HomeAppBarActions(
        inboxCount: inboxCount,
        totalNotifications: totalNotifications,
        isInternetEnable: isInternetEnable,
        onNotificationClear: () {
          setState(() {
            totalNotifications = 0;
          });
        },
      ),
    ];
  }

  List<Tab> _buildTabs(BuildContext context, Size screenSize) {
    final tabs = <Tab>[];

    void addTab({
      required int index,
      required String label,
      required IconData icon,
    }) {
      final bool isSelected = context.watch<TabState>().selectedTab == index;

      tabs.add(
        Tab(
          child: SizedBox(
            height: screenSize.height * 0.03,
            child: Center(
              child: isSelected
                  ? Text(
                      label,
                      style: TextStyle(
                        fontSize: screenSize.width * 0.025,
                        fontWeight: FontWeight.w900,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    )
                  : Icon(
                      icon,
                      size: screenSize.width * 0.05,
                      color: Colors.white,
                    ),
            ),
          ),
        ),
      );
    }

    int index = 0;

    addTab(index: index++, label: " Home ", icon: Icons.home_outlined);

    if (widget.hrDashboardVisible) {
      addTab(index: index++, label: "HR Dashboard", icon: Icons.pie_chart);
    }

    if (widget.attendanceInsightVisible) {
      addTab(index: index++, label: "Attendance Insights", icon: Icons.hail_rounded);
    }

    return tabs;
  }

  PreferredSizeWidget appBarWidget() {
    final screenSize = MediaQuery.of(context).size;
    if (widget.hrDashboardVisible || widget.attendanceInsightVisible) {
      return PreferredSize(
        preferredSize: Size.fromHeight(
          responsiveUi().adjustHeight(screenSize.height) * 0.05,
        ),
        child: AnimatedBuilder(
          animation: _tabController!.animation!,
          builder: (context, _) {
            final tabs = _buildTabs(context, screenSize);

            return AppBar(
              title: SizedBox(
                height: screenSize.height * 0.043,
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    if (!isInternetEnable) {
                      connectionToast(context);
                    }
                  },
                  child: IgnorePointer(
                    ignoring: !isInternetEnable,
                    child: TabBar(
                      controller: _tabController,
                      isScrollable: true,
                      splashBorderRadius: BorderRadius.circular(30),
                      physics: const ClampingScrollPhysics(),
                      indicatorSize: TabBarIndicatorSize.tab,
                      labelColor: Colors.white,
                      unselectedLabelColor: Colors.white.withOpacity(0.7),
                      indicatorPadding: EdgeInsetsGeometry.symmetric(horizontal: 3, vertical: 1),
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.white),
                      ),
                      tabs: tabs,
                    ),
                  ),
                ),
              ),
              centerTitle: false,
              automaticallyImplyLeading: false,
              leadingWidth: screenSize.width * 0.10,
              toolbarHeight: responsiveUi().adjustHeight(screenSize.height) * 0.05,
              actions: appBarActions(context),
            );
          },
        ),
      );
    } else {
      return AppBar(
          title: Text(
            "Home",
            style: setAppBarStyle(context),
          ),
          centerTitle: false,
          automaticallyImplyLeading: false,
          leadingWidth: screenSize.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(screenSize.height) * 0.05,
          actions: appBarActions(context));
    }
  }

  Widget homeWidget() {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Stack(children: [
      SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Visibility(
                      visible: showUserWorkingHours,
                      child: loading || showLoader || attendanceLoading
                          ? Skeletonizer(
                              enabled: true,
                              child: BuildWorkingHoursCard(
                                userWorkingHoursData: null,
                                isLoading: true,
                              ),
                            )
                          : BuildWorkingHoursCard(
                              userWorkingHoursData: userWorkingHoursData,
                              isLoading: loading || showLoader,
                            ),
                    ),
                    Visibility(
                      visible: widget.myTeamListVisiblePermission,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const HomeTitle(
                                icon: "assets/images/Group 373.png",
                                title: 'My Team',
                              ),
                              TextButton(
                                onPressed: () async {
                                  var result = await checkConnectivity();
                                  if (result) {
                                    Navigator.pushNamed(context, teamAttendanceRoute).then((value) {
                                      setState(() {});
                                    });
                                  } else {
                                    connectionToast(context);
                                  }
                                },
                                child: Text(
                                  "View All",
                                  style: setTitleStyle(context),
                                ),
                              )
                            ],
                          ),
                          MyTeamWidget(
                            immediateMyTeam: immediateMyTeam,
                            immediateUserData: immediateUserData,
                            teamState: _teamState,
                            onViewAllPressed: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.pushNamed(context, teamAttendanceRoute).then((value) {
                                  setState(() {});
                                });
                              } else {
                                connectionToast(context);
                              }
                            },
                            onTeamMemberTap: (userId) async {
                              var result = await checkConnectivity();
                              if (!result) {
                                connectionToast(context);
                                return;
                              }
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => UserInfoScreen(
                                    userId: userId,
                                  ),
                                ),
                              );
                            },
                            onCurrentUserTap: (userId) async {
                              var result = await checkConnectivity();
                              if (!result) {
                                connectionToast(context);
                                return;
                              }
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => UserInfoScreen(
                                    userId: userId,
                                  ),
                                ),
                              );
                            },
                            width: width,
                            height: height,
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: widget.birthDayVisiblePermission,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const HomeTitle(
                                icon: "assets/images/Group 375.png",
                                title: 'Birthdays',
                              ),
                              TextButton(
                                onPressed: () async {
                                  var result = await checkConnectivity();
                                  if (result) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => BirthdayScreen(),
                                      ),
                                    ).then((value) {
                                      Network.currentPermission = "";
                                      setState(() {});
                                    });
                                  } else {
                                    connectionToast(context);
                                  }
                                },
                                child: Text(
                                  "View All",
                                  style: setTitleStyle(context),
                                ),
                              )
                            ],
                          ),
                          BirthdayWidget(
                            dataList: dataList,
                            birthdayState: _birthdayState,
                            onViewAllPressed: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BirthdayScreen(),
                                  ),
                                ).then((value) {
                                  Network.currentPermission = "";
                                  setState(() {});
                                });
                              } else {
                                connectionToast(context);
                              }
                            },
                            onBirthdayTap: (birthdayData) async {
                              final permission = Provider.of<PermissionProvider>(context, listen: false);
                              if (!permission.sendBirthdayWishVisible) {
                                return;
                              }
                              var result = await checkConnectivity();
                              if (!result) {
                                connectionToast(context);
                                return;
                              }
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BirthdayMessageScreen(
                                    name: birthdayData.displayName!,
                                    image: birthdayData.photo == null ? '' : birthdayData.photo!,
                                    number: birthdayData.userNumber!,
                                    dob: birthdayData.employeeJoiningDetailsDob!,
                                  ),
                                ),
                              );
                            },
                            width: width,
                            height: height,
                          ),
                        ],
                      ),
                    ),
                    Visibility(
                      visible: widget.workAnniversaryVisiblePermission,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const HomeTitle(
                                icon: "assets/images/work.png",
                                title: 'Work Anniversary',
                              ),
                              TextButton(
                                onPressed: () async {
                                  var result = await checkConnectivity();
                                  if (result) {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => WorkAnniversaryScreen(),
                                        )).then((value) {
                                      Network.currentPermission = "";
                                      setState(() {});
                                    });
                                  } else {
                                    connectionToast(context);
                                  }
                                },
                                child: Text(
                                  "View All",
                                  style: setTitleStyle(context),
                                ),
                              )
                            ],
                          ),
                          AnniversaryWidget(
                            workAnniversaryList: WorkAnniversaryList,
                            anniversaryState: _anniversaryState,
                            onViewAllPressed: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => WorkAnniversaryScreen(),
                                  ),
                                ).then((value) {
                                  Network.currentPermission = "";
                                  setState(() {});
                                });
                              } else {
                                connectionToast(context);
                              }
                            },
                            onAnniversaryTap: (anniversaryData) async {
                              final permission = Provider.of<PermissionProvider>(context, listen: false);
                              if (!permission.sendWorkAnniversaryWishVisible) {
                                return;
                              }
                              var result = await checkConnectivity();
                              if (!result) {
                                connectionToast(context);
                                return;
                              }
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AnniversaryWishScreen(
                                    name: anniversaryData.displayName!,
                                    image: anniversaryData.photo == null ? '' : anniversaryData.photo!,
                                    number: anniversaryData.userNumber!,
                                    dob: anniversaryData.employeeJoiningDetailsJoiningDate!,
                                  ),
                                ),
                              );
                            },
                            width: width,
                            height: height,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: width * 1.7,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        // border: Border.all(color: AppColors.primaryColor),
                      ),
                      margin: const EdgeInsets.all(10),
                      padding: const EdgeInsets.all(10),
                      child: loading
                          ? const Skeletonizer(
                              child: dummyCalenderScreen(),
                            )
                          : calenderScreen(
                              showRequestWidget: true,
                              isInternetConnected: isInternetEnable,
                            ),
                    ),
                  ],
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: loading || attendanceLoading
                  ? PunchStatusBarSkeleton(
                      wasOffline: wasOffline,
                      loading: loading,
                    )
                  : Column(
                      key: _myWidgetKey,
                      children: [
                        Consumer<HomeScreenProvider>(
                          builder: (context, providerValue, child) => PunchStatusBar(
                            punchInOutLocation: punchInOutLocation,
                            punchInTime: punchInTime,
                            punchOutTime: punchOutTime,
                            isBiometric: isBiometric,
                            bioMetricCode: bioMetricCode,
                            bioMetricSerialNo: bioMetricSerialNo,
                            isInternetEnable: isInternetEnable,
                            animValue: value,
                            onColor: onColor,
                            offColor: offColor,
                            onIcon: onIcon,
                            offIcon: offIcon,
                            onBiometricTap: () {
                              if (showLoader || loading) return;
                              showBiometricDetailsDialog(
                                context,
                                bioMetricCode: bioMetricCode,
                                bioMetricSerialNo: bioMetricSerialNo,
                              );
                            },
                            onPunchButtonTap: () {
                              if (showLoader || loading) return;
                              startPunchFlow(providerValue);
                            },
                          ),
                        ),
                      ],
                    ),
            )
          ],
        ),
      ),
      Visibility(
        visible:
            showSentiment && _widgetHeight != 0 && isInternetEnable && widget.sentimentVisiblePermission && !kDebugMode,
        child: AnimatedPositioned(
            bottom: _widgetHeight - 25,
            right: 10,
            duration: const Duration(milliseconds: 1000),
            curve: Curves.fastLinearToSlowEaseIn,
            child: InfoPopupWidget(
              onControllerCreated: (controller) {
                infoController = controller;
              },
              customContent: () => Padding(
                padding: const EdgeInsets.only(right: 8.0),
                child: Container(
                  constraints: const BoxConstraints(minHeight: 60),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 1,
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(
                        keysList.length,
                        (index) => SentimentBubble(
                          mood: keysList[index],
                          icon: moodList[index],
                          index: index,
                          selectedIndex: selectedIndex,
                          onTap: () {
                            handleTap(index);
                            sendSentimentAnalysis(mood: apiText[index]);
                          },
                        ),
                      )),
                ),
              ),
              arrowTheme: InfoPopupArrowTheme(
                color: Colors.grey.shade100,
                arrowDirection: ArrowDirection.down,
              ),
              child: Container(
                      constraints: const BoxConstraints(minHeight: 50, minWidth: 90),
                      height: width * 0.14,
                      width: width * 0.26,
                      decoration: BoxDecoration(boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 5,
                          offset: const Offset(0, 3), // changes position of shadow
                        ),
                      ], borderRadius: BorderRadius.circular(25), color: AppColors.primaryBtnColor),
                      child: Center(
                        child: sentimentButtonLoad
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : Text(
                                "Mood",
                                style: setTitleStyle(context).copyWith(color: Colors.white),
                              ),
                      ))
                  .animate(onPlay: (controller) => controller.repeat(reverse: true))
                  .scale(begin: const Offset(0.8, 0.8), end: const Offset(1.1, 1.1), duration: 1200.ms)
                  .scale(begin: const Offset(1.1, 1.1), end: const Offset(0.9, 0.9), duration: 1200.ms),
            )),
      ),
      Visibility(
        visible: loading || showLoader,
        child: Positioned.fill(
          child: Align(
            alignment: Alignment.center,
            child: WillPopScope(
                onWillPop: () async => false,
                child: AbsorbPointer(
                  absorbing: true,
                  child: Container(
                      color: Colors.transparent,
                      height: MediaQuery.of(context).size.height,
                      width: MediaQuery.of(context).size.width,
                      child: Center(
                          child: Container(
                              height: MediaQuery.of(context).size.height / 9,
                              width: MediaQuery.of(context).size.width / 4,
                              decoration: BoxDecoration(
                                color: Colors.black38,
                                borderRadius: BorderRadius.circular(
                                  5.0,
                                ),
                              ),
                              child: const Center(child: CircularProgressIndicator())))),
                )),
          ),
        ),
      )
    ]);
  }

  // showBiometricDialog() extracted to biometric_details_dialog.dart
  // Use: showBiometricDetailsDialog(context, bioMetricCode: ..., bioMetricSerialNo: ...)

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarWidget(),
      key: scaffoldKey,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: widget.hrDashboardVisible
            ? TabBarView(
                controller: _tabController,
                physics: isInternetEnable ? const ClampingScrollPhysics() : const NeverScrollableScrollPhysics(),
                children: [
                  homeWidget(),
                  if (widget.hrDashboardVisible)
                    HrDashBoardAndProfileStatus(
                      appBar: true,
                    ),
                  if (widget.attendanceInsightVisible)
                    const AttendanceInsightsScreen(
                      appBar: true,
                    )
                ],
              )
            : homeWidget(),
      ),
    );
  }

  // sentimentBubble() extracted to sentiment_bubble_widget.dart
}
