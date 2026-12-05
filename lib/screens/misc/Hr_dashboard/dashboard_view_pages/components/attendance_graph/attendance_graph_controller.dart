import 'package:flutter/material.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/screens/misc/Hr_dashboard/dashboard_view_pages/components/shared/chart_series_builders.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

class AttendanceGraphController {
  final Function(bool) onLoadingChanged;
  final Function(List<ChartSampleData>) onDataLoaded;
  final Function(String) onError;
  final BuildContext context;

  List<ChartSampleData> chartData = [];
  List label = [];
  List body = [];
  late TextEditingController attendanceMonthYearController;
  int? cmpId;

  AttendanceGraphController({
    required this.context,
    required this.onLoadingChanged,
    required this.onDataLoaded,
    required this.onError,
  }) {
    attendanceMonthYearController = TextEditingController();
  }

  Future<void> loadAttendanceGraphData() async {
    onLoadingChanged(true);

    String monthYear = attendanceMonthYearController.text;

    if (monthYear == "" || monthYear.isEmpty) {
      final now = DateTime.now();
      final previousMonth = DateTime(now.year, now.month, 2).subtract(const Duration(days: 1));
      monthYear = "${previousMonth.year}-${previousMonth.month.toString().padLeft(2, '0')}";
      if (mounted) attendanceMonthYearController.text = monthYear;
    }
    String url = AppColors.baseURL +
        "attendanceTransaction/v1/dashboardattendanceNEW?companyMasterID=${cmpId}&YYYYMM=${attendanceMonthYearController.text.replaceAll("-", '')}";

    await Network().attendancegraph(url).then((resp) {
      if (resp.status == 200) {
        chartData.clear();
        resp.label!.forEach((element) {
          label.add(element);
        });
        resp.data!.forEach((element) {
          body.add(element.data ?? []);
        });

        for (int i = 0; i < label.length; i++) {
          int present = i < body[0].length ? body[0][i] : 0;
          int halfday = i < body[1].length ? body[1][i] : 0;
          int missPunch = i < body[2].length ? body[2][i] : 0;
          int holiday = i < body[3].length ? body[3][i] : 0;
          int weekoff = i < body[4].length ? body[4][i] : 0;
          int leave = i < body[5].length ? body[5][i] : 0;
          int absent = i < body[6].length ? body[6][i] : 0;
          chartData.add(ChartSampleData(
            x: label[i],
            Present: present,
            Halfday: halfday,
            MissPunch: missPunch,
            Holiday: holiday,
            weekoff: weekoff,
            Leave: leave,
            Absent: absent,
          ));
        }
        onDataLoaded(chartData);
        onLoadingChanged(false);
      } else if (resp.status == sessionTimeout) {
        onLoadingChanged(false);
        SessionExpireAlert().show(context);
      } else {
        onLoadingChanged(false);
        onError("${resp.message}");
      }
    }).catchError((e) {
      onLoadingChanged(false);
      onError(e.toString());
    });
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
      attendanceMonthYearController.text = "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
      chartData.clear();
      label.clear();
      body.clear();
      await loadAttendanceGraphData();
    }
  }

  void setCompanyId(int? companyId) {
    cmpId = companyId;
  }

  bool get mounted => true;

  void dispose() {
    attendanceMonthYearController.dispose();
  }
}
