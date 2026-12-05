import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/menu/HR_Dashboard/punchin_punchout_pie_model.dart'
    as punchpie;
import 'package:hrms/responsive_ui/responsive_ui.dart';

class PunchInOutChartView extends StatelessWidget {
  final punchpie.Data? punchPieData;
  final bool loading;
  final TextEditingController dateController;
  final Widget Function() chartBuilder;
  final VoidCallback onDatePickerTap;
  final VoidCallback onViewPressed;

  const PunchInOutChartView({
    Key? key,
    required this.punchPieData,
    required this.loading,
    required this.dateController,
    required this.chartBuilder,
    required this.onDatePickerTap,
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
          children: [
            SizedBox(height: height * 0.02),
            Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.04),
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
                    child: _buildDatePicker(context),
                  ),
                ],
              ),
            ),
            Stack(
              children: [
                Visibility(
                  visible: !loading || punchPieData != null,
                  child: Column(
                    children: [
                      punchPieData != null
                          ? chartBuilder()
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
                  visible: loading,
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

  Widget _buildDatePicker(BuildContext context) {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: dateController,
        readOnly: true,
        alignVertical: TextAlignVertical.bottom,
        onTap: onDatePickerTap,
        hint: "Select Date",
        suffix: Icon(
          Icons.date_range,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
        validator: (args) {
          if (args.toString().isEmpty) {
            return "This field is required";
          } else {
            return null;
          }
        },
      ),
    );
  }
}
