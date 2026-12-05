import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';

import '../../responsive_ui/responsive_ui.dart';
import 'custom_button.dart';

class VehicleMeterDetailsFilter extends StatefulWidget {
  const VehicleMeterDetailsFilter({super.key});

  @override
  State<VehicleMeterDetailsFilter> createState() => _VehicleMeterDetailsFilterState();
}

class _VehicleMeterDetailsFilterState extends State<VehicleMeterDetailsFilter> {
  var startDate = "";
  var endDate = "";

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Wrap(
          children: [
            _getDateField(startDateCtrl, "Select Start Date *"),
            _getDateField(endDateCtrl, "Select End Date *"),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height * 0.01,
                    bottom: MediaQuery.of(context).size.height * 0.01,
                  ),
                  child: CustomButton(
                    title: "    SUBMIT",
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        Map data = {
                          "StartDate": startDate,
                          "EndDate": endDate,
                        };
                        Navigator.pop(context, data);
                      } else {
                        return null;
                      }
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  // date filter
  _getDateField(TextEditingController controller, String hint) => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: controller,
          readOnly: true,
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime.now(),
            ).then((value) {
              if (value != null) {
                if (hint == "Select Start Date *") {
                  startDate = DateFormat('yyyy-MM-dd').format(value).toString();
                } else {
                  endDate = DateFormat('yyyy-MM-dd').format(value).toString();
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                print("start date : ${startDate}");
                print("end date : ${endDate}");
                if (startDateCtrl.text.trim().isNotEmpty && endDateCtrl.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateCtrl.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateCtrl.text);
                  if (endDate.isBefore(startDate)) {
                    // Display an error message or handle the invalid selection.
                    customToast("End date cannot be before the start date");
                    print("End date cannot be before the start date");
                    setState(() {
                      controller.text = "";
                    });
                    return;
                  }
                }
              }
            });
          },
          hint: hint,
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
