import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/menu/HR_Dashboard/misspunchout_report_model.dart';
import 'package:hrms/network/network.dart';
import 'package:intl/intl.dart';

class MissPunchController {
  final Function(bool) onLoadingChanged;
  final Function(List<Data>) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  List<Data> missPunchList = [];
  var missPunchStartDate;
  var missPunchEndDate;
  int? missPunchBranch;
  int? cmpId;

  MissPunchController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  }) {
    DateTime current = DateTime.now();
    missPunchStartDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month, current.day));
    missPunchEndDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month, current.day));
  }

  Future<void> loadMissPunchData() async {
    onLoadingChanged(true);

    String url = AppColors.baseURL + "attendanceTransaction/v1/dashboardMisspunchReport";

    Map req = {
      "companyMasterID": cmpId,
      "fromDate": missPunchStartDate,
      "toDate": missPunchEndDate,
    };
    if (missPunchBranch != null) {
      req['branchID'] = missPunchBranch;
    }

    await Network.postRequest<MissPunchOutReportModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => MissPunchOutReportModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        missPunchList.clear();
        if (resp.data != null) {
          resp.data!.forEach((element) {
            missPunchList.add(element);
          });
        }
        onDataLoaded(missPunchList);
        onLoadingChanged(false);
      } else if (resp.status == sessionTimeout) {
        onLoadingChanged(false);
        SessionExpireAlert().show(context);
      } else {
        onLoadingChanged(false);
        onError("Failed to load miss punch data");
      }
    }).catchError((e) {
      onLoadingChanged(false);
      onError(e.toString());
    });
  }

  void setFilterDates(String startDate, String endDate, int? branchId) {
    missPunchStartDate = startDate;
    missPunchEndDate = endDate;
    missPunchBranch = branchId;
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }
}
