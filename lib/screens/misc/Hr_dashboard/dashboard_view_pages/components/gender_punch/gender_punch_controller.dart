import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/menu/HR_Dashboard/gender_data_model.dart' as ga;
import 'package:hrms/network/network.dart';
import 'package:intl/intl.dart';

class GenderPunchController {
  final Function(bool) onLoadingChanged;
  final Function(ga.Data?, ga.Data?, ga.Data?) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  ga.Data? maleGenderData;
  ga.Data? femaleGenderData;
  ga.Data? otherGenderData;
  var genderDataDate;
  int? cmpId;

  GenderPunchController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  }) {
    DateTime current = DateTime.now();
    genderDataDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month, current.day));
  }

  Future<void> loadGenderWiseAttendanceData(String gender) async {
    String url = "${AppColors.baseURL}attendanceTransaction/v1/genderWiseAttendanceLeaveCalc";
    Map req = {"companyMasterID": cmpId, "gender": gender, "date": genderDataDate};

    await Network.postRequest<ga.GenderDataModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => ga.GenderDataModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        if (gender == "male") {
          maleGenderData = resp.data;
        } else if (gender == "female") {
          femaleGenderData = resp.data;
        } else if (gender == "other") {
          otherGenderData = resp.data;
        }
        onDataLoaded(maleGenderData, femaleGenderData, otherGenderData);
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      } else {
        onError("Failed to load gender data");
      }
    }).catchError((e) {
      onError(e.toString());
    });
  }

  Future<void> loadAllGenderData() async {
    onLoadingChanged(true);
    await loadGenderWiseAttendanceData('male');
    await loadGenderWiseAttendanceData('female');
    await loadGenderWiseAttendanceData('other');
    onLoadingChanged(false);
  }

  void setGenderDataDate(String date) {
    genderDataDate = date;
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }
}
