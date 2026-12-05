import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/menu/HR_Dashboard/request_box_model.dart' as box;
import 'package:hrms/network/network.dart';

class RequestBoxController {
  final Function(bool) onLoadingChanged;
  final Function(box.Data?) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  box.Data? requestBox;
  int? cmpId;

  RequestBoxController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  });

  Future<void> loadRequestBoxData() async {
    onLoadingChanged(true);

    DateTime now = DateTime.now();
    String _twoDigits(int n) {
      if (n >= 10) {
        return "$n";
      }
      return "0$n";
    }

    String currentStartDate = "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}";
    String url = AppColors.baseURL +
        "leaveauthorizationRequest/v1/requestCountforHRdashboard?companyMasterID=$cmpId&startdate=$currentStartDate&enddate=$currentStartDate";

    await Network().requestbox(url).then((resp) {
      if (resp.status == 200) {
        requestBox = resp.data;
        onDataLoaded(requestBox);
        onLoadingChanged(false);
      } else if (resp.status == sessionTimeout) {
        onLoadingChanged(false);
        SessionExpireAlert().show(context);
      } else {
        onLoadingChanged(false);
        onError("Failed to load request box data");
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
