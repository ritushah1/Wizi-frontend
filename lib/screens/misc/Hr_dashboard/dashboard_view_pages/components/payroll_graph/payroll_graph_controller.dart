import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/menu/HR_Dashboard/rayroll_barbargraphmodel.dart' as ta;
import 'package:hrms/network/network.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

class PayrollGraphController {
  final Function(bool) onLoadingChanged;
  final Function(ta.Data?) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  ta.Data? payrollData;
  late TextEditingController monthYearController;
  int? cmpId;

  PayrollGraphController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  }) {
    monthYearController = TextEditingController();
  }

  Future<void> loadPayrollData() async {
    try {
      onLoadingChanged(true);

      String url = AppColors.baseURL + "report/v1/getDashboardSalary";
      String monthYear = monthYearController.text;
      if (monthYear == "" || monthYear.isEmpty) {
        final now = DateTime.now();
        final previousMonth = now.subtract(Duration(days: now.day));
        monthYear = "${previousMonth.year}-${previousMonth.month.toString().padLeft(2, '0')}";
        monthYearController.text = monthYear;
      }
      Map req = {"companyMasterID": cmpId, "yearMonth": monthYearController.text.replaceAll("-", '')};

      await Network().payrollbargraph(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          payrollData = resp.data;
          onDataLoaded(payrollData);
          onLoadingChanged(false);
        } else if (resp.status == sessionTimeout) {
          onLoadingChanged(false);
          SessionExpireAlert().show(context);
        } else {
          onLoadingChanged(false);
          onError("Failed to load payroll data");
        }
      }).catchError((e) {
        onLoadingChanged(false);
        onError(e.toString());
      });
    } catch (e) {
      onLoadingChanged(false);
      onError(e.toString());
    }
  }

  Future<void> showMonthYearPicker() async {
    final selectedDate = await showMonthPicker(
      context: context,
      monthPickerDialogSettings: MonthPickerDialogSettings(
          headerSettings: PickerHeaderSettings(
            headerCurrentPageTextStyle: const TextStyle(color: Colors.white),
            headerSelectedIntervalTextStyle: const TextStyle(color: Colors.white),
          ),
          dateButtonsSettings: PickerDateButtonsSettings(
            unselectedMonthsTextColor: Colors.black,
            selectedMonthBackgroundColor: AppColors.primaryColor,
          )),
      initialDate: DateTime.now(),
      firstDate: DateTime(2021),
      lastDate: DateTime.now(),
    );
    if (selectedDate != null) {
      monthYearController.text = "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
      await loadPayrollData();
    }
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }

  void dispose() {
    monthYearController.dispose();
  }
}
