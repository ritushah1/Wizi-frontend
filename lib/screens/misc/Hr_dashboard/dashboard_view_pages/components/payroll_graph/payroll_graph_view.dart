import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/rayroll_barbargraphmodel.dart' as ta;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class PayrollGraphView extends StatelessWidget {
  final ta.Data? payrollData;
  final bool loading;
  final TextEditingController monthYearController;
  final Widget Function() chartBuilder;
  final VoidCallback onMonthYearTap;

  const PayrollGraphView({
    Key? key,
    required this.payrollData,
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
                  visible: !loading || payrollData != null,
                  child: payrollData != null
                      ? Column(
                          children: [
                            chartBuilder(),
                          ],
                        )
                      : const Center(
                          child: EmptyWidget(msg: "Data Not Found!"),
                        ),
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
