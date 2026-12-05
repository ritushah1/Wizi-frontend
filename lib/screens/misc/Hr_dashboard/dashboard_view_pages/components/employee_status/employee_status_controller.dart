import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/employee_status_model.dart' as te;
import 'package:hrms/network/network.dart';

class EmployeeStatusController {
  final Function(bool) onLoadingChanged;
  final Function(List<te.Data>) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  List<te.Data> dataList = [];
  int? cmpId;

  EmployeeStatusController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  });

  Future<void> loadEmployeeStatusData() async {
    onLoadingChanged(true);

    String url = AppColors.baseURL + "companycontact/v1/dashboardempstatus/$cmpId";
    await Network().employeeAttendanceStatus(url).then((resp) async {
      if (resp.status == 200) {
        dataList.clear();
        resp.data?.forEach((element) {
          dataList.add(element);
        });
        onDataLoaded(dataList);
        onLoadingChanged(false);
      } else if (resp.status == sessionTimeout) {
        onLoadingChanged(false);
        SessionExpireAlert().show(context);
      } else {
        onLoadingChanged(false);
        onError("Employee Status not found!");
      }
    }).catchError((e) {
      onLoadingChanged(false);
      onError(e.toString());
    });
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }
}
