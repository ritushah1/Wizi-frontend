import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/over_time_menu_screen/overtime_report/overtime_report_list_screen.dart';

class OvertimeReportScreen extends StatefulWidget {
  const OvertimeReportScreen({super.key});

  @override
  State<OvertimeReportScreen> createState() => _OvertimeReportScreenState();
}

class _OvertimeReportScreenState extends State<OvertimeReportScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  bool _loading = false;
  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];
  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;
  TextEditingController yearMonth = new TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        Navigator.pop(context);
        connectionToast(context);
      }
    });
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        paramCompanyMasterId: companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          companyList.clear();
          resp.data?.forEach((element) {
            companyList.add(element);
            if (element.companyMasterID == companyId) {
              _selectedCompany = element;
            }
          });

          await _loadBranchList(_selectedCompany?.companyMasterID);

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
          if (mounted) customToast(resp.message.toString());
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

  _loadBranchList(_selectedCompany) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}$branchDropdownUrl${_selectedCompany}";

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            branchs.add(element);
          }
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted) customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Overtime Report",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Material(
              elevation: 5,
              borderRadius: BorderRadius.circular(10),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Form(
                  autovalidateMode: _autovalidateMode,
                  key: _formKey,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10, top: 10),
                            child: _company(),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: _branch(),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: KFormField(
                              controller: yearMonth,
                              readOnly: true,
                              label: "Year Month *",
                              validator: (args) {
                                if (args.toString().isEmpty) {
                                  return "This field is required";
                                } else {
                                  return null;
                                }
                              },
                              onTap: () {
                                _fromMonthYearPicker(context);
                              },
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              FocusScope.of(context).unfocus();
                              if (_formKey.currentState!.validate()) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => OvertimeReportListScreen(
                                      branchId: _selectedBranch?.branchMasterID.toString() ?? "",
                                      cmpId: _selectedCompany!.companyMasterID!,
                                      monthYear: yearMonth.text.replaceAll("-", ""),
                                    ),
                                  ),
                                );
                              } else {
                                setState(() {
                                  _autovalidateMode = AutovalidateMode.always;
                                });
                              }
                            },
                            child: Padding(
                              padding: const EdgeInsets.only(bottom: 10, top: 10),
                              child: Material(
                                elevation: 4,
                                color: AppColors.primaryBtnColor,
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.all(13),
                                        child: Text(
                                          "Submit",
                                          style: setBigTitleStyle(context)
                                              .copyWith(color: Colors.white),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          )
                        ],
                      ),
                      Visibility(
                        visible: _loading,
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  DateTime? selected;
  Future<void> _fromMonthYearPicker(BuildContext context) async {
    final selectedDate = await showMonthPicker(
      context: context,
    monthPickerDialogSettings: MonthPickerDialogSettings(
        headerSettings: PickerHeaderSettings(
          headerCurrentPageTextStyle: TextStyle(color: Colors.white),
          headerSelectedIntervalTextStyle: TextStyle(color: Colors.white),
        ),
          dateButtonsSettings: PickerDateButtonsSettings(
        unselectedMonthsTextColor: Colors.black,
        selectedMonthBackgroundColor: AppColors.primaryColor,
      )),
      initialDate: DateTime.now(),
      firstDate: DateTime(2018),
      lastDate: DateTime(2050),
    );
    if (selectedDate != null) {
      setState(() {
        selected = selectedDate;
        yearMonth.text = "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
      });
    }
  }

  Widget _company() => Padding(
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
              _selectedCompany = data!;
              branchs.clear();
              _selectedBranch = null;
            });
            setState(() {
              _loading = true;
            });
            await _loadBranchList(_selectedCompany?.companyMasterID);
          },
        ),
      );

  Widget _branch() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyBranchListModel>(
          selectedItem: _selectedBranch,
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Branch",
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
          itemAsString: (CompanyBranchListModel? value) => "${value?.branchName}",
          items: branchs,
          onChanged: (CompanyBranchListModel? data) async {
            setState(() {
              _selectedBranch = data;
            });
          },
        ),
      );
}
