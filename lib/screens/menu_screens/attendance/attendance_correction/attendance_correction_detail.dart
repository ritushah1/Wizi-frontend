import 'dart:convert';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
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

class DetailAttendanceCorrection extends StatefulWidget {
  final int id;
  final int? approveId;
  final String createdAt;
  final String userId;
  final String attendanceDate;
  final bool isApprove;
  final String? photo;
  const DetailAttendanceCorrection({
    super.key,
    required this.id,
    required this.createdAt,
    this.isApprove = false,
    this.approveId,
    this.photo,
    required this.userId,
    required this.attendanceDate,
  });

  @override
  State<DetailAttendanceCorrection> createState() => _DetailAttendanceCorrectionState();
}

class _DetailAttendanceCorrectionState extends State<DetailAttendanceCorrection> {
  bool _loading = false;
  Data? detailData;
  List<ah.Data> historyDataList = [];
  te.Data? attendanceLog;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
        await _loadAttendanceLog(widget.id);
        await _loadCorrectionHistory();
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          connectionToast(context);
        }
      }
    });
  }

  Future<void> _loadData() async {
    String url = "${AppColors.baseURL}attendanceCorrectionAuthorization/attendanceauthorizationdatabyid/${widget.id}";

    await Network.getRequest<DetailAttendanceCorrectionModel>(
      url: url,
      fromJson: (json) => DetailAttendanceCorrectionModel.fromJson(json),
    ).then((resp) async {
      if (resp.status == 200) {
        detailData = resp.data;
        setState(() {
          _loading = false;
        });
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      } else {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> _loadCorrectionHistory() async {
    setState(() {
      _loading = true;
    });
    String url =
        "${AppColors.baseURL}attendanceCorrection/v1/getAlldata/?userMasterID=${widget.userId}&date=${widget.attendanceDate}";

    await Network.getRequest<ah.AttendanceCorrectionHistory>(
      url: url,
      fromJson: (json) => ah.AttendanceCorrectionHistory.fromJson(json),
    ).then((resp) async {
      if (resp.status == 200) {
        historyDataList = resp.data ?? [];
        setState(() {
          _loading = false;
        });
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      } else {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> _loadAttendanceLog(attendanceCorrectionRequestId) async {
    setState(() {
      _loading = true;
    });
    String url = "${AppColors.baseURL}attendanceCorrectionRequest/v1/getById/${attendanceCorrectionRequestId}";

    await Network.getRequest<te.AttendanceCorrectionLogModel>(
      url: url,
      fromJson: (json) => te.AttendanceCorrectionLogModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        attendanceLog = resp.data;
        setState(() {
          _loading = false;
        });
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      } else {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> _ApproveReject({required int authstatus, required String remark}) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? userId = pref.getString("userid");

      String url = "${AppColors.baseURL}attendanceCorrectionAuthorization/attendancecorrectionauthorizationrequest";

      Map req = {
        "id": widget.approveId,
        "remarks": remark,
        "authstatus": authstatus,
        "attendanceCorrectionRequestId": widget.id,
        "userMasterID": userId
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          Navigator.pop(context, true);
          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          customToast(resp.message.toString());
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
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Attendance Correction Detail",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 8,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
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
                                _getField(
                                  "assets/images/workingarea.png",
                                  "Working Area",
                                  "${getEmployeeWorkingArea(attendanceLog?.employee)}",
                                ),
                              if (getEmployeeDivision(attendanceLog?.employee).toString().trim().isNotEmpty)
                                _getField(
                                  "assets/images/division.png",
                                  "Division",
                                  "${getEmployeeDivision(attendanceLog?.employee)}",
                                ),
                              if (widget.createdAt.trim().isNotEmpty)
                                _getField(
                                  "assets/images/calendar.png",
                                  "Created Date",
                                  DateFormat("dd-MM-yyyy").format(DateTime.parse(widget.createdAt)),
                                ),
                              if (detailData?.attendanceDate != null && detailData!.attendanceDate.toString().trim().isNotEmpty)
                                _getField(
                                  "assets/images/calendar.png",
                                  "Attendance Date",
                                  DateFormat("dd-MM-yyyy").format(DateTime.parse(detailData!.attendanceDate.toString())),
                                ),
                              Builder(
                                builder: (context) {
                                  String remarkText = "";
                                  if (attendanceLog?.attendanceCorrectionReason?.isDefault ?? false) {
                                    remarkText = attendanceLog?.remark ?? '';
                                  } else {
                                    remarkText = attendanceLog?.attendanceCorrectionReason?.reason ?? attendanceLog?.remark ?? '';
                                  }
                                  if (remarkText.trim().isEmpty) {
                                    return const SizedBox.shrink();
                                  }
                                  return _getField(
                                    "assets/images/description.png",
                                    "Remark",
                                    remarkText.trim(),
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (attendanceLog?.attData != null) _buildAttendanceDataCard(),
                    if (attendanceLog?.attendanceCorrectionLogs?.isNotEmpty ?? false)
                      SizedBox(
                        width: double.infinity,
                        child: Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Attendance Correction Log",
                                  style: setMenuTextStyle(context),
                                ),
                                Column(
                                  children: attendanceLog?.attendanceCorrectionLogs?.map((data) {
                                        return Column(
                                          children: [
                                            const Divider(
                                              thickness: 1,
                                            ),
                                            if (data.logDateTime != null && data.logDateTime.toString().trim().isNotEmpty)
                                              _getField(
                                                "assets/images/clock.png",
                                                "${attendanceLog?.correctionStatus == 3 ? 'Log DateTime' : 'DateTime'}",
                                                formatIndianDateAndTime(data.logDateTime.toString()),
                                              ),
                                            if (data.direction != null && data.direction.toString().trim().isNotEmpty)
                                              _getField(
                                                "assets/images/punchin.png",
                                                "Direction",
                                                data.direction.toString(),
                                              ),
                                            if (data.attendanceStatus != null && data.attendanceStatus.toString().trim().isNotEmpty)
                                              Padding(
                                                padding: EdgeInsets.symmetric(
                                                  horizontal: responsiveUi().adjustWidth(width) * 0.015,
                                                  vertical: responsiveUi().adjustHeight(height) * 0.01,
                                                ),
                                                child: Row(
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    Image.asset(
                                                      "assets/images/category.png",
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
                                                        "Attendance Status :",
                                                        style: setTitleStyle(context),
                                                      ),
                                                    ),
                                                    Container(
                                                      padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                                                      decoration: BoxDecoration(
                                                        borderRadius: BorderRadius.circular(10.0),
                                                        color: data.attendanceStatus == "A"
                                                            ? Colors.red
                                                            : data.attendanceStatus == "P"
                                                                ? Colors.green
                                                                : Colors.yellowAccent.shade700,
                                                      ),
                                                      child: Text(
                                                        data.attendanceStatus == "A"
                                                            ? "Absent"
                                                            : data.attendanceStatus == "P"
                                                                ? "Present"
                                                                : "Half day",
                                                        style: setTitleStyle(context).copyWith(
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            if (data.shift?.shiftName != null && data.shift?.shiftName.toString().trim().isNotEmpty == true)
                                              _getField(
                                                "assets/images/lateearlygo.png",
                                                "Shift",
                                                data.shift!.shiftName.toString().trim(),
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
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Attendance Correction History ",
                                  style: setMenuTextStyle(context),
                                ),
                                Column(
                                  children: historyDataList.map((data) {
                                    return Column(
                                      children: [
                                        const Divider(
                                          thickness: 1,
                                        ),
                                        if (data.inDatetime != null && data.inDatetime.toString().trim().isNotEmpty)
                                          _getField(
                                            "assets/images/clock.png",
                                            "In DateTime",
                                            formatIndianDateAndTime(data.inDatetime.toString()),
                                          ),
                                        if (data.outDateTime != null && data.outDateTime.toString().trim().isNotEmpty)
                                          _getField(
                                            "assets/images/clock.png",
                                            "Out DateTime",
                                            formatIndianDateAndTime(data.outDateTime.toString()),
                                          ),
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
                    const SizedBox(
                      height: 8,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
    );
  }

  Widget _getField(String image, String title, String value) {
    if (value.trim().isEmpty || value.trim() == "-" || value.trim() == "--:--") {
      return const SizedBox.shrink();
    }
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

  Widget _buildAttendanceDataCard() {
    final attData = attendanceLog?.attData;
    if (attData == null) return const SizedBox.shrink();

    bool hasInTime = attData.inDatetime?.trim().isNotEmpty == true;
    bool hasOutTime = attData.outDateTime?.trim().isNotEmpty == true;
    bool hasWorkingMinutes = attData.roundOffMinutes != null && attData.roundOffMinutes.toString().trim().isNotEmpty;
    bool hasAttendanceStatus = attData.fulldayhalfday?.trim().isNotEmpty == true;

    bool hasShiftName = attData.shiftName?.trim().isNotEmpty == true;
    bool hasShiftHrs = attData.shifthrs?.trim().isNotEmpty == true;
    bool hasShiftInTime = attData.shiftIntime?.trim().isNotEmpty == true;
    bool hasShiftOutTime = attData.shiftoutTime?.trim().isNotEmpty == true;
    bool hasShiftDetails = hasShiftName || hasShiftHrs || hasShiftInTime || hasShiftOutTime;

    bool hasLogs = attData.attendaceLogs != null && attData.attendaceLogs!.isNotEmpty;

    if (!hasInTime && !hasOutTime && !hasWorkingMinutes && !hasAttendanceStatus && !hasShiftDetails && !hasLogs) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Attendance Data",
                style: setMenuTextStyle(context),
              ),
              const Divider(thickness: 1),
              if (hasInTime)
                _getField(
                  "assets/images/punchin.png",
                  "In Time",
                  attData.inDatetime!,
                ),
              if (hasOutTime)
                _getField(
                  "assets/images/punchout.png",
                  "Out Time",
                  attData.outDateTime!,
                ),
              if (hasWorkingMinutes)
                _getField(
                  "assets/images/clock.png",
                  "Working Minutes",
                  attData.roundOffMinutes.toString(),
                ),
              if (hasAttendanceStatus) ...[
                if (hasInTime || hasOutTime || hasWorkingMinutes) const Divider(thickness: 1),
                _getField(
                  "assets/images/category.png",
                  "Attendance Status",
                  attData.fulldayhalfday!,
                ),
              ],
              if (hasShiftDetails) ...[
                if (hasInTime || hasOutTime || hasWorkingMinutes || hasAttendanceStatus) const Divider(thickness: 1),
                Text(
                  "Shift",
                  style: setMenuTextStyle(context),
                ),
                const SizedBox(height: 4),
                if (hasShiftName)
                  _getField(
                    "assets/images/lateearlygo.png",
                    "Shift",
                    attData.shiftName!.trim(),
                  ),
                if (hasShiftHrs)
                  _getField(
                    "assets/images/clock.png",
                    "Shift Hours",
                    attData.shifthrs!,
                  ),
                if (hasShiftInTime)
                  _getField(
                    "assets/images/punchin.png",
                    "Shift In Time",
                    attData.shiftIntime!,
                  ),
                if (hasShiftOutTime)
                  _getField(
                    "assets/images/punchout.png",
                    "Shift Out Time",
                    attData.shiftoutTime!,
                  ),
              ],
              if (hasLogs) ...[
                const SizedBox(height: 12),
                Text(
                  "Attendance Logs",
                  style: setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: attData.attendaceLogs!.asMap().entries.map((entry) {
                      final index = entry.key;
                      final log = entry.value;
                      final bool isIn = log.direction?.toLowerCase() == "in";

                      return Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          border: Border(
                            bottom: BorderSide(
                              color: index == attData.attendaceLogs!.length - 1
                                  ? Colors.transparent
                                  : Colors.grey.shade200,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            // Clean Text Label instead of an icon
                            Text(
                              "Punch ${isIn ? 'In' : 'Out'}",
                              style: setTitleStyle(context).copyWith(
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(width: 8),

                            // Minimal indicator dot/pill just for quick visual reference
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: isIn ? Colors.green : Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),

                            const Spacer(),

                            // Timestamp pushed completely to the right
                            if (log.logDateTime?.isNotEmpty == true)
                              Text(
                                log.logDateTime!,
                                style: setTitleStyle(context).copyWith(
                                  color: Colors.grey.shade600,
                                ),
                              ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAuthorizationDetailCard() {
    return SizedBox(
      width: double.infinity,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Authorization List - ",
                    style: setMenuTextStyle(context),
                  ),
                  if (detailData?.authorizationCriteria != null &&
                      detailData!.authorizationCriteria.toString().trim().isNotEmpty)
                    Text("${detailData?.authorizationCriteria}"),
                ],
              ),
              if (detailData?.authUserStatus != null && detailData!.authUserStatus!.isNotEmpty) ...[
                Column(
                  children: detailData!.authUserStatus!.map((data) {
                    return Column(
                      children: [
                        const Divider(),
                        ListTile(
                          contentPadding: const EdgeInsets.all(0),
                          leading: UserImageAlt(
                            data.displayName ?? "",
                            MediaQuery.of(context).size.width * 0.04,
                            radius: MediaQuery.of(context).size.width * 0.061,
                          ),
                          title: Row(
                            children: [
                              Flexible(
                                child: Text(
                                  "${data.displayName}",
                                  style: setTitleStyle(context),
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
                                            userId: data.userMasterID,
                                          ),
                                        ),
                                      );
                                    } else {
                                      connectionToast(context);
                                    }
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 4.0),
                                    child: const Icon(
                                      Icons.info_outline,
                                      color: AppColors.infoIconColor,
                                      size: 20,
                                    ),
                                  )),
                            ],
                          ),
                          subtitle: widget.isApprove || data.remarks == null || data.remarks!.trim().isEmpty
                              ? null
                              : Text(
                                  data.remarks!,
                                  style: setSubTitleStyle(context),
                                ),
                          trailing: Container(
                            padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              color: data.authstatus == 0
                                  ? Colors.red
                                  : data.authstatus == 1
                                      ? Colors.green
                                      : Colors.yellowAccent.shade700,
                            ),
                            child: Text(
                                data.authstatus == 0
                                    ? "Reject"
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
                if (widget.isApprove)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: StadiumBorder(),
                            backgroundColor: Colors.green,
                          ),
                          onPressed: () async {
                            var result = await checkConnectivity();
                            if (result) {
                              _showCustomAlertDialog(
                                title: "Approve",
                                context: context,
                                onTap: () {
                                  if (_formKey.currentState!.validate()) {
                                    _ApproveReject(authstatus: 1, remark: _remarkController.text);
                                    Navigator.of(context).pop();
                                  }
                                },
                                btnName: "Approve",
                              );
                            } else {
                              connectionToast(context);
                            }
                          },
                          child: Text(
                            "Approve",
                            style: setButtonTextStyle(context),
                          ),
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          shape: StadiumBorder(),
                          backgroundColor: Colors.red.shade500,
                        ),
                        onPressed: () async {
                          var result = await checkConnectivity();
                          if (result) {
                            _showCustomAlertDialog(
                              title: "Reject",
                              context: context,
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  _ApproveReject(authstatus: 0, remark: _remarkController.text);
                                  Navigator.of(context).pop();
                                }
                              },
                              btnName: "Reject",
                            );
                          } else {
                            connectionToast(context);
                          }
                        },
                        child: Text(
                          "Reject",
                          style: setButtonTextStyle(context),
                        ),
                      ),
                    ],
                  ),
              ] else ...[
                Center(
                  child: Text(
                    "No Authorization Details Available",
                    style: setTitleStyle(context),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  final TextEditingController _remarkController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _showCustomAlertDialog(
      {required BuildContext context, required String title, required String btnName, required VoidCallback onTap}) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            "${title}",
            style: setBigTitleStyle(context),
          ),
          content: Form(
            key: _formKey,
            child: TextFormField(
              controller: _remarkController,
              decoration: const InputDecoration(
                labelText: "Remark *",
                hintText: "Enter your remark here",
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Remark is required';
                }
                return null;
              },
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text(btnName),
              onPressed: onTap,
            ),
          ],
        );
      },
    );
  }
}
