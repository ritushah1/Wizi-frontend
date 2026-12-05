import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/employee_status_model.dart' as te;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class EmployeeStatusView extends StatelessWidget {
  final List<te.Data> dataList;
  final bool loading;
  final Widget Function(int) chartBuilder;
  final VoidCallback onViewPressed;

  const EmployeeStatusView({
    Key? key,
    required this.dataList,
    required this.loading,
    required this.chartBuilder,
    required this.onViewPressed,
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
                  visible: !loading || dataList.isNotEmpty,
                  child: dataList.isNotEmpty
                      ? Column(
                          children: [
                            ListView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: dataList.length,
                              itemBuilder: (BuildContext context, int index) {
                                return chartBuilder(index);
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
                  visible: loading,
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
}
