import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/menu/HR_Dashboard/punchin_punchout_dashboard_model.dart' as punch;
import 'package:hrms/network/network.dart';

class PunchInOutCardController {
  final Function(bool) onLoadingChanged;
  final Function(List<punch.Data>) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  List<punch.Data> punchInPunchOutList = [];
  var datePunchInPunchOut;
  List<int?> branchIds = [];
  List<int?> departmentIds = [];
  List<int?> designationIds = [];
  List<int?> divisionIds = [];
  List<int?> workingAreaIds = [];
  int? cmpId;

  PunchInOutCardController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  });

  Future<void> loadPunchinPunchoutDashBoard() async {
    onLoadingChanged(true);

    DateTime now = DateTime.now();
    String _twoDigits(int n) {
      if (n >= 10) {
        return "$n";
      }
      return "0$n";
    }

    String currentStartDate = "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}";
    String url = AppColors.baseURL + "attendanceTransaction/v1/dashboardpunchinout";
    Map<String, dynamic> req = {
      "companyMasterID": cmpId,
      "date": datePunchInPunchOut != null ? _removeTimePart(datePunchInPunchOut) : currentStartDate,
      "branchMasterID": branchIds,
      "departmentID": departmentIds,
      "designationID": designationIds,
      "divisionId": divisionIds,
      "workingAreaId": workingAreaIds
    };

    await Network().PunchinPunchOutDashboard(url, jsonEncode(req)).then((resp) {
      if (resp.status == 200) {
        punchInPunchOutList.clear();
        resp.data?.forEach((element) {
          punchInPunchOutList.add(element);
        });
        onDataLoaded(punchInPunchOutList);
        onLoadingChanged(false);
      } else if (resp.status == sessionTimeout) {
        onLoadingChanged(false);
        SessionExpireAlert().show(context);
      } else {
        onLoadingChanged(false);
        onError("Failed to load punch in/out data");
      }
    }).catchError((e) {
      onLoadingChanged(false);
      onError(e.toString());
    });
  }

  String _removeTimePart(DateTime? dateTime) {
    String _twoDigits(int n) {
      if (n >= 10) {
        return "$n";
      }
      return "0$n";
    }

    DateTime localDateTime = dateTime!.toLocal();
    return "${localDateTime.year}-${_twoDigits(localDateTime.month)}-${_twoDigits(localDateTime.day)}";
  }

  void setFilters({
    required List<int?> branches,
    required List<int?> departments,
    required List<int?> designations,
    required List<int?> divisions,
    required List<int?> workingAreas,
  }) {
    branchIds = branches;
    departmentIds = departments;
    designationIds = designations;
    divisionIds = divisions;
    workingAreaIds = workingAreas;
  }

  void setDate(DateTime? date) {
    datePunchInPunchOut = date;
  }

  void clearFilters() {
    branchIds.clear();
    departmentIds.clear();
    designationIds.clear();
    divisionIds.clear();
    workingAreaIds.clear();
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }
}
