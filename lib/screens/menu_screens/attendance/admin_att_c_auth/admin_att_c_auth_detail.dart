import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/attendance/attendance_correction/attendance_correction_log_model.dart' as te;
import 'package:hrms/models/menu/attendance/attendance_correction/detail_attendance_correction_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../../../custom_widgets/user_info/user_info_card.dart';
import '../../../../models/menu/attendance/attendance_correction/ac_history_model.dart' as ah;

class AdminAttCAuthDetailScreen extends StatefulWidget {
  final int id;
  final String createdAt;
  final String userId;
  final String attendanceDate;
  final String? photo;
  final int? overallStatus;

  const AdminAttCAuthDetailScreen({
    super.key,
    required this.id,
    required this.createdAt,
    required this.userId,
    required this.attendanceDate,
    this.photo,
    this.overallStatus,
  });

  @override
  State<AdminAttCAuthDetailScreen> createState() => _AdminAttCAuthDetailScreenState();
}

class _AdminAttCAuthDetailScreenState extends State<AdminAttCAuthDetailScreen> {
  bool _loading = false;
  Data? detailData;
  List<ah.Data> historyDataList = [];
  te.Data? attendanceLog;
  final TextEditingController _remarkController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadAllData();
    });
  }

  Future<void> _loadAllData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      await Future.wait([
        _loadData(),
        _loadAttendanceLog(widget.id),
        _loadCorrectionHistory(),
      ]);
      setState(() {
        _loading = false;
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

  Future<void> _loadData() async {
    String url = "${AppColors.baseURL}attendanceCorrectionAuthorization/attendanceauthorizationdatabyid/${widget.id}";
    await Network.getRequest<DetailAttendanceCorrectionModel>(
      url: url,
      fromJson: (json) => DetailAttendanceCorrectionModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        detailData = resp.data;
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      }
    }).catchError((e) {});
  }

  Future<void> _loadCorrectionHistory() async {
    String url =
        "${AppColors.baseURL}attendanceCorrection/v1/getAlldata/?userMasterID=${widget.userId}&date=${widget.attendanceDate}";
    await Network.getRequest<ah.AttendanceCorrectionHistory>(
      url: url,
      fromJson: (json) => ah.AttendanceCorrectionHistory.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        historyDataList = resp.data ?? [];
      }
    }).catchError((e) {});
  }

  Future<void> _loadAttendanceLog(attendanceCorrectionRequestId) async {
    String url = "${AppColors.baseURL}attendanceCorrectionRequest/v1/getById/${attendanceCorrectionRequestId}";
    await Network.getRequest<te.AttendanceCorrectionLogModel>(
      url: url,
      fromJson: (json) => te.AttendanceCorrectionLogModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        attendanceLog = resp.data;
      }
    }).catchError((e) {});
  }

  Future<void> _approveRejectAdmin({required int authstatus, required String remark}) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}attendanceCorrectionAuthorization/v1/approveRejectAdminAttendanceAuthorization";
      Map req = {
        "attendanceCorrectionRequestId": widget.id,
        "authstatus": authstatus,
        "rejectionRemarks": remark,
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          Navigator.pop(context, true);
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          customToast(resp.message.toString());
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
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

  String getStatus(int? status) {
    if (status == 0) {
      return "Pending";
    } else if (status == 1) {
      return "Pending";
    } else if (status == 2) {
      return "Pending";
    } else if (status == 3) {
      return "Accepted";
    } else {
      return "Rejected";
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text("Attendance Correction Detail", style: setAppBarStyle(context)),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          child: Column(
                            children: [
                              EmployeeCard(
                                width: MediaQuery.of(context).size.width,
                                displayName: attendanceLog?.employee?.displayName ?? '',
                                code: getEmployeeCode(attendanceLog?.employee),
                                branch: getEmployeeBranch(attendanceLog?.employee),
                                designation: getEmployeeDesignation(attendanceLog?.employee),
                                department: getEmployeeDepartment(attendanceLog?.employee),
                                context: context,
                                profilePicUrl: widget.photo,
                                userMasterID: attendanceLog?.userMasterID,
                              ),
                              if (getEmployeeWorkingArea(attendanceLog?.employee).toString().trim().isNotEmpty)
                                _getField("assets/images/workingarea.png", "Working Area",
                                    getEmployeeWorkingArea(attendanceLog?.employee)),
                              if (getEmployeeDivision(attendanceLog?.employee).toString().trim().isNotEmpty)
                                _getField("assets/images/division.png", "Division",
                                    getEmployeeDivision(attendanceLog?.employee)),
                              _getField(
                                "assets/images/calendar.png",
                                "Attendance Date",
                                detailData?.attendanceDate == null || detailData?.attendanceDate == ""
                                    ? "-"
                                    : DateFormat("dd-MM-yyyy").format(DateTime.parse("${detailData?.attendanceDate}")),
                              ),
                              _getField(
                                "assets/images/description.png",
                                "Remark",
                                "${attendanceLog?.attendanceCorrectionReason?.isDefault ?? false ? attendanceLog?.remark : attendanceLog?.attendanceCorrectionReason?.reason ?? ''}",
                              ),
                              _getField(
                                "assets/images/calendar.png",
                                "Created Date",
                                widget.createdAt.isNotEmpty
                                    ? DateFormat("dd-MM-yyyy").format(DateTime.parse(widget.createdAt))
                                    : "-",
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Attendance Correction Log", style: setMenuTextStyle(context)),
                              Column(
                                children: attendanceLog?.attendanceCorrectionLogs?.map((data) {
                                      return Column(
                                        children: [
                                          const Divider(thickness: 1),
                                          _getField(
                                            "assets/images/clock.png",
                                            attendanceLog?.correctionStatus == 3 ? 'Log DateTime' : 'DateTime',
                                            data.logDateTime == null || data.logDateTime == ""
                                                ? "--:--"
                                                : formatIndianDate(data.logDateTime.toString()),
                                          ),
                                          _getField(
                                            "assets/images/punchin.png",
                                            "Direction",
                                            data.direction ?? "-",
                                          ),
                                          Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: responsiveUi().adjustWidth(width) * 0.015,
                                                vertical: responsiveUi().adjustHeight(height) * 0.01),
                                            child: Row(
                                              children: [
                                                Image.asset("assets/images/category.png",
                                                    width: responsiveUi().IncreaseWidth(width) * 0.05,
                                                    fit: BoxFit.cover),
                                                Padding(
                                                    padding: EdgeInsets.symmetric(horizontal: width * 0.015),
                                                    child: Text("Attendance Status :", style: setTitleStyle(context))),
                                                if (data.attendanceStatus != null && data.attendanceStatus != "")
                                                  Container(
                                                    padding: const EdgeInsets.all(8),
                                                    decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(10),
                                                        color: data.attendanceStatus == "A"
                                                            ? Colors.red
                                                            : data.attendanceStatus == "P"
                                                                ? Colors.green
                                                                : Colors.amber),
                                                    child: Text(
                                                        data.attendanceStatus == "A"
                                                            ? "Absent"
                                                            : data.attendanceStatus == "P"
                                                                ? "Present"
                                                                : "Half day",
                                                        style: const TextStyle(color: Colors.white)),
                                                  )
                                                else
                                                  Text("-", style: setTitleStyle(context)),
                                              ],
                                            ),
                                          ),
                                        ],
                                      );
                                    }).toList() ??
                                    [const Center(child: Text("No logs available"))],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (historyDataList.isNotEmpty)
                      SizedBox(
                        width: double.infinity,
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Attendance Correction History", style: setMenuTextStyle(context)),
                                Column(
                                  children: historyDataList.map((data) {
                                    return Column(
                                      children: [
                                        const Divider(thickness: 1),
                                        _getField(
                                            "assets/images/clock.png",
                                            "In DateTime",
                                            data.inDatetime == null || data.inDatetime == ""
                                                ? "--:--"
                                                : formatIndianDate(data.inDatetime.toString())),
                                        _getField(
                                            "assets/images/clock.png",
                                            "Out DateTime",
                                            data.outDateTime == null || data.outDateTime == ""
                                                ? "--:--"
                                                : formatIndianDate(data.outDateTime.toString())),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    _buildAuthorizationDetailCard(),
                  ],
                ),
              ),
            ),
          ),
          if (_loading) loadingProgressbar(),
        ],
      ),
    );
  }

  Widget _getField(String image, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(image,
              width: 20, fit: BoxFit.cover, errorBuilder: (c, o, s) => const Icon(Icons.error, size: 20)),
          const SizedBox(width: 10),
          Text("$title :", style: setTitleStyle(context)),
          const SizedBox(width: 5),
          Expanded(child: Text(value, style: setTitleStyle(context), overflow: TextOverflow.fade)),
        ],
      ),
    );
  }

  Widget _buildAuthorizationDetailCard() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Authorization List", style: setMenuTextStyle(context)),
                Text(detailData?.authorizationCriteria ?? "-"),
              ],
            ),
            if (detailData?.authUserStatus != null && detailData!.authUserStatus!.isNotEmpty)
              Column(
                children: detailData!.authUserStatus!.map((data) {
                  return Column(
                    children: [
                      const Divider(),
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: UserImageAlt(data.displayName ?? "", 16, radius: 24),
                        title: Row(
                          children: [
                            Flexible(child: Text(data.displayName ?? "", style: setTitleStyle(context))),
                            IconButton(
                              icon: const Icon(Icons.info_outline, color: AppColors.infoIconColor, size: 20),
                              onPressed: () => Navigator.push(context,
                                  MaterialPageRoute(builder: (_) => UserInfoScreen(userId: data.userMasterID))),
                            ),
                          ],
                        ),
                        subtitle:
                            Text(data.remarks?.isEmpty ?? true ? "-" : data.remarks!, style: setSubTitleStyle(context)),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: data.authstatus == 0
                                ? Colors.red
                                : data.authstatus == 1
                                    ? Colors.green
                                    : Colors.amber,
                          ),
                          child: Text(
                              data.authstatus == 0
                                  ? "Rejected"
                                  : data.authstatus == 1
                                      ? "Approved"
                                      : "Pending",
                              style: setButtonTextStyle(context)),
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),
            if (getStatus(widget.overallStatus) == "Pending")
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(shape: const StadiumBorder(), backgroundColor: Colors.green),
                    onPressed: () => _showRemarkDialog("Approve", 1),
                    child: Text("Approve", style: setButtonTextStyle(context)),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(shape: const StadiumBorder(), backgroundColor: Colors.red),
                    onPressed: () => _showRemarkDialog("Reject", 0),
                    child: Text("Reject", style: setButtonTextStyle(context)),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  void _showRemarkDialog(String title, int status) {
    _remarkController.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title, style: setBigTitleStyle(context)),
        content: Form(
          key: _formKey,
          child: TextFormField(
            controller: _remarkController,
            decoration: const InputDecoration(hintText: "Enter Remark"),
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          TextButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                Navigator.pop(context);
                _approveRejectAdmin(authstatus: status, remark: _remarkController.text.trim());
              }
            },
            child: Text(title),
          ),
        ],
      ),
    );
  }
}
