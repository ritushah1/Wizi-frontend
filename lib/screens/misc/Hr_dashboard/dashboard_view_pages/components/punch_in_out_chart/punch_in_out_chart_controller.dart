import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/menu/HR_Dashboard/punchin_punchout_pie_model.dart' as punchpie;
import 'package:hrms/network/network.dart';
import 'package:intl/intl.dart';

class PunchInOutChartController {
  final Function(bool) onLoadingChanged;
  final Function(punchpie.Data?) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  punchpie.Data? punchPieData;
  var datePunchInandOutController;
  int? cmpId;

  PunchInOutChartController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  }) {
    DateTime current = DateTime.now();
    datePunchInandOutController = DateFormat("dd-MM-yyyy").format(DateTime(current.year, current.month, current.day));
  }

  Future<void> loadPunchInPunchOutPieChart() async {
    onLoadingChanged(true);

    DateTime parsedDate = DateFormat("dd-MM-yyyy").parse(datePunchInandOutController);
    String formattedDate = DateFormat("yyyy-MM-dd").format(parsedDate);

    String url = "${AppColors.baseURL}attendanceTransaction/v1/genderWiseAttendanceLeaveCalc";

    Map req = {
      "companyMasterID": cmpId,
      "date": formattedDate,
    };

    await Network.postRequest<punchpie.PunchInAndPunchOutPieModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => punchpie.PunchInAndPunchOutPieModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        punchPieData = resp.data;
        onDataLoaded(punchPieData);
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

  void setDate(String date) {
    datePunchInandOutController = date;
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }
}
