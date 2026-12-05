import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:hrms/models/menu/Me%20menu/attendance_policy_model.dart' as ap;
import 'package:hrms/models/menu/master/ad_reason_models/ad_logs_model.dart' as al;
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/base_model.dart';
import 'package:hrms/models/menu/attendance/attendance_correction/edit_attendance_correction_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/models/shift_data_model.dart' as se;
import 'package:hrms/models/menu/master/ad_reason_models/ad_reason_list_model.dart' as te;

class AddAttendanceCorrectionReq extends StatefulWidget {
  final bool isEdit;
  final int? attendanceCorrectionId;
  final String? date;

  const AddAttendanceCorrectionReq({super.key, this.isEdit = false, this.attendanceCorrectionId, this.date});

  @override
  State<AddAttendanceCorrectionReq> createState() => _AddAttendanceCorrectionReqState();
}

class _AddAttendanceCorrectionReqState extends State<AddAttendanceCorrectionReq> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = false;
  String radioValue = "timeCorrection";
  TextEditingController attendanceDateCtrl = TextEditingController();
  TextEditingController startLogDateCtrl = TextEditingController();
  TextEditingController endLogDateCtrl = TextEditingController();
  List<LogEvent> logEntries = [];
  DateTime? selectedAttendanceDate;
  DateTime? selectedInDateTime, selectedOutDateTime;
  TextEditingController inDateController = TextEditingController();
  TextEditingController outDateController = TextEditingController();
  var startDateCorrection, endDateCorrection;
  var initStartDateCorrection, initEndDateCorrection;
  List<te.Data> reasonList = [];
  late DateTime _attendanceDate;
  bool isDescriptionOnly = false;

  @override
  void initState() {
    super.initState();
    _initAttendanceDate();
    _bindDateToUI();

    SchedulerBinding.instance.addPostFrameCallback((_) {
      _loadInitialData();
    });
  }

  void _initAttendanceDate() {
    if (widget.date == null || widget.date!.trim().isEmpty) {
      _attendanceDate = DateTime.now();
    } else {
      try {
        _attendanceDate = DateTime.parse(widget.date!);
      } catch (_) {
        _attendanceDate = DateTime.now();
      }
    }
  }

  void _bindDateToUI() {
    selectedAttendanceDate = _attendanceDate;
    attendanceDateCtrl.text = DateFormat('dd-MM-yyyy').format(_attendanceDate);
  }

  Future<void> _loadInitialData() async {
    setState(() => _loading = true);

    final isConnected = await checkConnectivity();
    if (!isConnected) {
      if (!mounted) return;
      setState(() => _loading = false);
      connectionToast(context);
      return;
    }

    await _loadCompanyData();
    await _loadReasonsList();
    await _loadUserAttendancePolicy();
    await _loadShiftData();

    if (widget.isEdit) {
      await _loadEditData();
    } else {
      if (widget.date == null) {
        resetData();
        _attendanceDate = DateTime.now();
        _bindDateToUI();
      }
    }
    await _loadAttendanceLog();

    if (mounted) {
      setState(() => _loading = false);
    }
  }

  void setCalenderData() {
    try {
      if (adHistory?.inDatetime != null && adHistory?.inDatetime.toString().trim() != '') {
        DateTime date1 = DateTime.parse(adHistory!.inDatetime.toString());
        var convertTime = DateFormat("HH:mm")
            .format(DateTime(date1.year, date1.month, date1.day, date1.hour + 5, date1.minute + 30).toLocal());
        startDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
        initStartDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
        inDateController.text = convertDateToCurrent(adHistory!.inDatetime.toString());
        selectedInDateTime = date1;
      }
      if (adHistory?.outDateTime != null && adHistory?.outDateTime.toString().trim() != '') {
        DateTime date1 = DateTime.parse(adHistory!.outDateTime.toString());
        var convertTime = DateFormat("HH:mm")
            .format(DateTime(date1.year, date1.month, date1.day, date1.hour + 5, date1.minute + 30).toLocal());
        endDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
        initEndDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
        outDateController.text = convertDateToCurrent(adHistory!.outDateTime.toString());
        selectedOutDateTime = date1;
      }

      if (adHistory?.attendancelogs != null && adHistory!.attendancelogs!.isEmpty) {
        logEntries.clear();
        logEntries.add(LogEvent(
          logId: null,
          logDateTime: TextEditingController(),
          direction: TextEditingController(text: "IN"),
          oldLogDateTime: '',
          oldDirection: 'IN',
        ));
      } else {
        logEntries.clear();
        adHistory?.attendancelogs?.forEach((element) {
          logEntries.add(LogEvent(
              logId: element.attendanceLogID,
              logDateTime: TextEditingController(text: convertDateToCurrent(element.logDateTime.toString())),
              direction: TextEditingController(text: element.direction.toString().toUpperCase()),
              oldLogDateTime: '',
              oldDirection: element.direction.toString().toUpperCase(),
              isValueChange: false));
        });
      }
      for (var shift in shiftDataList) {
        if (shift.shiftID.toString() == adHistory?.shift.toString()) {
          _selectedShift = shift;
          selectedShiftId = shift.shiftID;
        }
      }
      setStartEndLogDate();
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Data? editData;
  List<se.Data> shiftDataList = [];

  _loadShiftData() async {
    setState(() {
      _loading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("userid");

    String url = AppColors.baseURL + "shift/v1/getUserListOfShift";
    Map req = {"attendanceDate": convertDDtoYYYY(attendanceDateCtrl.text), "userMasterID": userId};
    await Network.postRequest<se.ShiftDataModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => se.ShiftDataModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        shiftDataList.clear();
        resp.data?.forEach((element) {
          shiftDataList.add(element);
        });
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
      }
    }).catchError((e) {
      setState(() {
        _loading = false;
      });
    });
  }

   _loadEditData() async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();

    if (result) {
      String url = AppColors.baseURL + "attendanceCorrectionRequest/v1/getById/${widget.attendanceCorrectionId}";

      await Network.getRequest<EditAttendanceCorrectionModel>(
        url: url,
        fromJson: (json) => EditAttendanceCorrectionModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          editData = resp.data;
          if (editData?.attnCorrPermission == "DESC_ONLY") {
            isDescriptionOnly = true;
          }
          if (editData?.attendanceCorrectionReason != null) {
            for (var data in reasonList) {
              if (data.attendanceCorrectionReasonID.toString() ==
                  editData?.attendanceCorrectionReason?.attendanceCorrectionReasonID.toString()) _selectReason = data;
              textAreaVisibility = _selectReason?.isDefault ?? false;
              break;
            }
          }
          if (editData?.remark != null && editData!.remark.toString().isNotEmpty) {
            remarkControl.text = editData!.remark!;
          }
          // Format attendance date
          attendanceDateCtrl.text = editData?.attendanceDate == null || editData?.attendanceDate == ""
              ? "-"
              : DateFormat("dd-MM-yyyy").format(DateTime.parse(editData!.attendanceDate.toString()));

          selectedAttendanceDate = editData?.attendanceDate == null || editData?.attendanceDate == ""
              ? DateTime.now()
              : DateTime.parse(editData!.attendanceDate.toString());

          logEntries = [];

          if (editData?.attendanceCorrectionLogs != null && editData!.attendanceCorrectionLogs!.isNotEmpty) {
            if (editData?.correctionStatus == 2) {
              //set shift
              if (editData?.attendanceCorrectionLogs != null && editData!.attendanceCorrectionLogs!.isNotEmpty) {
                for (var element in shiftDataList) {
                  if (element.shiftID.toString() == editData?.attendanceCorrectionLogs?.first.shiftID.toString()) {
                    _selectedShift = element;
                    selectedShiftId = element.shiftID;
                  }
                }
              }

              _selectedAttendanceStatus = editData!.attendanceCorrectionLogs!
                  .firstWhere((log) => log.attendanceStatus != null)
                  .attendanceStatus;
              radioValue = "attendanceStatus";
              inDateController.text = '';
              outDateController.text = '';
              startLogDateCtrl.text = '';
              endLogDateCtrl.text = '';
              logEntries.add(LogEvent(
                logId: null,
                logDateTime: TextEditingController(),
                direction: TextEditingController(text: "IN"),
                oldLogDateTime: '',
                oldDirection: "IN",
              ));
            } else if (editData?.correctionStatus == 4) {
              //set shift
              if (editData?.attendanceCorrectionLogs != null && editData!.attendanceCorrectionLogs!.isNotEmpty) {
                for (var element in shiftDataList) {
                  if (element.shiftID.toString() == editData?.attendanceCorrectionLogs?.first.shiftID.toString()) {
                    _selectedShift = element;
                    selectedShiftId = element.shiftID;
                  }
                }
              }

              var statusLog =
                  editData!.attendanceCorrectionLogs!.firstWhereOrNull((log) => log.attendanceStatus != null);
              if (statusLog != null) {
                var mappedStatus = statusLog.attendanceStatus;
                if (mappedStatus == "P") {
                  _selectedStatusCorrectionStatus = "Present";
                } else if (mappedStatus == "A") {
                  _selectedStatusCorrectionStatus = "Absent";
                } else if (mappedStatus == "HD") {
                  _selectedStatusCorrectionStatus = "Half Day";
                }
              }
              radioValue = "statusCorrection";
              inDateController.text = '';
              outDateController.text = '';
              startLogDateCtrl.text = '';
              endLogDateCtrl.text = '';
              logEntries.add(LogEvent(
                logId: null,
                logDateTime: TextEditingController(),
                direction: TextEditingController(text: "IN"),
                oldLogDateTime: '',
                oldDirection: "IN",
              ));
            } else {
              if (editData!.attendanceCorrectionLogs!.isNotEmpty) {
                if (editData?.correctionStatus == 1) {
                  radioValue = "timeCorrection";
                } else {
                  // 3 - correctionStatus
                  radioValue = "addLog";
                }
                editData?.attendanceCorrectionLogs!.sort((a, b) {
                  DateTime logDateTimeA = DateTime.parse(a.logDateTime.toString());
                  DateTime logDateTimeB = DateTime.parse(b.logDateTime.toString());
                  return logDateTimeA.compareTo(logDateTimeB);
                });
                editData?.attendanceCorrectionLogs!.map((log) {
                  logEntries.add(LogEvent(
                      logId: log.logId,
                      logDateTime: TextEditingController(text: convertDateToCurrent(log.logDateTime.toString())),
                      direction: TextEditingController(text: log.direction),
                      oldLogDateTime: convertDateToCurrent(log.logDateTime.toString()),
                      oldDirection: log.direction!.toUpperCase(),
                      isValueChange: log.isChangeLog));
                }).toList();
                setStartEndLogDate();
                setTimeCorrectionDate();
              }
            }
          }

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

  bool isAttnStatusChangeable = true;

  Future<void> _loadCompanyData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      int? companyId = pref.getInt("companyId");

      String url = "${AppColors.baseURL}companymaster/v1/getbyid/$companyId";

      await Network().viewCompanyDetails(url).then((resp) {
        if (resp.status == 200) {
          isAttnStatusChangeable = resp.data?.isAttnStatusChangeable ?? true;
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

  _loadReasonsList() async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? comid = prefs.getInt('companyId');
      String url = AppColors.baseURL + "attendanceCorrectionReason/v1/list";
      Map req = {
        "companyMasterID": comid,
      };
      await Network.postRequest<te.AdReasonListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => te.AdReasonListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          reasonList.clear();
          resp.data?.forEach((element) {
            if (element.isDefault ?? false) {
              _selectReason = element;
              textAreaVisibility = _selectReason?.isDefault ?? false;
            }
            reasonList.add(element);
          });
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
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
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

  _loadUserAttendancePolicy() async {
    setState(() {
      _loading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("userid");

    String url = "${AppColors.baseURL}employeeattendancepolicy/v1/getbyuserid/$userId";
    await Network.getRequest<ap.attendancePolicyModel>(
      url: url,
      fromJson: (json) => ap.attendancePolicyModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        for (ap.Data data in resp.data ?? []) {
          if (data.attendancepolicystatus == "active") {
            isDescriptionOnly = data.attendancePolicy?.attnCorrPermission == "DESC_ONLY" ? true : false;
          }
        }
      }
    }).catchError((e) {
      setState(() {
        _loading = false;
      });
    });
  }

  al.Data? adHistory;
  _loadAttendanceLog() async {
    setState(() {
      _loading = true;
    });
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("userid");

    String url = AppColors.baseURL + "attendanceTransaction/v1/getUserLogDateWise";
    Map req = {"attendanceDate": convertDDtoYYYY(attendanceDateCtrl.text), "userMasterID": userId};
    await Network.postRequest<al.AttendanceHistoryLogsModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => al.AttendanceHistoryLogsModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        adHistory = resp.data;
        setCalenderData();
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
      }
    }).catchError((e) {
      setState(() {
        _loading = false;
      });
    });
  }

  String convertDateToCurrent(String date) {
    String logDate = add5HoursTimeToDate(date);
    return convertTo12HourFormatDate(logDate);
  }

  resetData() {
    inDateController.text = '';
    outDateController.text = '';
    startLogDateCtrl.text = '';
    endLogDateCtrl.text = '';
    logEntries.clear();
    logEntries.add(LogEvent(
      logId: null,
      logDateTime: TextEditingController(),
      direction: TextEditingController(text: "IN"),
      oldLogDateTime: '',
      oldDirection: 'IN',
    ));
    _selectedAttendanceStatus = 'A';
    _selectedStatusCorrectionStatus = null;
  }

  setTimeCorrectionDate() {
    if (editData?.attendanceCorrectionLogs != null && editData!.attendanceCorrectionLogs!.isNotEmpty) {
      inDateController.text = '';
      outDateController.text = '';

      for (var element in editData!.attendanceCorrectionLogs!) {
        if (element.direction!.toUpperCase() == 'IN') {
          DateTime date1 = DateTime.parse(element.logDateTime.toString());
          var convertTime = DateFormat("HH:mm")
              .format(DateTime(date1.year, date1.month, date1.day, date1.hour + 5, date1.minute + 30).toLocal());
          startDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
          initStartDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
          inDateController.text = convertDateToCurrent(element.logDateTime.toString());
          break;
        }
      }

      // Check if the last log has an "OUT" direction
      if (editData!.attendanceCorrectionLogs!.last.direction!.toUpperCase() == 'OUT') {
        DateTime date1 = DateTime.parse(editData!.attendanceCorrectionLogs!.last.logDateTime.toString());
        var convertTime = DateFormat("HH:mm")
            .format(DateTime(date1.year, date1.month, date1.day, date1.hour + 5, date1.minute + 30).toLocal());
        endDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
        initEndDateCorrection = "${DateFormat('yyyy-MM-dd').format(date1)}T$convertTime";
        outDateController.text = convertDateToCurrent(editData!.attendanceCorrectionLogs!.last.logDateTime.toString());
      }
    }
  }

  setStartEndLogDate() {
    if (logEntries.isNotEmpty) {
      startLogDateCtrl.text = '';
      endLogDateCtrl.text = '';
      for (var log in logEntries) {
        // Check if the last log has an "IN" direction
        if (log.direction!.text.toUpperCase() == 'IN') {
          startLogDateCtrl.text = log.logDateTime!.text;
          break; // Exit the loop once the first "IN" log is found
        }
      }

      // Check if the last log has an "OUT" direction
      if (logEntries.last.direction!.text.toUpperCase() == 'OUT') {
        endLogDateCtrl.text = logEntries.last.logDateTime!.text;
      } else {
        endLogDateCtrl.text = '';
      }
    }
  }

  _addAttendance() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? userId = pref.getString("userid");

      String url = "${AppColors.baseURL}attendanceCorrectionRequest/v1/add";
      Map req;
      if (isDescriptionOnly) {
        req = {
          paramUserMasterId: userId,
          "AttendanceDate": DateFormat('yyyy-MM-dd').format(
            DateFormat('dd-MM-yyyy').parse(attendanceDateCtrl.text),
          ),
          "remark": remarkControl.text,
        };
      } else {
        req = {
          paramUserMasterId: userId,
          "AttendanceDate": DateFormat('yyyy-MM-dd').format(
            DateFormat('dd-MM-yyyy').parse(attendanceDateCtrl.text),
          ),
          "remark": remarkControl.text,
          "attendanceCorrectionReasonID": _selectReason?.attendanceCorrectionReasonID
        };

        if (radioValue == "attendanceStatus") {
          req["correctionStatus"] = 2;

          if (_selectedAttendanceStatus != 'A') {
            req["attendaceLogs"] = [
              {
                "attendanceStatus": _selectedAttendanceStatus,
                "shiftID": selectedShiftId,
              }
            ];
          } else {
            req["attendaceLogs"] = [
              {
                "attendanceStatus": _selectedAttendanceStatus,
              }
            ];
          }
        } else if (radioValue == "statusCorrection") {
          req["correctionStatus"] = 4;
          String statusVal = "P";
          if (_selectedStatusCorrectionStatus == "Absent") {
            statusVal = "A";
          } else if (_selectedStatusCorrectionStatus == "Half Day") {
            statusVal = "HD";
          }
          req["attendaceLogs"] = [
            {
              "attendanceStatus": statusVal,
              "shiftID": widget.isEdit ? editData?.attendanceCorrectionLogs?.first.shiftID : adHistory?.shift,
            }
          ];
        } else if (radioValue == 'timeCorrection') {
          List<al.Attendancelogs> attendanceLogs = [];
          adHistory?.attendancelogs?.forEach((element) {
            attendanceLogs.add(element);
          });
          var inLogId =
              adHistory?.attendancelogs?.firstWhereOrNull((log) => log.direction?.toLowerCase() == 'in')?.attendanceLogID;
          var outLogId = adHistory?.attendancelogs?.reversed
              .toList()
              .firstWhereOrNull((log) => log.direction?.toLowerCase() == 'out')
              ?.attendanceLogID;
          req["correctionStatus"] = 1;
          req["attendaceLogs"] = [
            {
              "logDateTime": startDateCorrection,
              "direction": "IN",
              "logId": inLogId,
              "isChangeLog": startDateCorrection == initStartDateCorrection ? false : true,
            },
            {
              "logDateTime": endDateCorrection,
              "direction": "OUT",
              "logId": outLogId,
              "isChangeLog": endDateCorrection == initEndDateCorrection ? false : true
            }
          ];
        } else {
          List<Map<String, dynamic>> attendanceLogs = logEntries.map((entry) {
            return {
              "logDateTime": DateFormat('yyyy-MM-ddTHH:mm').format(
                DateFormat('dd-MM-yyyy hh:mm a').parse(entry.logDateTime!.text),
              ),
              "direction": entry.direction!.text,
              "isChangeLog": entry.isValueChange,
              "logId": entry.logId,
            };
          }).toList();
          //
          req["correctionStatus"] = 3;
          req["attendaceLogs"] = attendanceLogs;
        }
      }
      await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).then((resp) {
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
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast("${e}");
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

  _updateAttendance() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? userId = pref.getString("userid");

      String url = "${AppColors.baseURL}attendanceCorrectionRequest/v1/update/${widget.attendanceCorrectionId}";

      Map req;
      if (isDescriptionOnly) {
        req = {
          paramUserMasterId: userId,
          "AttendanceDate": DateFormat('yyyy-MM-dd').format(
            DateFormat('dd-MM-yyyy').parse(attendanceDateCtrl.text),
          ),
          "remark": remarkControl.text,
        };
      } else {
        req = {
          paramUserMasterId: userId,
          "AttendanceDate": DateFormat('yyyy-MM-dd').format(
            DateFormat('dd-MM-yyyy').parse(attendanceDateCtrl.text),
          ),
          "remark": remarkControl.text,
          "attendanceCorrectionReasonID": _selectReason?.attendanceCorrectionReasonID
        };
        if (radioValue == "attendanceStatus") {
          req["correctionStatus"] = 2;

          if (_selectedAttendanceStatus != 'A') {
            req["attendaceLogs"] = [
              {
                "attendanceStatus": _selectedAttendanceStatus,
                "shiftID": selectedShiftId,
              }
            ];
          } else {
            req["attendaceLogs"] = [
              {
                "attendanceStatus": _selectedAttendanceStatus,
              }
            ];
          }
        } else if (radioValue == "statusCorrection") {
          req["correctionStatus"] = 4;
          String statusVal = "P";
          if (_selectedStatusCorrectionStatus == "Absent") {
            statusVal = "A";
          } else if (_selectedStatusCorrectionStatus == "Half Day") {
            statusVal = "HD";
          }
          req["attendaceLogs"] = [
            {
              "attendanceStatus": statusVal,
              "shiftID": widget.isEdit ? editData?.attendanceCorrectionLogs?.first.shiftID : adHistory?.shift,
            }
          ];
        } else if (radioValue == 'timeCorrection') {
          List<al.Attendancelogs> attendanceLogs = [];
          adHistory?.attendancelogs?.forEach((element) {
            attendanceLogs.add(element);
          });
          var inLog = editData?.attendanceCorrectionLogs?.firstWhereOrNull((log) => log.direction?.toLowerCase() == 'in');
          var outLog = editData?.attendanceCorrectionLogs?.reversed
              .toList()
              .firstWhereOrNull((log) => log.direction?.toLowerCase() == 'out');
          req["correctionStatus"] = 1;
          req["attendaceLogs"] = [
            {
              "logDateTime": startDateCorrection,
              "direction": "IN",
              "logId": inLog?.logId,
              "isChangeLog": startDateCorrection == initStartDateCorrection ? inLog?.isChangeLog : true,
            },
            {
              "logDateTime": endDateCorrection,
              "direction": "OUT",
              "logId": outLog?.logId,
              "isChangeLog": endDateCorrection == initEndDateCorrection ? outLog?.isChangeLog : true,
            }
          ];
        } else {
          List<Map<String, dynamic>> attendanceLogs = logEntries.map((entry) {
            return {
              "logDateTime": DateFormat('yyyy-MM-ddTHH:mm').format(
                DateFormat('dd-MM-yyyy hh:mm a').parse(entry.logDateTime!.text),
              ),
              "direction": entry.direction!.text,
              "isChangeLog": entry.isValueChange,
              "logId": entry.logId,
            };
          }).toList();
          //
          req["correctionStatus"] = 3;
          req["attendaceLogs"] = attendanceLogs;
        }
      }
      await Network.putRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).then((resp) {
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
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast("${e}");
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
          "${widget.isEdit ? "Edit" : "Add"} Attendance Correction Request",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.check,
            isLoading: _loading,
            onTap: () async {
              FocusScope.of(context).unfocus();
              if (!isDescriptionOnly) {
                if (radioValue == "statusCorrection") {
                  bool noAttendanceLog = adHistory?.attendanceTransID == null;
                  bool noOutTime = adHistory?.attendanceTransID != null &&
                      (adHistory?.outDateTime == null || adHistory!.outDateTime.toString().trim().isEmpty);

                  if (noAttendanceLog) {
                    customToast('Attendance not found. Status change is not allowed.');
                    return;
                  }
                  if (noOutTime) {
                    customToast('Out Time not found. Status change is not allowed.');
                    return;
                  }
                }

                if (radioValue == "addLog") {
                  bool hasValidLog = logEntries.isNotEmpty &&
                      logEntries.any((entry) => entry.logDateTime != null && entry.logDateTime!.text.trim().isNotEmpty);
                  if (!hasValidLog) {
                    customToast('Please add at least one log entry');
                    return;
                  }
                }
              }

              if (_formKey.currentState!.validate()) {
                if (widget.isEdit) {
                  await _updateAttendance();
                } else {
                  await _addAttendance();
                }
              } else {
                customToast('Please fill in all the required fields');
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: isDescriptionOnly
                    ? Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            child: _getAttendanceDateField(),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: KFormField(
                              controller: remarkControl,
                              label: 'Remark *',
                              hint: 'Remark *',
                              minLines: 2,
                              maxLines: 3,
                              validator: (String? arg) {
                                if (arg == null || arg.trim().isEmpty) {
                                  return 'Please enter remarks';
                                } else {
                                  return null;
                                }
                              },
                            ),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: StreamBuilder<Object>(
                              stream: null,
                              builder: (context, snapshot) {
                                return Column(
                                  children: [
                                    RadioListTile(
                                      title: Text(
                                        "Time Correction",
                                        style: setTitleStyle(context),
                                      ),
                                      value: "timeCorrection",
                                      groupValue: radioValue,
                                      onChanged: (value) {
                                        setState(() {
                                          radioValue = value!;
                                        });
                                      },
                                    ),
                                    if (isAttnStatusChangeable) ...[
                                      RadioListTile(
                                        title: Text(
                                          "Set Attendance Status",
                                          style: setTitleStyle(context),
                                        ),
                                        value: "attendanceStatus",
                                        groupValue: radioValue,
                                        onChanged: (value) {
                                          setState(() {
                                            radioValue = value!;
                                          });
                                        },
                                      ),
                                    ],
                                    if (!isAttnStatusChangeable) ...[
                                      RadioListTile(
                                        title: Text(
                                          "Status Correction (Time Unchanged)",
                                          style: setTitleStyle(context),
                                        ),
                                        value: "statusCorrection",
                                        groupValue: radioValue,
                                        onChanged: (value) {
                                          setState(() {
                                            radioValue = value!;
                                          });
                                        },
                                      ),
                                    ],
                                    RadioListTile(
                                      title: Text(
                                        "Add Log",
                                        style: setTitleStyle(context),
                                      ),
                                      value: "addLog",
                                      groupValue: radioValue,
                                      onChanged: (value) {
                                        setState(() {
                                          radioValue = value!;
                                        });
                                      },
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          const Divider(
                            thickness: 1.5,
                          ),
                          SizedBox(
                            height: Get.height * 0.01,
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                            child: _getAttendanceDateField(),
                          ),
                          radioValue == "addLog" ? _addLogSection() : Container(),
                          radioValue == "attendanceStatus" ? _getAttendanceStatusField() : Container(),
                          radioValue == "statusCorrection" ? _getStatusCorrectionField() : Container(),
                          radioValue == "timeCorrection" ? _getTimeCorrection() : Container(),
                          _selectReasonList(),
                          if (textAreaVisibility)
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: KFormField(
                                controller: remarkControl,
                                label: 'Remark *',
                                minLines: 2,
                                maxLines: 3,
                                validator: (String? arg) {
                                  if (arg!.isEmpty) {
                                    return 'Please enter remarks';
                                  } else {
                                    return null;
                                  }
                                },
                              ),
                            ),
                          if (radioValue == "statusCorrection") ...[
                            Builder(
                              builder: (context) {
                                bool noAttendanceLog = adHistory?.attendanceTransID == null;
                                bool noOutTime = adHistory?.attendanceTransID != null &&
                                    (adHistory?.outDateTime == null || adHistory!.outDateTime.toString().trim().isEmpty);

                                if (noAttendanceLog) {
                                  return Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Text(
                                      "*Note :- Attendance not found. Status change is not allowed.",
                                      style: setTitleStyle(context).copyWith(color: Colors.red),
                                    ),
                                  );
                                } else if (noOutTime) {
                                  return Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Text(
                                      "*Note :- Out Time not found. Status change is not allowed.",
                                      style: setTitleStyle(context).copyWith(color: Colors.red),
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ],
                          if (radioValue == "addLog") ...[
                            Builder(
                              builder: (context) {
                                bool hasValidLog = logEntries.isNotEmpty &&
                                    logEntries.any(
                                        (entry) => entry.logDateTime != null && entry.logDateTime!.text.trim().isNotEmpty);
                                if (!hasValidLog) {
                                  return Padding(
                                    padding: const EdgeInsets.all(12),
                                    child: Text(
                                      "*Note :- Log is required to submit an Add Log request.",
                                      style: setTitleStyle(context).copyWith(color: Colors.red),
                                    ),
                                  );
                                }
                                return const SizedBox.shrink();
                              },
                            ),
                          ],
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

  bool textAreaVisibility = false;
  te.Data? _selectReason;
  Widget _selectReasonList() => Padding(
        padding: const EdgeInsets.all(12),
        child: DropdownSearch<te.Data>(
          validator: (var args) {
            if (args == null || _selectReason == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          selectedItem: _selectReason,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Reason *",
              labelStyle: setTitleStyle(context),
              errorStyle: setErrorTextStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(12.0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(12.0),
              ),
              isDense: true,
            ),
          ),
          itemAsString: (te.Data? value) => "${value!.reason}",
          items: reasonList,
          onChanged: (val) async {
            setState(() {
              textAreaVisibility = val?.isDefault ?? false;
              if (!textAreaVisibility) {
                remarkControl.clear();
              }
              _selectReason = val;
            });
          },
        ),
      );
  Widget _addLogSection() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: Get.height * 0.022),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: Get.width * 0.46,
                child: _getDateField(startLogDateCtrl, "Start Log Date *",
                    isEnable: false, isValidation: false, isStyle: true),
              ),
              SizedBox(
                width: Get.width * 0.46,
                child: _getDateField(endLogDateCtrl, "End Log Date *",
                    isEnable: false, isValidation: false, isStyle: true),
              ),
            ],
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: logEntries.length,
          itemBuilder: (BuildContext context, int index) {
            return _getLogDateTimeRow(index);
          },
        ),
      ],
    );
  }

  String? _selectedAttendanceStatus;
  se.Data? _selectedShift;
  dynamic selectedShiftId;

  Widget _getAttendanceStatusField() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: DropdownButtonFormField<String>(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "This field is required";
              } else {
                return null;
              }
            },
            value: _selectedAttendanceStatus,
            decoration: InputDecoration(
              labelText: "Attendance Status *",
              labelStyle: setTitleStyle(context),
              errorStyle: setErrorTextStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(12.0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(12.0),
              ),
              isDense: true,
            ),
            items: const [
              DropdownMenuItem<String>(
                value: "P",
                child: Text("Present"),
              ),
              DropdownMenuItem<String>(
                value: "A",
                child: Text("Absent"),
              ),
              DropdownMenuItem<String>(
                value: "HD",
                child: Text("Half Day"),
              ),
            ],
            onChanged: (String? newValue) {
              setState(() {
                _selectedAttendanceStatus = newValue!;
              });
            },
          ),
        ),
        Visibility(
          visible: _selectedAttendanceStatus != 'A',
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: DropdownSearch<se.Data>(
              selectedItem: _selectedShift,
              popupProps: PopupProps.menu(
                showSearchBox: true,
                constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
                searchFieldProps: TextFieldProps(
                  style: setTeamTextStyle(context),
                ),
              ),
              dropdownButtonProps: DropdownButtonProps(
                icon: const Icon(Icons.arrow_drop_down),
                iconSize: MediaQuery.of(context).size.width / 15,
              ),
              dropdownDecoratorProps: DropDownDecoratorProps(
                baseStyle: setTeamTextStyle(context),
                dropdownSearchDecoration: InputDecoration(
                    labelText: "Select Shift *",
                    labelStyle: setTitleStyle(context),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: AppColors.primaryColor,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(
                        12.0,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderSide: const BorderSide(
                        color: Colors.grey,
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(
                        12.0,
                      ),
                    ),
                    isDense: true),
              ),
              onChanged: (var data) async {
                setState(() {
                  _selectedShift = data;
                  selectedShiftId = data!.shiftID;
                });
              },
              validator: (var args) {
                if (args == null || _selectedShift == "") {
                  return 'This field is required';
                } else {
                  return null;
                }
              },
              itemAsString: (se.Data value) => "${value.shiftName}",
              items: shiftDataList.map<se.Data>((var value) {
                return value;
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }

  String? _selectedStatusCorrectionStatus;
  List<String> statusList = ["Present", "Absent", "Half Day"];

  Widget _getStatusCorrectionField() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: DropdownSearch<String>(
            selectedItem: _selectedStatusCorrectionStatus,
            popupProps: PopupProps.menu(
              showSearchBox: true,
              constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: MediaQuery.of(context).size.width / 15,
            ),
            dropdownDecoratorProps: DropDownDecoratorProps(
              baseStyle: setTitleStyle(context),
              dropdownSearchDecoration: InputDecoration(
                  labelText: "Select Status * ",
                  labelStyle: setTitleStyle(context),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: AppColors.primaryColor,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(
                      12.0,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Colors.grey,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(
                      12.0,
                    ),
                  ),
                  isDense: true),
            ),
            onChanged: (var data) async {
              setState(() {
                _selectedStatusCorrectionStatus = data!;
              });
            },
            validator: (var args) {
              if (args == null || _selectedStatusCorrectionStatus == "") {
                return 'This field is required';
              } else {
                return null;
              }
            },
            items: statusList.map<String>((var value) {
              return value;
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _getTimeCorrection() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Column(
        children: [
          _inDateTime(),
          SizedBox(height: Get.height * .01),
          _outDateTime(),
        ],
      ),
    );
  }

  _inDateTime() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          readOnly: true,
          controller: inDateController,
          label: 'In Date Time *',
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            if (selectedAttendanceDate != null && selectedAttendanceDate != '') {
              showDatePicker(
                context: context,
                initialDate: selectedAttendanceDate,
                firstDate: selectedAttendanceDate!,
                lastDate: selectedAttendanceDate!,
              ).then((value) {
                if (value != null) {
                  if (mounted)
                    setState(() {
                      startDateCorrection = value;
                    });
                  inTimePicker();
                }
              });
            } else {
              customToast("Please select Attendance Date");
            }
          },
          validator: (args) {
            if (args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );

  inTimePicker() {
    showTimePicker(context: context, initialTime: TimeOfDay.now()).then((value) {
      if (value != null) {
        if (mounted) {
          selectedInDateTime = DateTime(
            startDateCorrection.year,
            startDateCorrection.month,
            startDateCorrection.day,
            value.hour,
            value.minute,
          ).toLocal();
        }

        String? passTime = DateFormat("hh:mm a").format(
            DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, value.hour, value.minute)
                .toLocal());
        inDateController.text = "${DateFormat('dd-MM-yyyy').format(startDateCorrection)} $passTime ";
        var convertTime = DateFormat("HH:mm").format(
            DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, value.hour, value.minute)
                .toLocal());
        startDateCorrection = "${DateFormat('yyyy-MM-dd').format(startDateCorrection)}T$convertTime";

        if (selectedOutDateTime != null && selectedInDateTime!.isAfter(selectedOutDateTime!)) {
          showMessage('Invalid date', 'In Date-Time cannot be after then Out Date-Time');
          selectedInDateTime = null;
          startDateCorrection = '';
          inDateController.clear();
        }
        setState(() {});
      }
    });
  }

  TextEditingController remarkControl = TextEditingController();

  _outDateTime() {
    DateTime tomorrow;

    if (selectedAttendanceDate != null) {
      tomorrow = selectedAttendanceDate!.add(const Duration(days: 1)).toLocal();
    } else {
      // Provide a default date (e.g., the current date)
      tomorrow = DateTime.now().add(const Duration(days: 1)).toLocal();
    }
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        readOnly: true,
        controller: outDateController,
        label: 'Out Date Time *',
        onTap: () async {
          FocusScope.of(context).requestFocus(FocusNode());
          showDatePicker(
            context: context,
            initialDate: selectedAttendanceDate,
            firstDate: selectedAttendanceDate!,
            lastDate: tomorrow,
          ).then((value) {
            if (value != null) {
              if (mounted)
                setState(() {
                  endDateCorrection = value;
                });
              outTimePicker();
            }
          });
        },
        validator: (args) {
          if (args.toString().isEmpty) {
            return "This field is required";
          } else {
            return null;
          }
        },
      ),
    );
  }

  outTimePicker() {
    showTimePicker(context: context, initialTime: TimeOfDay.now()).then((value) {
      if (value != null) {
        if (mounted)
          selectedOutDateTime = DateTime(
            endDateCorrection!.year,
            endDateCorrection!.month,
            endDateCorrection!.day,
            value.hour,
            value.minute,
          ).toLocal();

        String? passTime = DateFormat("hh:mm a").format(
            DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, value.hour, value.minute)
                .toLocal());
        outDateController.text = "${DateFormat('dd-MM-yyyy').format(endDateCorrection)} $passTime";

        var convertTime = DateFormat("HH:mm").format(
            DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day, value.hour, value.minute)
                .toLocal());

        endDateCorrection = "${DateFormat('yyyy-MM-dd').format(endDateCorrection)}T$convertTime";

        if (selectedInDateTime != null && selectedOutDateTime!.isBefore(selectedInDateTime!)) {
          showMessage('Invalid date', 'Out Date-Time cannot be before then In Date-Time');
          selectedOutDateTime = null;
          outDateController.clear();
          endDateCorrection = '';
        }
        setState(() {});
      }
    });
  }

  Widget _getLogDateTimeRow(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (logEntries.length > 1)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: Get.width * 0.02, horizontal: Get.width * 0.02),
                    child: GestureDetector(
                      onTap: () {
                        logEntries.removeAt(index);
                        // Update the directions for all subsequent entries
                        for (int i = index; i < logEntries.length; i++) {
                          String previousDirection = (i > 0) ? logEntries[i - 1].direction!.text : "OUT";

                          // Toggle the direction for the current log entry based on the previous one
                          logEntries[i].direction!.text = (previousDirection == "IN") ? "OUT" : "IN";
                          logEntries[i].oldDirection = (previousDirection == "IN") ? "OUT" : "IN";
                        }
                        setStartEndLogDate();
                        setState(() {});
                      },
                      child: const Icon(Icons.delete, color: Colors.red),
                    ),
                  ),
              ],
            ),
            _getLogDateTimeField(logEntries[index].logDateTime!, index),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02, vertical: Get.height * 0.01),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (index == 0)
                    ElevatedButton.icon(
                      onPressed: () {
                        // Insert new element before the first element
                        logEntries.insert(
                          0,
                          LogEvent(
                            logId: null,
                            logDateTime: TextEditingController(text: ''),
                            // Leave it blank for the first log
                            direction: TextEditingController(text: 'IN'),
                            // First element is always "IN"
                            oldLogDateTime: '',
                            oldDirection: 'IN',
                          ),
                        );

                        // Update the directions for all subsequent entries
                        for (int i = 1; i < logEntries.length; i++) {
                          String previousDirection = logEntries[i - 1].direction!.text;

                          // Toggle the direction for the current log entry based on the previous one
                          logEntries[i].direction!.text = (previousDirection == "IN") ? "OUT" : "IN";
                          logEntries[i].oldDirection = (previousDirection == "IN") ? "OUT" : "IN";
                        }
                        setStartEndLogDate();
                        setState(() {});
                      },
                      icon: const Icon(Icons.arrow_circle_up_outlined),
                      label: const Text("Add Before"),
                    ),
                  Padding(
                    padding: EdgeInsets.only(left: Get.width * 0.02),
                    child: ElevatedButton.icon(
                      onPressed: () {
                        //Add concurrent direction to new added element as per current element
                        String newDirection = (logEntries.isNotEmpty &&
                                logEntries[index].direction!.text.isNotEmpty &&
                                logEntries[index].direction!.text == "IN")
                            ? "OUT"
                            : "IN";

                        //Check and change direction to concurrent element
                        logEntries.insert(
                            index + 1,
                            LogEvent(
                              logId: null,
                              logDateTime: TextEditingController(
                                text: (index + 1 < logEntries.length) // If inserting in between
                                    ? logEntries[index].logDateTime!.text // Use previous date
                                    : '', // Otherwise, keep it blank
                              ),
                              direction: TextEditingController(text: newDirection),
                              oldLogDateTime: logEntries[index].logDateTime?.text ?? '',
                              oldDirection: newDirection,
                            ));

                        // Update the directions for all subsequent entries
                        for (int i = index + 2; i < logEntries.length; i++) {
                          String previousDirection = logEntries[i - 1].direction!.text;

                          // Toggle the direction for the current log entry based on the previous one
                          logEntries[i].direction!.text = (previousDirection == "IN") ? "OUT" : "IN";
                          logEntries[i].oldDirection = (previousDirection == "IN") ? "OUT" : "IN";
                        }
                        setStartEndLogDate();
                        setState(() {});
                      },
                      icon: const Icon(Icons.add),
                      label: const Text("Add Log"),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  bool _onLogDateTimeIsValid(int index, DateTime newDateTime) {
    // Compare with the previous log (if it exists)
    if (index > 0) {
      // Ensure the previous logDateTime is not null or empty
      if (logEntries[index - 1].logDateTime?.text.isNotEmpty ?? false) {
        DateTime previousDateTime = DateTime.parse(DateFormat('yyyy-MM-dd HH:mm')
            .format(DateFormat('dd-MM-yyyy hh:mm a').parse(logEntries[index - 1].logDateTime!.text)));
        if (newDateTime.isBefore(previousDateTime)) {
          showMessage('Invalid Date', "The selected date-time must be after the previous log's date-time.");
          return false; // Invalid date-time
        }
      }
    }

    // Compare with the next log (if it exists)
    if (index < logEntries.length - 1) {
      if (logEntries[index + 1].logDateTime?.text.isNotEmpty ?? false) {
        DateTime nextDateTime = DateTime.parse(DateFormat('yyyy-MM-dd HH:mm')
            .format(DateFormat('dd-MM-yyyy hh:mm a').parse(logEntries[index + 1].logDateTime!.text)));
        if (newDateTime.isAfter(nextDateTime)) {
          showMessage('Invalid Date', "The selected date-time must be before the next log's date-time.");
          return false; // Invalid date-time
        }
      }
    }

    // If valid, return true
    return true;
  }

  Widget _getLogDateTimeField(TextEditingController controller, index) => Padding(
        padding: EdgeInsets.only(left: Get.width * 0.02, right: Get.width * 0.02, top: Get.width * 0.03),
        child: KFormField(
          controller: controller,
          readOnly: true,
          label: "Log Date-Time *",
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());

            if (selectedAttendanceDate == null) {
              showMessage("Alert", "Please select the attendance date first.");
              return;
            }

            DateTime? selectedDate = await showDatePicker(
              context: context,
              initialDate: selectedAttendanceDate!,
              firstDate: selectedAttendanceDate!,
              lastDate: selectedAttendanceDate!.add(const Duration(days: 1)),
            );

            if (selectedDate != null) {
              TimeOfDay? selectedTime = await showTimePicker(
                context: context,
                initialTime: TimeOfDay.now(),
              );

              if (selectedTime != null) {
                DateTime finalDateTime = DateTime(
                  selectedDate.year,
                  selectedDate.month,
                  selectedDate.day,
                  selectedTime.hour,
                  selectedTime.minute,
                );

                print("Date---$finalDateTime");
                bool isValid = _onLogDateTimeIsValid(index, finalDateTime);

                if (isValid) {
                  setState(() {
                    controller.text = DateFormat('dd-MM-yyyy hh:mm a').format(finalDateTime);
                  });
                  logEntries[index].isValueChange = true;
                } else {
                  controller.text = logEntries[index].oldLogDateTime!;
                  setState(() {});
                }
                setStartEndLogDate();
              }
            }
          },
          validator: (value) {
            if (value.toString().trim().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
          hint: "Log Date-Time",
          suffixIconConstraints: const BoxConstraints(minWidth: 0, minHeight: 0),
          // Adjust constraints
          suffix: IntrinsicHeight(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const VerticalDivider(thickness: 1.5),
                Padding(
                  padding: EdgeInsets.only(right: Get.width * 0.03), // Adjust spacing
                  child: Column(
                    children: [
                      Text("Direction", style: setSubTitleStyle(context)),
                      Text(logEntries[index].direction!.text,
                          style: setTitleStyle(context)
                              .copyWith(color: logEntries[index].direction!.text == 'IN' ? Colors.green : Colors.red)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );

  _getAttendanceDateField() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: attendanceDateCtrl,
          readOnly: true,
          enable: widget.date != null && widget.date.toString().trim() != '' ? false : true,
          label: 'Attendance Date *',
          onTap: widget.date != null && widget.date.toString().trim() != ''
              ? null
              : () async {
                  FocusScope.of(context).requestFocus(FocusNode());
                  DateTime now = DateTime.now();
                  showDatePicker(
                    context: context,
                    initialDate: now,
                    firstDate: DateTime(now.year, now.month - 1, 1),
                    lastDate: now,
                  ).then((value) async {
                    if (value != null) {
                      attendanceDateCtrl.text = DateFormat('dd-MM-yyyy').format(value);
                      selectedAttendanceDate = value;
                      resetData();
                      setState(() {});
                      await _loadAttendanceLog();
                    }
                  });
                },
          hint: 'Attendance Date *',
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if (args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );
  _getDateField(TextEditingController controller, String hint,
      {bool isEnable = true, bool isValidation = true, bool isStyle = false}) {
    return KFormField(
      label: hint,
      validator: (args) {
        if (isValidation) {
          if (args.toString().isEmpty) {
            return "this field is required";
          } else {
            return null;
          }
        }
      },
      style: isStyle ? setSubTitleStyle(context).copyWith(fontSize: 12) : null,
      enable: isEnable,
      controller: controller,
      readOnly: true,
      hint: hint,
      suffix: Icon(
        Icons.date_range,
        size: MediaQuery.of(context).size.height * 0.025,
      ),
    );
  }
}

class LogEvent {
  TextEditingController? logDateTime;
  String? logId;
  TextEditingController? direction;
  String? oldLogDateTime;
  String? oldDirection;
  bool? isValueChange;

  LogEvent(
      {this.logDateTime,
      this.direction,
      this.oldLogDateTime,
      this.oldDirection,
      this.isValueChange = false,
      required this.logId});
}
