import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

/// Punch In & Out Chart Widget
Widget buildPunchInPunchOutChart({
  required BuildContext context,
  required double height,
  required bool punchInOutPieLoading,
  required dynamic punchPieData,
  required String datePunchInandOutController,
  required int? cmpId,
  required Widget Function() punchInOutChart,
  required Widget Function() datePickerWidget,
  required VoidCallback onViewPressed,
}) {
  return Padding(
    padding: EdgeInsets.all(
      MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: height * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Punch In & Out",
                  style: setTitleStyle(context),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.5,
                  height: MediaQuery.of(context).size.height * 0.065,
                  child: datePickerWidget(),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Visibility(
                visible: !punchInOutPieLoading || punchPieData != null,
                child: Column(
                  children: [
                    punchPieData != null
                        ? punchInOutChart()
                        : const Center(
                            child: EmptyWidget(msg: "Data not found!"),
                          ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          KElevatedBtn(
                            onPressed: onViewPressed,
                            btnText: 'View',
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              Visibility(
                visible: punchInOutPieLoading,
                child: SizedBox(
                  height: height * 0.3,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

/// Employee Status Chart Widget
Widget buildEmployeeStatusChart({
  required BuildContext context,
  required double height,
  required bool empStatusLoading,
  required List<dynamic> dataList,
  required Widget Function(int) doughnutChart,
  required VoidCallback onViewPressed,
}) {
  return Padding(
    padding: EdgeInsets.all(
      MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: height * 0.02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: MediaQuery.of(context).size.width * 0.04),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Employee Status",
                  style: setTitleStyle(context),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Visibility(
                visible: !empStatusLoading || dataList.isNotEmpty,
                child: dataList.isNotEmpty
                    ? Column(
                        children: [
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: dataList.length,
                            itemBuilder: (BuildContext context, int index) {
                              return doughnutChart(index);
                            },
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                KElevatedBtn(
                                  onPressed: onViewPressed,
                                  btnText: 'View',
                                ),
                              ],
                            ),
                          )
                        ],
                      )
                    : const Center(
                        child: EmptyWidget(msg: "Data Not Found !"),
                      ),
              ),
              Visibility(
                visible: empStatusLoading,
                child: Center(
                  heightFactor: height * 0.01,
                  child: const CircularProgressIndicator(),
                ),
              ),
            ],
          )
        ],
      ),
    ),
  );
}

/// Payroll Graph Widget
Widget buildPayrollGraph({
  required BuildContext context,
  required double height,
  required bool payrollLoading,
  required dynamic payrollData,
  required TextEditingController monthYearController,
  required Widget Function() payrollChart,
  required VoidCallback onMonthYearTap,
}) {
  return Padding(
    padding: EdgeInsets.all(
      MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "PayRoll",
                  style: setTitleStyle(context),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  height: MediaQuery.of(context).size.height * 0.05,
                  child: KFormField(
                    prefix: const Icon(Icons.date_range_sharp),
                    alignVertical: TextAlignVertical.top,
                    controller: monthYearController,
                    readOnly: true,
                    label: "Month Year",
                    onTap: onMonthYearTap,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Visibility(
                visible: !payrollLoading || payrollData != null,
                child: payrollData != null
                    ? Column(
                        children: [
                          payrollChart(),
                        ],
                      )
                    : const Center(
                        child: EmptyWidget(msg: "Data Not Found!"),
                      ),
              ),
              Visibility(
                visible: payrollLoading,
                child: Center(
                  heightFactor: height * 0.01,
                  child: const CircularProgressIndicator(),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

/// Attendance Graph Widget
Widget buildAttendanceGraph({
  required BuildContext context,
  required double height,
  required bool attendanceLoading,
  required List<dynamic> chartData,
  required TextEditingController monthYearController,
  required Widget Function() attendanceChart,
  required VoidCallback onMonthYearTap,
}) {
  return Padding(
    padding: EdgeInsets.all(
      MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Attendance",
                  style: setTitleStyle(context),
                ),
                SizedBox(
                  width: MediaQuery.of(context).size.width * 0.45,
                  height: MediaQuery.of(context).size.height * 0.05,
                  child: KFormField(
                    prefix: const Icon(Icons.date_range_sharp),
                    alignVertical: TextAlignVertical.top,
                    controller: monthYearController,
                    readOnly: true,
                    label: "Month Year",
                    onTap: onMonthYearTap,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            children: [
              Visibility(
                visible: !attendanceLoading || chartData.isNotEmpty,
                child: chartData.isNotEmpty
                    ? Column(
                        children: [
                          attendanceChart(),
                        ],
                      )
                    : const EmptyWidget(msg: "Data not found"),
              ),
              Visibility(
                visible: attendanceLoading,
                child: Center(
                  heightFactor: height * 0.01,
                  child: const CircularProgressIndicator(),
                ),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

/// Request Box Widget
Widget buildReqBox({
  required BuildContext context,
  required Widget Function() reqBoxContent,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: MediaQuery.of(context).size.height * 0.01,
      horizontal: MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: reqBoxContent(),
    ),
  );
}

/// Miss Punch Box Widget
Widget buildMissPunchBox({
  required BuildContext context,
  required Widget Function() missPunchContent,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: MediaQuery.of(context).size.height * 0.01,
      horizontal: MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: missPunchContent(),
    ),
  );
}

/// Gender Punch Status Widget
Widget buildGenderPunchStatus({
  required BuildContext context,
  required Widget Function() genderPunchContent,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: MediaQuery.of(context).size.height * 0.01,
      horizontal: MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: genderPunchContent(),
    ),
  );
}

/// Employee Status Card Widget
Widget buildEmployeeStatusCard({
  required BuildContext context,
  required List<dynamic> dataList,
  required Widget Function(int) statusCard,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: MediaQuery.of(context).size.height * 0.01,
      horizontal: MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: dataList.length,
        itemBuilder: (BuildContext context, int index) {
          return statusCard(index);
        },
      ),
    ),
  );
}

/// Employee Punch In Out Card Widget
Widget buildEmployeePunchInOutCard({
  required BuildContext context,
  required List<dynamic> punchInPunchOutList,
  required Widget Function(int) punchCard,
}) {
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: MediaQuery.of(context).size.height * 0.01,
      horizontal: MediaQuery.of(context).size.width * 0.02,
    ),
    child: Container(
      decoration: primaryDecoration(),
      child: ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: punchInPunchOutList.length,
        itemBuilder: (BuildContext context, int index) {
          return punchCard(index);
        },
      ),
    ),
  );
}
