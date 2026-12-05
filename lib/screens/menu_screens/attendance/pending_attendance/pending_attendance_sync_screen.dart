import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import 'package:hrms/screens/menu_screens/attendance/pending_attendance/pending_attendance_detail_screen.dart';

class PendingAttendanceSync extends StatefulWidget {
  const PendingAttendanceSync({super.key});

  @override
  State<PendingAttendanceSync> createState() => _PendingAttendanceSyncState();
}

class _PendingAttendanceSyncState extends State<PendingAttendanceSync> {
  bool _loading = false;
  List<String> serialNoList = [];
  List<String> biometricStatusList = ['All', 'Pending'];
  bool loading = false;
  TextEditingController _fromDateController = TextEditingController();
  TextEditingController _toDateController = TextEditingController();
  var _fromDate, _toDate;
  DateTime? startDateTime;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  var _selectedSerialNo = "";
  var _selectedBiometricStatus = "";

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        _loadCompanyData();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _loadCompanyData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        paramCompanyMasterId: companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();
          resp.data?.forEach((element) {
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
          customToast(resp.message!);
        }
      }).catchError((e) {
        debugPrint(e.toString());
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: Text(
          "Pending Attendance Sync",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: Form(
              key: _formKey,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.02, vertical: height * 0.02),
                child: Container(
                  decoration:
                      BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _getCompanyDropdown(),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        _getSerialNoDropdown(),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        _getBiometricStatusDropdown(),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        _getFromDateField(),
                        SizedBox(
                          height: height * 0.01,
                        ),
                        _getToDateField(),
                        SizedBox(
                          height: height * 0.02,
                        ),
                        ElevatedButton(
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              if (_fromDate != null && _toDate != null) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PendingAttendanceDetailScreen(
                                      compId: _selectedCompany!.companyMasterID!,
                                      serialNo: _selectedSerialNo,
                                      biometricStatus: _selectedBiometricStatus,
                                      fromDate: _fromDate,
                                      toDate: _toDate,
                                    ),
                                  ),
                                );
                              }
                            }
                          },
                          style: ElevatedButton.styleFrom(fixedSize: Size(width * 0.90, 40)),
                          child: Text(
                            "Submit",
                            style: setButtonTextStyle(context),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
    );
  }

  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;
  _getCompanyDropdown() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: DropdownSearch<CompanyData>(
        validator: (CompanyData? value) {
          if (value == "" || value == null) {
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
        onChanged: (CompanyData? data) async {
          setState(() {
            _selectedCompany = data;
          });
          await _serialNoList(_selectedCompany?.companyMasterID);
        },
      ),
    );
  }

  _serialNoList(cmpId) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        loading = true;
      });
      String url = AppColors.baseURL + getBiometricsSerialNos;
      Map req = {"page": '', paramCompanyMasterId: cmpId, "limit": ""};
      await Network().getSerialNo(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          if (resp.data != null) {
            for (var element in resp.data!.biometricSerialNo!) {
              serialNoList.add(element);
            }
          }
        }
        setState(() {
          loading = false;
        });
      }).catchError((e) {
        setState(() {
          loading = false;
        });

        customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  _getSerialNoDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownSearch<String>(
        selectedItem: _selectedSerialNo,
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
              labelText: "Serial Number *",
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              isDense: true),
        ),
        onChanged: (var data) async {
          if (_selectedCompany == null) {
            customToast("Please select company");
          } else {
            setState(() {
              _selectedSerialNo = data!;
            });
          }
        },
        validator: (var args) {
          if (args == null || _selectedSerialNo == "") {
            return 'This field is required';
          } else {
            return null;
          }
        },
        items: serialNoList.map<String>((var value) {
          return value;
        }).toList(),
      ),
    );
  }

  _getBiometricStatusDropdown() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownSearch<String>(
        selectedItem: _selectedBiometricStatus,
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
              labelText: "Biometric Status *",
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              isDense: true),
        ),
        onChanged: (var data) async {
          setState(() {
            _selectedBiometricStatus = data!;
          });
        },
        validator: (var args) {
          if (args == null || _selectedBiometricStatus == "") {
            return 'This field is required';
          } else {
            return null;
          }
        },
        items: biometricStatusList.map<String>((var value) {
          return value;
        }).toList(),
      ),
    );
  }

  _getFromDateField() => Padding(
        padding: const EdgeInsets.only(top: 10.0),
        child: KFormField(
          controller: _fromDateController,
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
                _fromDateController.text = DateFormat('dd-MM-yyyy').format(value);
                _fromDate = DateFormat('yyyy-MM-dd').format(value);
                startDateTime = DateFormat('yyyy-MM-dd').parse(value.toString(), true);

                setState(() {});
              }
            });
          },
          label: "From Date *",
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

  _getToDateField() => Padding(
        padding: const EdgeInsets.only(top: 15.0),
        child: KFormField(
          controller: _toDateController,
          readOnly: true,
          onTap: () async {
            if (startDateTime != null) {
              FocusScope.of(context).requestFocus(FocusNode());
              showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2050),
              ).then((value) {
                if (value != null) {
                  _toDateController.text = DateFormat('dd-MM-yyyy').format(value);
                  _toDate = DateFormat('yyyy-MM-dd').format(value);

                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(_fromDateController.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(_toDateController.text);
                  if (endDate.isBefore(startDate)) {
                    customToast("End date cannot be before the start date");
                    setState(() {
                      _toDateController.text = "";
                    });
                    return;
                  }
                  setState(() {});
                }
              });
            } else {
              customToast("Please select from date first");
            }
          },
          label: "To Date *",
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
