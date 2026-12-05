import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/req_constants.dart';
import '../../base/common_methods.dart';
import '../../main.dart';
import '../../responsive_ui/responsive_ui.dart';
import '../misc/custom_button.dart';
import '../custom_form_field.dart';

class DateFilterDialog extends StatefulWidget {
  final bool stopFutureDate;
  const DateFilterDialog({Key? key, this.stopFutureDate = false}) : super(key: key);

  @override
  _DateFilterDialogState createState() => _DateFilterDialogState();
}

class _DateFilterDialogState extends State<DateFilterDialog> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  var startDate, endDate;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          _getDateField(startDateController, "Select Start Date *"),
          _getDateField(endDateController, "Select End Date *"),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).size.height * 0.01,
                  bottom: MediaQuery.of(context).size.height * 0.01,
                ),
                child: CustomButton(
                  onPressed: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      FocusScope.of(context).unfocus();

                      if (_formKey.currentState!.validate()) {
                        Map data = {
                          paramStartDate: DateFormat('yyyy-MM-dd').format(DateTime.parse(startDate)),
                          paramEndDate: DateFormat('yyyy-MM-dd').format(DateTime.parse(endDate)),
                        };
                        Navigator.pop(context, data);
                      }
                    } else {
                      Navigator.pop(context);
                      connectionToast(context);
                    }
                  },
                  title: "    SUBMIT",
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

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
              lastDate: widget.stopFutureDate ? DateTime.now() : DateTime(2050),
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
                if (startDateController.text.trim().isNotEmpty && endDateController.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);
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
