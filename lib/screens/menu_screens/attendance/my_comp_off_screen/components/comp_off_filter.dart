import 'package:flutter/material.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../custom_widgets/misc/custom_button.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';

class CompOffFilter extends StatefulWidget {
  const CompOffFilter({super.key});

  @override
  State<CompOffFilter> createState() => _CompOffFilterState();
}

class _CompOffFilterState extends State<CompOffFilter> {
  bool _loading = false;
  var startDate, endDate;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  var _selectedStatus;
  var _selectedId;
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  static const List<dynamic> statusName = [
    "APPROVED",
    "PENDING",
    "REJECTED",
  ];

  @override
  void dispose() {
    startDateController.dispose();
    endDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  _status(),
                  _getDateField(startDateController, "Select Start Date"),
                  _getDateField(endDateController, "Select End Date"),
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
                            FocusScope.of(context).unfocus();
                            if (_formKey.currentState!.validate()) {
                              Map data = {
                                'fromdate': startDate == null
                                    ? null
                                    : DateFormat('yyyy-MM-dd').format(startDate),
                                'todate': endDate == null
                                    ? null
                                    : DateFormat('yyyy-MM-dd').format(endDate),
                                'status': _selectedId ?? [],
                              };
                              Navigator.pop(context, data);
                            }
                          },
                          title: "    SUBMIT",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Visibility(
                visible: _loading,
                child: loadingProgressbar(),
              ),
            ],
          ),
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
              lastDate: DateTime(2050),
            ).then((value) {
              if (value != null) {
                if (hint == "Select Start Date") {
                  startDate = value;
                } else {
                  endDate = value;
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                if (startDateController.text.trim().isNotEmpty &&
                    endDateController.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);

                  if (endDate.isBefore(startDate)) {
                    // Display an error message or handle the invalid selection.
                    customToast("End date cannot be before the start date");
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
            if ((startDate != null && endDate == null) || (startDate == null && endDate != null)) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );

// select status
  Widget _status() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownButtonFormField(
          style: setTeamTextStyle(context),
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
          decoration: InputDecoration(
            labelText: "Select Auth Status",
            labelStyle: setTitleStyle(context),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12.0),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12.0),
            ),
            isDense: true,
          ),
          isExpanded: true,
          // validator: (var args) {
          //   if (args == null || _selectedStatus == "") {
          //     return 'This field is required';
          //   } else {
          //     return null;
          //   }
          // },
          value: _selectedStatus,
          items: statusName.map((dynamic val) {
            return DropdownMenuItem<String>(
              value: val,
              child: Text(val),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              _selectedStatus = newValue.toString();
              if (_selectedStatus == 'APPROVED') {
                _selectedId = [3];
              } else if (_selectedStatus == 'PENDING') {
                _selectedId = [0, 1, 2];
              } else if (_selectedStatus == 'REJECTED') {
                _selectedId = [4];
              } else {
                _selectedId = [0, 1, 2];
              }
            });
          },
        ),
      );
}
