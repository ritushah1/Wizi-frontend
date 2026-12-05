import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/models/gatepass_company_model.dart';

class EmployeePunchFilter extends StatefulWidget {
  final int cmpId;
  final String fromDate;
  const EmployeePunchFilter({super.key, required this.cmpId, required this.fromDate});

  @override
  State<EmployeePunchFilter> createState() => _EmployeePunchFilterState();
}

class _EmployeePunchFilterState extends State<EmployeePunchFilter> {
  bool _loading = false;
  var startDate;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  String formatDate(String dateString) {
    // Parse the date using the custom format 'MM-dd-yyyy'
    DateTime dateTime = DateFormat('yyyy-MM-dd').parse(dateString);

    // Format the parsed date to 'yyyy-MM-dd'
    String formattedDate = DateFormat('dd-MM-yyyy').format(dateTime);

    return formattedDate;
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      startDateController.text = formatDate(widget.fromDate.toString());
      DateTime dateTime = DateFormat('yyyy-MM-dd').parse(widget.fromDate.toString());
      startDate = dateTime;
      selectReportType = 1;
      await _loadCompanyData();
    });
  }

  _loadCompanyData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();
      int companyId = prefs.getInt("companyId")!;
      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        paramCompanyMasterId: companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();
          resp.data?.forEach((element) {
            if (widget.cmpId.toString() == element.companyMasterID.toString()) {
              _selectedCompany = element;
            }

            companyList.add(element);
          });
          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          customToast(resp.message.toString());
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  int? selectReportType;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: _formKey,
        child: Wrap(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  children: [
                    _company(),
                    _getDateField(startDateController, "Select From Date *"),
                    _attendanceReportType(),
                  ],
                ),
                Visibility(visible: _loading, child: const CircularProgressIndicator())
              ],
            ),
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
                          'startdate': startDate != null ? DateFormat('yyyy-MM-dd').format(startDate) : null,
                          'companyid': _selectedCompany!.companyMasterID,
                          'report': selectReportType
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
      ),
    );
  }

  Widget _attendanceReportType() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: DropdownButtonFormField(
        validator: (value) {
          if (value == "" || value == null) {
            return "This field is required";
          } else {
            return null;
          }
        },
        isDense: true,
        isExpanded: true,
        value: selectReportType,
        decoration: InputDecoration(
          labelText: "Attendance Report Type *",
          labelStyle: setTitleStyle(context),
          errorStyle: setErrorTextStyle(context),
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
        items: const [
          DropdownMenuItem<int>(
            value: 0,
            child: Text('Present Absent Report'),
          ),
          DropdownMenuItem<int>(
            value: 1,
            child: Text('InTime OutTime Report'),
          ),
        ],
        onChanged: (int? value) {
          setState(() {
            selectReportType = value; // Update the selected value
          });
        },
      ),
    );
  }

  Widget _company() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyData>(
          validator: (var args) {
            if (args == null || _selectedCompany == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          selectedItem: _selectedCompany,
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
              labelText: "Select Company *",
              labelStyle: setTitleStyle(context),
              errorStyle: setErrorTextStyle(context),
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
          ),
          itemAsString: (CompanyData? value) => "${value?.companyName}",
          items: companyList,
          onChanged: (val) async {
            setState(() {
              _selectedCompany = val;
            });
          },
        ),
      );

// date filed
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
                startDate = value;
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
}
