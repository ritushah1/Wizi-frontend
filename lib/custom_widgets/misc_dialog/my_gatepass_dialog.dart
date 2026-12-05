import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import '../../../base/app_colors.dart';

class MyGatePassFilter extends StatefulWidget {
  const MyGatePassFilter({super.key});

  @override
  State<MyGatePassFilter> createState() => _MyGatePassFilterState();
}

class _MyGatePassFilterState extends State<MyGatePassFilter> {
  var startDate, endDate;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();

  var _selectedStatus;
  var _selectedId;
  List<dynamic> StatusName = [
    "All",
    "Checked in",
    "Completed",
    "New",
  ];

  @override
  Widget build(BuildContext mainContext) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          _status(),
          _getDateField(startDateController, "Select Start Date *", mainContext),
          _getDateField(endDateController, "Select End Date *", mainContext),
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
                        'startdate': DateFormat('yyyy-MM-dd').format(startDate),
                        'enddate': DateFormat('yyyy-MM-dd').format(endDate),
                        'status': _selectedId,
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
    );
  }

// select status
  Widget _status() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
          child: DropdownButtonFormField(
            validator: (var args) {
              if (args == null || _selectedStatus == "") {
                return 'This field is required';
              } else {
                return null;
              }
            },
            style: setTeamTextStyle(context),
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
            decoration: InputDecoration(
              labelText: "Select Status *",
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
            value: _selectedStatus,
            items: StatusName.map((dynamic val) {
              return DropdownMenuItem<String>(
                value: val,
                child: Text(val),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedStatus = newValue.toString();
                if (_selectedStatus == 'All') {
                  _selectedId = "0";
                } else if (_selectedStatus == 'Checked in') {
                  _selectedId = "1";
                } else if (_selectedStatus == 'Completed') {
                  _selectedId = "2";
                } else {
                  _selectedId = "3";
                }
              });
            },
          ),
        ),
      );

// date filed
  _getDateField(TextEditingController controller, String hint, BuildContext mainContext) => Padding(
        padding: setTextFormPaddingStyle(context),
          child: KFormField(
            controller: controller,
            readOnly: true,
            onTap: () async {
              FocusScope.of(context).requestFocus(FocusNode());

              return showDatePicker(
                context: context,
                builder: (context, child) {
                  return SizedBox(
                    height: 1000,
                    width: 1000,
                    child: Column(
                      children: [
                        SizedBox(
                          height: 500,
                          width: 700,
                          child: child,
                        )
                      ],
                    ),
                  );
                },
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2050),
              ).then((value) {
                if (value != null) {
                  if (hint == "Select Start Date *") {
                    startDate = value;
                  } else {
                    endDate = value;
                  }
                  setState(() {
                    controller.text = DateFormat('dd-MM-yyyy').format(value);
                  });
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

//
}
