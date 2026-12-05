import 'dart:convert';
import 'package:hrms/custom_widgets/user_info/user_info_card.dart';
import 'package:hrms/custom_widgets/misc/no_internet_view.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_auth_diloag.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/models/menu/attendance/attendance_correction_auth/attendance_correction_auth_model.dart';
import 'package:hrms/models/menu/attendance/attendance_correction_auth/attendance_correction_auth_model.dart' as ac;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_correction/attendance_correction_detail.dart';

class AttendanceCorrectionReqScreen extends StatefulWidget {
  const AttendanceCorrectionReqScreen({super.key});

  @override
  State<AttendanceCorrectionReqScreen> createState() => _AttendanceCorrectionReqScreenState();
}

class _AttendanceCorrectionReqScreenState extends State<AttendanceCorrectionReqScreen> with ConnectivityMixin {
  bool _loading = true;
  var startDate, endDate;
  List<Data> dataList = [];
  int page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  bool isEdit = true;
  bool isAdd = true;
  bool isDelete = true;
  List<int?> userIds = [];
  int? reqStatus = 2;
  int? companyMasterID;

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    endDateCtrl.dispose();
    startDateCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) async {
      scrollController.addListener(pagination);
      _loadData();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    if (dataList.isEmpty) {
      _loadData();
    }
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          page += 1;
        });
        _loadData();
      } else {
        connectionToast(context);
      }
    }
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? userId = pref.getString("userid");

      String url = "${AppColors.baseURL}attendanceCorrectionAuthorization/listAttendaceAuthorization";

      Map req = {
        "limit": 10,
        "page": page,
        "userMasterID": userId,
        "user": userIds.isEmpty ? "" : userIds,
        "status": reqStatus,
        "companyMasterID": companyMasterID,
      };

      if (startDate != null) {
        req["startdate"] = startDate;
      }
      if (endDate != null) {
        req["enddate"] = endDate;
      }

      await Network.postRequest<AttendanceCorrectionAuthModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AttendanceCorrectionAuthModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }

          totalCount = resp.totalcount!;

          resp.data?.forEach((element) {
            dataList.add(element);
          });
          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.serverError);
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Attendance Correction Authorization",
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
              var data = await showDialog(
                  barrierDismissible: false,
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                        title: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                "Attendance Correction Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                            ),
                            setCloseIconStyle(context),
                          ],
                        ),
                        insetPadding: setPaddingStyle(context),
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(
                            Radius.circular(15.0),
                          ),
                        ),
                        content: const LeaveAuthFilter(),
                      ));
              if (data != null) {
                userIds = data['userid'];
                reqStatus = data['status'];
                companyMasterID = data["companyId"];
                if (data['startdate'] != null) {
                  startDate = data['startdate'];
                  startDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                }
                if (data['enddate'] != null) {
                  endDate = data['enddate'];
                  endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                }
                page = 1;
                totalCount = 0;
                setState(() {
                  _loading = true;
                });
                await _loadData();
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || dataList.isNotEmpty,
            child: wasOffline && dataList.isEmpty
                ? const NoInternetView()
                : dataList.isNotEmpty
                    ? Column(
                        children: [
                          startDateCtrl.text.isEmpty ||
                                  startDateCtrl.text == "" ||
                                  endDateCtrl.text.isEmpty ||
                                  endDateCtrl.text == ""
                              ? Container()
                              : filterCard(),
                          Expanded(
                            child: ListView.builder(
                              shrinkWrap: true,
                              controller: scrollController,
                              itemCount: dataList.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10),
                                  child: AttendanceCorrection(index),
                                );
                              },
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          startDateCtrl.text.isEmpty ||
                                  startDateCtrl.text == "" ||
                                  endDateCtrl.text.isEmpty ||
                                  endDateCtrl.text == ""
                              ? Container()
                              : filterCard(),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.35,
                          ),
                          const EmptyWidget(msg: 'No data available!'),
                        ],
                      ),
          ),
          Visibility(visible: _loading, child: loadingProgressbar()),
        ],
      ),
    );
  }

  Column AttendanceCorrection(index) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        countWidget(index, totalCount, context),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: primaryDecoration(),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                      padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5.0),
                          color: dataList[index].attendanceCorrectionRequest?.authorizationStatus == 4
                              ? Color(0xFFFFC3BF)
                              : dataList[index].attendanceCorrectionRequest?.authorizationStatus == 3
                                  ? Color(0xFFDBF9E8)
                                  : Color(0xFFFFE5B7),
                          border: Border.all(
                            color: dataList[index].attendanceCorrectionRequest?.authorizationStatus == 4
                                ? Color(0xFFF64D43)
                                : dataList[index].attendanceCorrectionRequest?.authorizationStatus == 3
                                    ? Color(0xFF4FA365)
                                    : Color(0xFFFCB63B),
                          )),
                      child: Text(
                        "${dataList[index].attendanceCorrectionRequest?.authorizationStatus == 4 ? "REJECTED" : dataList[index].attendanceCorrectionRequest?.authorizationStatus == 3 ? "APPROVED" : "PENDING"}",
                        style: setLeaveApplicationTextStyle(
                          context,
                          dataList[index].attendanceCorrectionRequest?.authorizationStatus == 4
                              ? Color(0xFFF64D43)
                              : dataList[index].attendanceCorrectionRequest?.authorizationStatus == 3
                                  ? Color(0xFF4FA365)
                                  : Color(0xFFFCB63B),
                        ),
                      ))
                ],
              ),
              EmployeeCard(
                width: MediaQuery.of(context).size.width,
                profilePicUrl: dataList[index].attendanceCorrectionRequest?.employee?.photo,
                displayName: dataList[index].attendanceCorrectionRequest?.employee?.displayName ?? '',
                userMasterID: dataList[index].attendanceCorrectionRequest!.employee!.userMasterID,
                code: getEmployeeCode(dataList[index].attendanceCorrectionRequest?.employee),
                branch: getEmployeeBranch(dataList[index].attendanceCorrectionRequest?.employee),
                designation: getEmployeeDesignation(dataList[index].attendanceCorrectionRequest?.employee),
                department: getEmployeeDepartment(dataList[index].attendanceCorrectionRequest?.employee),
                context: context,
              ),
              // _getField(
              //   "assets/images/employee_pass_icon.png",
              //   "Employee Code",
              //   "${getEmployeeCode(dataList[index].attendanceCorrectionRequest?.employee)}",
              // ),
              // _getField(
              //   "assets/images/branch.png",
              //   "Branch ",
              //   "${getEmployeeBranch(dataList[index].attendanceCorrectionRequest?.employee)}",
              // ),
              // _getField(
              //   "assets/images/department.png",
              //   "Department",
              //   "${getEmployeeDepartment(dataList[index].attendanceCorrectionRequest?.employee)}",
              // ),
              // _getField(
              //   "assets/images/designation.png",
              //   "Designation",
              //   "${getEmployeeDesignation(dataList[index].attendanceCorrectionRequest?.employee)}",
              // ),
              _getField(
                "assets/images/description.png",
                "Remark",
                "${dataList[index].attendanceCorrectionRequest?.remark == null || dataList[index].attendanceCorrectionRequest?.remark == "" ? "-" : dataList[index].attendanceCorrectionRequest?.remark}",
              ),
              _getField(
                "assets/images/date.png",
                "Attendance Date",
                "${dataList[index].attendanceCorrectionRequest?.attendanceDate == null || dataList[index].attendanceCorrectionRequest?.attendanceDate == "" ? "-" : DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].attendanceCorrectionRequest!.attendanceDate.toString()))}",
              ),
              _getField(
                "assets/images/date.png",
                "Created Date",
                "${dataList[index].createdAt == null || dataList[index].createdAt == "" ? "-" : DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].createdAt.toString()))}",
              ),
              const Divider(),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(shape: StadiumBorder()),
                    onPressed: () async {
                      var result = await checkConnectivity();
                      if (result) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailAttendanceCorrection(
                              approveId: dataList[index].id,
                              isApprove:
                                  getAuthStatus(dataList[index].attendanceCorrectionRequest?.authorizationStatus) ==
                                      "Pending",
                              createdAt: dataList[index].createdAt.toString(),
                              photo: dataList[index].attendanceCorrectionRequest?.employee?.photo,
                              id: dataList[index].attendanceCorrectionRequestId!,
                              userId: dataList[index].attendanceCorrectionRequest!.employee!.userMasterID.toString(),
                              attendanceDate: dataList[index].attendanceCorrectionRequest?.attendanceDate ?? '',
                            ),
                          ),
                        ).then((value) async {
                          if (value == true) {
                            setState(() {
                              _loading = true;
                            });
                            page = 1;
                            totalCount = 0;
                            await _loadData();
                          }
                        });
                      } else {
                        connectionToast(context);
                      }
                    },
                    child: Text(
                      "Show Data",
                      style: setButtonTextStyle(context),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        paddingWidget(index, totalCount)
      ],
    );
  }

  String getAuthStatus(dynamic status) {
    final s = status?.toString();
    if (s == null) return '';

    if (["0", "1", "2"].contains(s)) {
      return "Pending";
    } else if (s == "3") {
      return "Approved";
    }
    return "Rejected";
  }

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: responsiveUi().IncreaseWidth(width) * 0.05,
            fit: BoxFit.cover,
            errorBuilder: (context, obj, stacktrace) {
              return const Icon(Icons.error);
            },
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.015,
            ),
            child: Text(
              "$title :",
              style: setTitleStyle(context),
            ),
          ),
          Expanded(
              child: Text(
            "$value",
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          )),
        ],
      ),
    );
  }

  String getEmployeeCode(dynamic details) {
    ac.Employee? userMaster = details is ac.Employee? ? details : null;
    if (userMaster == null ||
        userMaster.employeeJoiningDetails == null ||
        userMaster.employeeJoiningDetails!.isEmpty ||
        userMaster.employeeJoiningDetails?.first.employeeCode == null ||
        userMaster.employeeJoiningDetails?.first.employeeCode.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeJoiningDetails!.first.employeeCode!;
    }
  }

  String getEmployeeBranch(dynamic details) {
    ac.Employee? userMaster = details is ac.Employee? ? details : null;

    if (userMaster == null ||
        userMaster.employeeBranches == null ||
        userMaster.employeeBranches!.isEmpty ||
        userMaster.employeeBranches?.first.branchMaster == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeBranches!.first.branchMaster!.branchName!;
    }
  }

  String getEmployeeWorkingArea(dynamic details) {
    ac.Employee? userMaster = details is ac.Employee? ? details : null;

    if (userMaster == null ||
        userMaster.employeeWorkingAreas == null ||
        userMaster.employeeWorkingAreas!.isEmpty ||
        userMaster.employeeWorkingAreas?.first.workingArea == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeWorkingAreas!.first.workingArea!.workingAreaName!;
    }
  }

  String getEmployeeDivision(dynamic details) {
    ac.Employee? userMaster = details is ac.Employee? ? details : null;

    if (userMaster == null ||
        userMaster.employeeDivisions == null ||
        userMaster.employeeDivisions!.isEmpty ||
        userMaster.employeeDivisions?.first.division == null ||
        userMaster.employeeDivisions?.first.division?.divisionName == null ||
        userMaster.employeeDivisions?.first.division?.divisionName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDivisions!.first.division!.divisionName!;
    }
  }

  String getEmployeeDepartment(dynamic details) {
    ac.Employee? userMaster = details is ac.Employee? ? details : null;

    if (userMaster == null ||
        userMaster.employeeDepartments == null ||
        userMaster.employeeDepartments!.isEmpty ||
        userMaster.employeeDepartments?.first.department == null ||
        userMaster.employeeDepartments?.first.department?.departmentName == null ||
        userMaster.employeeDepartments?.first.department?.departmentName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDepartments!.first.department!.departmentName!;
    }
  }

  String getEmployeeDesignation(dynamic details) {
    ac.Employee? userMaster = details is ac.Employee? ? details : null;

    if (userMaster == null ||
        userMaster.employeeDesignations == null ||
        userMaster.employeeDesignations!.isEmpty ||
        userMaster.employeeDesignations?.first.designation == null ||
        userMaster.employeeDesignations?.first.designation?.designationName == null ||
        userMaster.employeeDesignations?.first.designation?.designationName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDesignations!.first.designation!.designationName!;
    }
  }

  Widget filterCard() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        width: double.infinity,
        decoration: primaryDecoration(),
        padding: const EdgeInsets.all(5),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextFormField(
                    readOnly: true,
                    controller: startDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'From Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextFormField(
                    readOnly: true,
                    controller: endDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'To Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.01,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
