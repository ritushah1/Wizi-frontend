import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class AttendanceGraphView extends StatelessWidget {
  final bool hasData;
  final bool loading;
  final TextEditingController monthYearController;
  final Widget Function() chartBuilder;
  final VoidCallback onMonthYearTap;

  const AttendanceGraphView({
    Key? key,
    required this.hasData,
    required this.loading,
    required this.monthYearController,
    required this.chartBuilder,
    required this.onMonthYearTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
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
                  visible: !loading || hasData,
                  child: hasData
                      ? Column(
                          children: [
                            chartBuilder(),
                          ],
                        )
                      : const EmptyWidget(msg: "Data not found"),
                ),
                Visibility(
                  visible: loading,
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
}
