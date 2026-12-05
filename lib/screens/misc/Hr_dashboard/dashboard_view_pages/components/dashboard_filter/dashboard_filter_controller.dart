import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardFilterController {
  final Function(bool) onLoadingChanged;
  final Function(List<CompanyData>) onCompanyListLoaded;
  final Function(String) onError;
  final BuildContext context;

  List<CompanyData> companyList = [];
  int? cmpId;

  DashboardFilterController({
    required this.context,
    required this.onLoadingChanged,
    required this.onCompanyListLoaded,
    required this.onError,
  });

  Future<void> loadCompanyData() async {
    onLoadingChanged(true);

    String url = AppColors.baseURL + "gatepass/v1/getCompanyList";

    Map req = {
      "companyMasterID": cmpId,
    };

    await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
      if (resp.status == 200) {
        companyList.clear();

        resp.data?.forEach((element) {
          companyList.add(element);
        });
        onCompanyListLoaded(companyList);
        onLoadingChanged(false);
      } else if (resp.status == sessionTimeout) {
        onLoadingChanged(false);
        SessionExpireAlert().show(context);
      } else {
        onLoadingChanged(false);
        onError(resp.message.toString());
      }
    }).catchError((e) {
      onLoadingChanged(false);
      onError(e.toString());
    });
  }

  Future<void> initializeCompanyId() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    cmpId = prefs.getInt('companyId');
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }
}
