import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:app_settings/app_settings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:geolocator/geolocator.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/screens/menu_screens/me_menu_screen/face_verification/face_verification_list.dart';
import 'package:hrms/screens/misc/tf_lite.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../base/common_methods.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../base/image_constants.dart';
import '../../../../custom_widgets/misc/user_image_alt.dart';
import '../../../../custom_widgets/user_info/user_info_screen.dart';
import '../../../../main.dart';
import '../../../../models/base_model.dart';
import '../../../../models/menu/attendance/ewa/ewa_list_model.dart';
import '../../../../network/api_response_handler.dart';
import '../../../../network/network.dart';
import 'package:http/http.dart' as http;
import '../../../../responsive_ui/responsive_ui.dart';
import 'components/ewa_filter.dart';
import 'ewa_camera.dart';
import 'ewa_manual.dart';

class ManualUserListScreen extends StatefulWidget {
  const ManualUserListScreen({Key? key}) : super(key: key);

  @override
  State<ManualUserListScreen> createState() => _ManualUserListScreenState();
}

class _ManualUserListScreenState extends State<ManualUserListScreen> {
  List<Data> employeeList = [];
  bool _loading = true;
  int _page = 1;
  int totalCount = 0;
  bool hasNextPage = true;
  bool loadMore = false;
  late ScrollController _controller;
  bool searching = false;
  TextEditingController _textController = TextEditingController();
  int? _selectedCompanyId;
  int? _selectedBranchId;
  int? _selectedDepartmentId;
  int? _selectedDesignationId;

  @override
  void dispose() {
    _controller.removeListener(pagination);
    _controller.dispose();
    _textController.dispose();
    super.dispose();
    TFLiteService().close();
  }

  @override
  void initState() {
    super.initState();
    _controller = ScrollController()..addListener(pagination);
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();

      _selectedCompanyId = prefs.getInt('companyId');
      await getEmployeeList();
    });
  }

  Future<void> getEmployeeList() async {
    FocusScope.of(context).unfocus();
    var result = await checkConnectivity();
    if (result) {
      if (totalCount == 0) {
        setState(() {
          _loading = true;
        });
      }

      String url = AppColors.baseURL + 'attendanceTransaction/v1/attendanceTranUser';

      Map req = {
        "page": "$_page",
        "limit": "15",
        paramCompanyMasterId: _selectedCompanyId,
        "searchQuery": '${_textController.text.trim()}'
      };

      if (_selectedBranchId != null) {
        req[paramBranchMasterID] = _selectedBranchId;
      }
      if (_selectedDepartmentId != null) {
        req['departmentID'] = _selectedDepartmentId;
      }
      if (_selectedDesignationId != null) {
        req['designationID'] = _selectedDesignationId;
      }

      try {
        await Network.postRequest<EwaListModel>(
          url: url,
          body: jsonEncode(req),
          fromJson: (json) => EwaListModel.fromJson(json),
        ).then((resp) async {
          if (resp.status == 200) {
            if (totalCount == 0) {
              employeeList.clear();
            }
            totalCount = resp.totalcount ?? 0;

            resp.data?.forEach((data) {
              employeeList.add(data);
            });
            setState(() {
              _loading = false;
            });
          } else {
            setState(() {
              _loading = false;
            });
          }
        }).whenComplete(() {
          setState(() {
            _loading = false;
          });
        });
      } on SocketException {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      } catch (e) {
        setState(() {
          _loading = false;
        });
        customToast(AppColors.baseError);
      }
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext buildContext) {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    double width = MediaQuery.of(buildContext).size.width;
    double height = MediaQuery.of(buildContext).size.height;
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "Punch-In/Out For Today",
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
          actions: [
            setActionIconStyle(
              context,
              icon: Icons.filter_alt_sharp,
              onTap: () async {
                var result = await checkConnectivity();
                if (result) {
                  var data = await showDialog(
                      barrierDismissible: false,
                      context: context,
                      builder: (BuildContext context) => AlertDialog(
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Filter",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                ),
                                setCloseIconStyle(context),
                              ],
                            ),
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                            content: const EwaFilterScreen(),
                          ));
                  if (data != null) {
                    _selectedCompanyId = data['companyID'];
                    _selectedBranchId = data['branchId'];
                    _selectedDesignationId = data['designationId'];
                    _selectedDepartmentId = data['departmentId'];
                    refresh();
                  }
                } else {
                  customToast(AppColors.connectError);
                }
              },
            )
          ],
        ),
        body: Stack(
          children: [
            Column(
              children: [
                Container(
                  width: width,
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: CupertinoSearchTextField(
                      controller: _textController,
                      onChanged: (_) {
                        _onSearchChanged();
                      },
                      padding: const EdgeInsets.all(15),
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                ),
                employeeList.isNotEmpty
                    ? Expanded(
                        child: RefreshIndicator(
                          onRefresh: refresh,
                          child: ListView.builder(
                            controller: _controller,
                            shrinkWrap: true,
                            itemCount: employeeList.length + 1,
                            itemBuilder: (context, i) {
                              if (i == employeeList.length) {
                                return loadMore == true
                                    ? const Padding(
                                        padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                        child: Center(
                                          child: CircularProgressIndicator(),
                                        ),
                                      )
                                    : Column(
                                        crossAxisAlignment: CrossAxisAlignment.stretch,
                                        children: [
                                          if (employeeList.length == totalCount)
                                            Container(
                                              padding: const EdgeInsets.only(top: 10, bottom: 10),
                                              child: Center(
                                                child: Text(
                                                  'You have fetched all of the employees',
                                                  style: setGreySub2TitleStyle(context),
                                                ),
                                              ),
                                            ),
                                        ],
                                      );
                              } else {
                                return Column(
                                  children: [
                                    countWidget(i, totalCount, context),
                                    Card(
                                      elevation: 3,
                                      margin: EdgeInsets.symmetric(horizontal: 8),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Column(
                                          children: [
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              children: [
                                                // Profile Image
                                                UserImageAlt(
                                                  employeeList[i].displayName ?? '',
                                                  MediaQuery.of(context).size.width * 0.05,
                                                  radius: MediaQuery.of(context).size.width * 0.09,
                                                ),
                                                const SizedBox(width: 12),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Row(
                                                        children: [
                                                          Flexible(
                                                            child: Text(
                                                              '${employeeList[i].displayName ?? ''} ${getEmployeeCode(employeeList[i])}',
                                                              style: setTitleStyle(context)
                                                                  .copyWith(fontWeight: FontWeight.bold),
                                                            ),
                                                          ),
                                                          InkWell(
                                                            onTap: () async {
                                                              var result = await checkConnectivity();
                                                              if (result) {
                                                                Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                    builder: (context) => UserInfoScreen(
                                                                      userId: employeeList[i].userMasterID,
                                                                    ),
                                                                  ),
                                                                );
                                                              } else {
                                                                connectionToast(context);
                                                              }
                                                            },
                                                            child: Padding(
                                                              padding: EdgeInsets.symmetric(horizontal: 8),
                                                              child: const Icon(
                                                                Icons.info_outline,
                                                                color: AppColors.infoIconColor,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                      if (profileFields.shouldShow(ProfileFieldKeys.designation))
                                                        _getField(DesignationName, "Designation",
                                                            getEmployeeDesignation(employeeList[i])),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            Divider(
                                              thickness: 1,
                                            ),
                                            if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                              _getField(icBranchIcon, "Branch", getEmployeeBranch(employeeList[i])),
                                            if (profileFields.shouldShow(ProfileFieldKeys.department))
                                              _getField(
                                                  DepartmentName, "Department", getEmployeeDepartment(employeeList[i])),

                                            const SizedBox(height: 8),
                                            // Punch Status
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                // Punch Time
                                                Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      getPunchStatus(employeeList[i]),
                                                    ),
                                                    Text(
                                                      employeeList[i].attendancelogs != null &&
                                                              employeeList[i].attendancelogs!.isNotEmpty &&
                                                              employeeList[i].attendancelogs!.first.logDateTime != null
                                                          ? formatIndianDate(
                                                              employeeList[i].attendancelogs!.first.logDateTime!)
                                                          : "",
                                                      style: setGreySubTitleStyle(context),
                                                    ),
                                                    Text(
                                                      employeeList[i].attendancelogs != null &&
                                                              employeeList[i].attendancelogs!.isNotEmpty
                                                          ? employeeList[i].attendancelogs!.first.logDateTime != null
                                                              ? formatTime(DateTime.parse(
                                                                  employeeList[i].attendancelogs!.first.logDateTime!))
                                                              : "Missed Punch Out"
                                                          : "--:--",
                                                      style: setGreySubTitleStyle(context),
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    InkWell(
                                                      onTap: _loading
                                                          ? null
                                                          : () async {
                                                              await checkPunchAuth(employeeList[i]);
                                                            },
                                                      child: Container(
                                                        padding: const EdgeInsets.all(5),
                                                        margin: const EdgeInsets.all(8),
                                                        width: MediaQuery.of(context).size.width >= 600 ? 200 : 100,
                                                        height: MediaQuery.of(context).size.width >= 600 ? 70 : null,
                                                        decoration: BoxDecoration(
                                                          color: getButtonColor(i),
                                                          borderRadius: BorderRadius.circular(50),
                                                        ),
                                                        child: Stack(
                                                          children: <Widget>[
                                                            Positioned.fill(
                                                              child: Container(
                                                                  padding: const EdgeInsets.only(left: 10, right: 10),
                                                                  alignment: getButtonText(i) == 'In'
                                                                      ? Alignment.centerRight
                                                                      : Alignment.centerLeft,
                                                                  child: Text(getButtonText(i),
                                                                      style: setButtonTextStyle(context))),
                                                            ),
                                                            //out text
                                                            Align(
                                                              alignment: getButtonText(i) == 'In'
                                                                  ? Alignment.centerLeft
                                                                  : Alignment.centerRight,
                                                              child: Container(
                                                                height:
                                                                    MediaQuery.of(context).size.width >= 600 ? 60 : 30,
                                                                width:
                                                                    MediaQuery.of(context).size.width >= 600 ? 60 : 30,
                                                                alignment: Alignment.center,
                                                                decoration: const BoxDecoration(
                                                                    shape: BoxShape.circle, color: Colors.white),
                                                                child: Stack(
                                                                  children: <Widget>[
                                                                    Visibility(
                                                                      visible: getButtonText(i) == 'In' ? false : true,
                                                                      child: Icon(
                                                                        offIcon,
                                                                        color: onColor,
                                                                        size: MediaQuery.of(context).size.width >= 600
                                                                            ? 52
                                                                            : 26,
                                                                      ),
                                                                    ),
                                                                    Visibility(
                                                                      visible: getButtonText(i) == 'In' ? true : false,
                                                                      child: Icon(
                                                                        onIcon,
                                                                        color: offColor,
                                                                        size: MediaQuery.of(context).size.width >= 600
                                                                            ? 52
                                                                            : 26,
                                                                      ),
                                                                    )
                                                                  ],
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    paddingWidget(i, totalCount)
                                  ],
                                );
                              }
                            },
                          ),
                        ),
                      )
                    : Visibility(
                        visible: !_loading && _textController.text.isEmpty,
                        child: Expanded(
                          child: Center(
                            child: Text("no user found"),
                          ),
                        ),
                      ),
                if (employeeList.isEmpty && searching && !_loading)
                  const Expanded(
                    child: Center(
                      child: Text("Unable to find user"),
                    ),
                  ),
              ],
            ),
            Visibility(visible: _loading, child: const Center(child: CircularProgressIndicator()))
          ],
        ));
  }

  bool permissionAlert = false;

  getLocation(Data userData, bool isContinuePunchIn) async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('using service checking');
        if (permissionAlert == false) {
          if (mounted) {
            setState(() {
              permissionAlert = true;
            });
          }
          permissionAlertBox(
            context: context,
            onPressed: () async {
              Navigator.pop(context);
              AppSettings.openAppSettings(type: AppSettingsType.location);
              if (mounted) {
                setState(() {
                  permissionAlert = false;
                  _loading = false;
                });
              }
            },
          );
        }

        return;
      }
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        print("checked in denied");
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.deniedForever) {
          print("checked in denied forever");
          if (permissionAlert == false) {
            if (mounted) {
              setState(() {
                permissionAlert = true;
              });
            }
            permissionAlertBox(
                context: context,
                onPressed: () async {
                  Navigator.pop(context);
                  await openAppSettings();
                  if (mounted) {
                    setState(() {
                      permissionAlert = false;
                      _loading = false;
                    });
                  }
                });
          }

          return;
        } else if (permission == LocationPermission.denied) {
          print("checked in denied 2");
          if (permissionAlert == false) {
            if (mounted) {
              setState(() {
                permissionAlert = true;
              });
            }
            permissionAlertBox(
              context: context,
              onPressed: () async {
                Navigator.pop(context);
                await openAppSettings();
                if (mounted) {
                  setState(() {
                    permissionAlert = false;
                    _loading = false;
                  });
                }
              },
            );
          }

          return;
        }
      }
      // if (mounted) {
      //   setState(() {
      //     checkingUser = true;
      //     isReady = false;
      //   });
      // }
      // setState(() {
      //   fetchingLocation = true;
      // });
      dialogActive = true;
      showFetchingLocationDialog();

      Position? position;
      try {
        position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high,
        ).timeout(const Duration(seconds: 30));
      } catch (e) {
        // Handle timeout or any other location-related errors
        print('Error getting location: $e');
      }
      if (position != null) {
        // Location fetched successfully
        lat = position.latitude;
        lon = position.longitude;
        address = await getAddressFromLatLong(lat!, lon!);
      } else {
        // Location not fetched within the timeout, set default values
        lat = 0.0;
        lon = 0.0;
        address = 'Location not found';
      }
      // setState(() {
      //   fetchingLocation = false;
      // });
      if (dialogActive) {
        Navigator.pop(context);
        dialogActive = false;
        handleWithoutImageAuth(userData, isContinuePunchIn);
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text(
            'Error getting location',
            textAlign: TextAlign.center,
          ),
          duration: Duration(seconds: 10),
        ));
      }
    }
  }

  bool dialogActive = false;
  void showFetchingLocationDialog() {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            dialogActive = false;
            return true;
          },
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Flexible(child: Text('Fetching user\'s current  location')),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.only(top: 20),
                  height: MediaQuery.of(context).size.height * 0.50,
                  width: MediaQuery.of(context).size.width * 0.7,
                  child: Lottie.asset('assets/images/location_fetching_lottie.json'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _getField(String image, String title, String value, {bool isInfo = false, int? id}) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: responsiveUi().IncreaseWidth(width) * 0.05,
            fit: BoxFit.cover,
            errorBuilder: (context, obj, stacktrace) {
              return const Icon(Icons.error);
            },
          ),
          SizedBox(
            width: 4,
          ),
          Flexible(
            child: Text(
              value,
              style: setTitleStyle(context),
              overflow: TextOverflow.fade,
            ),
          ),
          isInfo
              ? InkWell(
                  onTap: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserInfoScreen(
                            userId: id,
                          ),
                        ),
                      );
                    } else {
                      connectionToast(context);
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                    child: const Icon(
                      Icons.info_outline,
                      color: AppColors.infoIconColor,
                      // size: MediaQuery.of(context).size.width * 0.05,
                    ),
                  ),
                )
              : Container()
        ],
      ),
    );
  }

  String getButtonText(int i) {
    if (employeeList[i].attendancelogs?.isNotEmpty == true) {
      if (employeeList[i].attendancelogs!.first.direction == "in") {
        return 'Out';
      } else {
        return 'In';
      }
    }
    return 'In';
  }

  String getEmployeeDepartment(Data userMaster) {
    if (userMaster.employeeDepartments == null ||
        userMaster.employeeDepartments!.isEmpty ||
        userMaster.employeeDepartments?.first.department == null ||
        userMaster.employeeDepartments?.first.department?.departmentName == null ||
        userMaster.employeeDepartments?.first.department?.departmentName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDepartments!.first.department!.departmentName!;
    }
  }

  String getEmployeeDesignation(Data userMaster) {
    if (userMaster.employeeDesignations == null ||
        userMaster.employeeDesignations!.isEmpty ||
        userMaster.employeeDesignations?.first.designation == null ||
        userMaster.employeeDesignations?.first.designation?.designationName == null ||
        userMaster.employeeDesignations?.first.designation?.designationName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDesignations!.first.designation!.designationName!;
    }
  }

  String getEmployeeCode(Data userMaster) {
    if (userMaster.employeeJoiningDetails == null ||
        userMaster.employeeJoiningDetails!.isEmpty ||
        userMaster.employeeJoiningDetails?.first.employeeCode == null ||
        userMaster.employeeJoiningDetails?.first.employeeCode.toString().trim() == '') {
      return '';
    } else {
      return ' ( ${userMaster.employeeJoiningDetails!.first.employeeCode!} )';
    }
  }

  Color getButtonColor(int i) {
    if (employeeList[i].attendancelogs?.isNotEmpty == true) {
      if (employeeList[i].attendancelogs!.first.direction == "out") {
        return Colors.red;
      } else if (employeeList[i].attendancelogs!.first.direction == "in") {
        return Colors.green;
      }
    }
    return Colors.red;
  }

  String getEmployeeBranch(Data userMaster) {
    if (userMaster.employeeBranches == null ||
        userMaster.employeeBranches!.isEmpty ||
        userMaster.employeeBranches?.first.branchMaster == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeBranches!.first.branchMaster!.branchName!;
    }
  }

  String getPunchStatus(Data userData) {
    String punchStatus = 'in';
    if (userData.attendancelogs != null &&
        userData.attendancelogs!.isNotEmpty &&
        userData.attendancelogs?.first.direction != null &&
        userData.attendancelogs!.first.direction!.isNotEmpty) {
      punchStatus = userData.attendancelogs!.first.direction!;
    }
    if (punchStatus == 'in') {
      return 'Last In Time';
    } else {
      return 'Last Out Time';
    }
  }

  Future<void> checkPunchAuth(Data userData) async {
    bool takeUserImage = false;
    int cameraAuthStatus = 0;
    bool isContinuePunchIn = false;
    String? punchStatus;
    Attendancelogs? currentLog;

    // Get punch status and log
    if (userData.attendancelogs?.isNotEmpty == true && userData.attendancelogs!.first.direction?.isNotEmpty == true) {
      punchStatus = userData.attendancelogs!.first.direction!;
      currentLog = userData.attendancelogs!.first;
    }

    // Get policy
    if (userData.employeeAttendancePolicies?.isNotEmpty == true &&
        userData.employeeAttendancePolicies!.first.attendancePolicy != null) {
      final policy = userData.employeeAttendancePolicies!.first.attendancePolicy!;
      takeUserImage = policy.selfieAttendance != 0;
      cameraAuthStatus = policy.selfieWithFaceDetection ?? 0;
      isContinuePunchIn = policy.singleMultiplePunchInPunchOut == 'Multiple';
    }

    // If image not required, fallback to location
    if (!takeUserImage) {
      await getLocation(userData, isContinuePunchIn);
      return;
    }

    // Choose correct screen
    Future<Widget?>? buildScreen(bool isContinue, String status) async {
      if (cameraAuthStatus == 0) {
        return EwaCamera(
          isContinuePunchIN: isContinue,
          punchStatus: status,
          displayName: userData.displayName!,
          userMasterId: userData.userMasterID!,
        );
      } else {
        if (cameraAuthStatus == 2) {
          if (userData.userFaces == null ||
              userData.userFaces.toString().trim().isEmpty ||
              userData.userFaces!.isEmpty) {
            showUserFaceNotRegisteredDialog(userData.userMasterID.toString());
            return null;
          } else {
            late final List<double>? faceEmbeddings;
            if (userData.facePhotoArray != null &&
                userData.facePhotoArray!.isNotEmpty &&
                userData.facePhotoArray!.length == AppColors.faceEmbeddingSize &&
                !userData.facePhotoArray!.every((e) => e == 0.0)) {
              faceEmbeddings = userData.facePhotoArray!.map((e) => double.parse(e.toString())).toList();
            } else {
              try {
                setState(() {
                  _loading = true;
                });
                final tfliteService = TFLiteService();
                await tfliteService.loadModel();
                final newEmbedding = await MlUtils().processEmployee(
                  userData.userFaces!.first,
                  userId: userData.userMasterID?.toString(),
                );
                if (newEmbedding != null &&
                    newEmbedding.isNotEmpty &&
                    newEmbedding.length == AppColors.faceEmbeddingSize &&
                    !newEmbedding.every((e) => e == 0.0)) {
                  faceEmbeddings = newEmbedding;
                } else {
                  _showUnableToGetEmbeddingFromPhotoDialog(userData.userMasterID.toString());
                  return null;
                }
              } catch (e) {
                print(e);
                customToast(e.toString());
              }
              setState(() {
                _loading = false;
              });
            }

            return EwaManual(
              isContinuePunchIN: isContinue,
              punchStatus: status,
              displayName: userData.displayName!,
              userMasterId: userData.userMasterID!,
              faceRecogStatus: cameraAuthStatus,
              facePhotoArray: faceEmbeddings,
            );
          }
        } else {
          return EwaManual(
            isContinuePunchIN: isContinue,
            punchStatus: status,
            displayName: userData.displayName!,
            userMasterId: userData.userMasterID!,
            faceRecogStatus: cameraAuthStatus,
          );
        }
      }
    }

    // Logic for punch-in/out
    final isNewPunch = punchStatus == null;
    final status = isNewPunch ? 'out' : punchStatus;
    bool continuePunchIn = isNewPunch ? false : (status == 'out' ? isContinuePunchIn : false);

    if (currentLog?.logDateTime == null) {
      continuePunchIn = false;
    }

    // Single navigation point
    Widget? screenWidget = await buildScreen(continuePunchIn, status);
    if (screenWidget != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => screenWidget,
        ),
      ).then((_) => refresh());
    }
  }

  var lat;
  var lon;
  var address;

  void handleWithoutImageAuth(Data userData, bool isContinuePunchIn) {
    if ((userData.attendancelogs != null && userData.attendancelogs!.isNotEmpty) &&
        userData.attendancelogs?.first.direction != null &&
        userData.attendancelogs!.first.direction!.isNotEmpty) {
      String punchStatus = userData.attendancelogs!.first.direction!;
      Attendancelogs currentLog = userData.attendancelogs!.first;
      // newpunchin: false

      if (currentLog.logDateTime == null) {
        showPunchDialog(
          isContinuePunchIn: false,
          onContinuePunch: null,
          context: context,
          userName: userData.displayName!,
          punchStatus: punchStatus,
          onPunch: () {
            punchInPunchOutStatus(
              userId: userData.userMasterID!,
              direction: punchStatus,
              isContinuePunchIN: false,
            );
          },
        );
      } else {
        showPunchDialog(
          isContinuePunchIn: punchStatus == "out" ? isContinuePunchIn : false,
          context: context,
          userName: userData.displayName!,
          punchStatus: punchStatus,
          onPunch: () {
            punchInPunchOutStatus(
              userId: userData.userMasterID!,
              direction: punchStatus,
              isContinuePunchIN: false,
            );
          },
          onContinuePunch: () {
            punchInPunchOutStatus(
              userId: userData.userMasterID!,
              direction: punchStatus,
              isContinuePunchIN: true,
            );
          },
        );
      }
    } else {
      String punchStatus = "out";
      showPunchDialog(
        isContinuePunchIn: false,
        onContinuePunch: null,
        context: context,
        userName: userData.displayName!,
        punchStatus: punchStatus,
        onPunch: () {
          punchInPunchOutStatus(
            userId: userData.userMasterID!,
            direction: punchStatus,
            isContinuePunchIN: false,
          );
        },
      );
    }
  }

  Future<void> punchInPunchOutStatus({
    required int userId,
    required String direction,
    bool isContinuePunchIN = false,
  }) async {
    String punchDirection = direction == 'in' ? 'out' : 'in';
    try {
      String url = '${AppColors.baseURL}attendanceApi/v1/webMobileAttendanceApi';

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? loggedInUserId = prefs.getString('userid') ?? '';

      var request = http.MultipartRequest('POST', Uri.parse(url));
      await Network.applyCommonHeaders(request);

      request.fields['userMasterID'] = userId.toString();
      request.fields['latitude'] = lat.toString();
      request.fields['longitude'] = lon.toString();
      request.fields['address'] = address ?? '';
      request.fields['direction'] = punchDirection;
      request.fields['newpunchin'] = isContinuePunchIN ? 'false' : 'true';
      request.fields['createBy'] = loggedInUserId;
      request.fields['attendnaceFrom'] = "mobile";

      final streamedResponse =
          await request.send().timeout(const Duration(seconds: 100));
      final response = await http.Response.fromStream(streamedResponse);
      ApiResponseHandler.handleResponse(response, url: url);
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      final resp = BaseModel.fromJson(json);

      Navigator.pop(context);
      if (resp.status == 200) {
        await refresh();
        customToast(resp.message ?? '');
      } else {
        customToast(resp.message ?? '');
      }
    } catch (e) {
      customToast(e.toString() ?? '');
      await Future.delayed(const Duration(milliseconds: 500));
      Navigator.pop(context);
    }
  }

  void showPunchDialog({
    required BuildContext context,
    required String userName,
    required String punchStatus,
    required bool isContinuePunchIn,
    required VoidCallback onPunch,
    required VoidCallback? onContinuePunch,
  }) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          titlePadding: EdgeInsets.zero,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          title: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    "${punchStatus == 'in' ? 'Punch Out' : 'Punch In'}",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                ),
              ),
              Positioned(
                right: 5,
                top: 5,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.grey),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: punchStatus == 'in' ? Colors.red.withOpacity(0.1) : Colors.green.withOpacity(0.1),
                ),
                child: Icon(
                  punchStatus == 'in' ? Icons.logout : Icons.login,
                  size: 50,
                  color: punchStatus == 'in' ? Colors.red : Colors.green,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                userName,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 10),
              Text(
                "Are you sure you want to ${punchStatus == 'in' ? 'Punch Out' : 'Punch In'}?",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ],
          ),
          actions: isContinuePunchIn
              ? [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                    child: const Text('New Punch In', style: TextStyle(color: Colors.white)),
                    onPressed: onPunch,
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                    child: const Text('Continued Punch In', style: TextStyle(color: Colors.white)),
                    onPressed: onContinuePunch,
                  ),
                ]
              : [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Cancel", style: TextStyle(color: Colors.grey)),
                  ),
                  ElevatedButton(
                    onPressed: onPunch,
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
                    ),
                    child: Text(punchStatus == 'in' ? "Punch Out" : "Punch In"),
                  ),
                ],
        );
      },
    );
  }

  void _showUnableToGetEmbeddingFromPhotoDialog(String userMasterId) {
    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
    double width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            Navigator.pop(context);
            return true;
          },
          child: AlertDialog(
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            actionsAlignment: MainAxisAlignment.center,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("Unable to fetch face from registered photo.\nPlease re-register your face."),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: width * 0.4,
                      height: width * 0.4,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage('assets/images/face_input.png'))),
                    ),
                    Positioned(
                      bottom: -5,
                      right: -5,
                      child: CircleAvatar(
                        backgroundColor: Colors.red,
                        radius: width * 0.06,
                        child: Text(
                          "!",
                          style: setBigTitleStyle(context).copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        side: const BorderSide(color: Colors.black),
                        backgroundColor: Colors.transparent,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Cancel', style: TextStyle(color: Colors.red)),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        // backgroundColor: ThemeColors.primaryBtnColor,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Register Face',
                      ),
                    ),
                    onPressed: () async {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FaceVerificationList(
                            forceRegisterFace: true,
                            userId: userMasterId,
                          ),
                        ),
                      ).then((_) => refresh());
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  permissionAlertBox({required BuildContext context, required void Function()? onPressed}) {
    return showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            return false;
          },
          child: AlertDialog(
            title: const Text("Enable Location"),
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            actionsAlignment: MainAxisAlignment.center,
            content: const Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [Text('Please Enable Your Location Services')],
            ),
            actions: <Widget>[
              ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      minimumSize: const Size(100, 40),
                      // backgroundColor: ThemeColors.primaryBtnColor,
                      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                  onPressed: onPressed,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      'Confirm',
                    ),
                  )),
            ],
          ),
        );
      },
    );
  }

  void pagination() async {
    if ((_controller.offset == _controller.position.maxScrollExtent) &&
        employeeList.length < totalCount &&
        _loading == false &&
        loadMore == false &&
        hasNextPage == true) {
      setState(() {
        loadMore = true;
        _page += 1;
      });
      await getEmployeeList();
      setState(() {
        loadMore = false;
      });
    } else {
      if (employeeList.length == totalCount) {
        setState(() {
          hasNextPage = false;
        });
      }
    }
  }

  _runFilter() {
    if (_textController.text.isNotEmpty) {
      setState(() {
        searching = true;
      });
      setState(() {
        loadMore = false;
        hasNextPage = true;
        _page = 1;
        totalCount = 0;
        employeeList.clear();
      });
      getEmployeeList();
    } else {
      setState(() {
        searching = false;
      });
      refresh();
    }
  }

  Timer? _debounce;
  IconData onIcon = Icons.arrow_forward;
  IconData offIcon = Icons.arrow_back;

  _onSearchChanged() {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(seconds: 1), () {
      _runFilter();
    });
  }

  Future refresh() async {
    setState(() {
      loadMore = false;
      hasNextPage = true;
      _loading = true;
      _page = 1;
      employeeList.clear();
    });
    getEmployeeList();
  }

  String formatTime(DateTime? utcDateTime) {
    if (utcDateTime == null || utcDateTime == '') {
      return '';
    }
    // Convert the UTC date and time to Indian time (UTC+5:30)
    var indianDateTime = utcDateTime.add(const Duration(hours: 5, minutes: 30));

    // Format the date and time according to the desired format
    var formattedDate = DateFormat('h:mm a').format(indianDateTime);

    return formattedDate;
  }

  showUserFaceNotRegisteredDialog(String userMasterId) {
    if (mounted) {
      setState(() {
        _loading = false;
      });
    }
    double width = MediaQuery.of(context).size.width;
    showDialog(
      context: context,
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            Navigator.pop(context);
            return true;
          },
          child: AlertDialog(
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(20))),
            actionsAlignment: MainAxisAlignment.center,
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text("Your face is not registered.\nPlease register your face."),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: width * 0.4,
                      height: width * 0.4,
                      decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(image: AssetImage('assets/images/face_input.png'))),
                    ),
                    Positioned(
                      bottom: -5,
                      right: -5,
                      child: CircleAvatar(
                        backgroundColor: Colors.red,
                        radius: width * 0.06,
                        child: Text(
                          "!",
                          style: setBigTitleStyle(context).copyWith(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        side: const BorderSide(color: Colors.black),
                        backgroundColor: Colors.transparent,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Cancel', style: TextStyle(color: Colors.red)),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        minimumSize: const Size(100, 40),
                        // backgroundColor: ThemeColors.primaryBtnColor,
                        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15)))),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Register Face',
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => FaceVerificationList(
                            userId: userMasterId,
                          ),
                        ),
                      ).then((_) => refresh());
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
