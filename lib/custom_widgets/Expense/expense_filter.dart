import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:hrms/base/env_var.dart';
import 'package:intl/intl.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../base/app_colors.dart';
import '../misc/custom_button.dart';
import '../custom_form_field.dart';

class ExpenseFilterScreen extends StatefulWidget {
  const ExpenseFilterScreen({super.key});

  @override
  State<ExpenseFilterScreen> createState() => _ExpenseFilterScreenState();
}

class _ExpenseFilterScreenState extends State<ExpenseFilterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  var startDate = "";
  var endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCompany();
  }

  Future<void> _loadCompany() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? companyId = prefs.getInt("companyId");

    if (companyId == mehtaCompanyID) {
      setState(() {
        expenseType.add("Service");
      });
    }
  }

  var _selectedExpenseType = "";
  List<String> expenseType = [
    'All',
    'Personal',
    'Project',
    'Tour',
    'Visit',
  ];

  var selectedAuthStatus;
  List<String> authStatusTypeList = [
    "Pending",
    "Approved",
    "Rejected",
    "Paid",
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Wrap(
          children: [
            _getDateField(startDateCtrl, "Select From Date *"),
            _getDateField(endDateCtrl, "Select To Date *"),
            _getSelectExpenseType(),
            _getSelectAuthType(),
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
                          'ExpenseType': _selectedExpenseType,
                          'AuthType': selectedAuthStatus,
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

// expense type
  Widget _getSelectExpenseType() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<String>(
          selectedItem: _selectedExpenseType,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Expense Type",
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
                borderRadius: BorderRadius.circular(12.0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.grey, width: 1.5),
                borderRadius: BorderRadius.circular(12.0),
              ),
              isDense: true,
            ),
          ),
          onChanged: (var data) async {
            setState(() {
              _selectedExpenseType = data!;
            });
          },
          items: expenseType.map<String>((var value) {
            return value;
          }).toList(),
        ),
      );

// Auth type
  Widget _getSelectAuthType() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<String>(
          selectedItem: selectedAuthStatus,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Auth Type",
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
                borderRadius: BorderRadius.circular(12.0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.grey, width: 1.5),
                borderRadius: BorderRadius.circular(12.0),
              ),
              isDense: true,
            ),
          ),
          onChanged: (var data) async {
            setState(() {
              selectedAuthStatus = data!;
            });
          },
          items: authStatusTypeList.map<String>((var value) {
            return value;
          }).toList(),
        ),
      );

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
                if (hint == "Select From Date *") {
                  startDate = DateFormat('yyyy-MM-dd').format(value).toString();
                } else {
                  endDate = DateFormat('yyyy-MM-dd').format(value).toString();
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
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
          label: hint,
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
