import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/constants.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../custom_widgets/misc/custom_button.dart';
import '../../../../../main.dart';
import '../../../../../models/company_branch_list_model.dart';
import '../../../../../models/gatepass_company_model.dart';
import '../../../../../models/menu/PreBoarding/department_model.dart';
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'package:hrms/models/menu/check list/checklist/GetDesignationModel.dart' as de;

class EwaFilterScreen extends StatefulWidget {
  const EwaFilterScreen({super.key});

  @override
  State<EwaFilterScreen> createState() => _EwaFilterScreenState();
}

class _EwaFilterScreenState extends State<EwaFilterScreen> {
  bool _loading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];
  List<DepartmentList> departmentList = [];
  DepartmentList? _selectedDepartment;
  de.Designation? _selectedDesignation;
  List<de.Designation> designationList = [];
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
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

  _BranchList(cmpId) async {
    setState(() {
      _loading = true;
    });
    String url = "${AppColors.baseURL}$branchDropdownUrl${cmpId}";

    await Network().BranchList(url).then((resp) {
      if (resp.isNotEmpty) {
        branchs.clear();
        for (var element in resp) {
          branchs.add(element);
        }
      }
      setState(() {
        _loading = false;
      });
    }).catchError((e) {
      customToast(e.toString());
    });
  }

  _designation(comId) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}$designationDropdownUrl${comId}";

      await Network().getdesignation(url).then((resp) async {
        if (resp.status == 200) {
          designationList.clear();
          resp.data?.forEach((element) {
            designationList.add(element);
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
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          if (mounted) customToast(e.toString());
        }
      });
    } else {
      setState(() {
        _loading = false;
      });
      customToast(AppColors.connectError);
    }
  }

  _departmentLoad(comId) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = "${AppColors.baseURL}$departmentDropdownUrl${comId}";

      await Network().departmentList(url).then((resp) {
        if (resp.status == 200) {
          departmentList.clear();
          resp.data?.forEach((element) {
            departmentList.add(element);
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
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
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
              Visibility(
                visible: _loading || companyList.isNotEmpty,
                child: Column(
                  children: [
                    _company(),
                    _branch(),
                    _department(),
                    _designationDrop(),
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
                              if (_formKey.currentState!.validate()) {
                                Map data = {
                                  "companyID": _selectedCompany?.companyMasterID,
                                  "branchId": _selectedBranch?.branchMasterID,
                                  "designationId": _selectedDesignation?.designationId,
                                  "departmentId": _selectedDepartment?.departmentId,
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

  // company
  Widget _company() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyData>(
          selectedItem: _selectedCompany,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            searchFieldProps: TextFieldProps(
              style: setTeamTextStyle(context),
            ),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTeamTextStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Company *",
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
              isDense: true,
            ),
          ),
          validator: (var args) {
            if (args == null || _selectedCompany == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          onChanged: (CompanyData? val) async {
            setState(() {
              _selectedCompany = val;
              _selectedBranch = null;
            });
            setState(() {
              _loading = true;
            });
            await _BranchList(_selectedCompany!.companyMasterID);
            await _departmentLoad(_selectedCompany!.companyMasterID);
            await _designation(_selectedCompany!.companyMasterID);
          },
          itemAsString: (CompanyData value) => "${value.companyName}",
          items: companyList.map<CompanyData>((var value) {
            return value;
          }).toList(),
        ),
      );

  // branch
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

  Widget _department() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<DepartmentList>(
          selectedItem: _selectedDepartment,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            searchFieldProps: TextFieldProps(
              style: setTeamTextStyle(context),
            ),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTeamTextStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Department",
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
              isDense: true,
            ),
          ),
          // validator: (var args) {
          //   if (args == null || _selectedDepartment == "") {
          //     return 'This field is required';
          //   } else {
          //     return null;
          //   }
          // },
          onChanged: (DepartmentList? data) async {
            setState(() {
              _selectedDepartment = data;
            });
          },
          itemAsString: (DepartmentList value) => "${value.departmentName}",
          items: departmentList.map<DepartmentList>((var value) {
            return value;
          }).toList(),
        ),
      );

  Widget _designationDrop() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<de.Designation>(
          selectedItem: _selectedDesignation,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            searchFieldProps: TextFieldProps(
              style: setTeamTextStyle(context),
            ),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTeamTextStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Designation",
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
              isDense: true,
            ),
          ),
          // validator: (var args) {
          //   if (args == null || _selectedDesignation == "") {
          //     return 'This field is required';
          //   } else {
          //     return null;
          //   }
          // },
          onChanged: (de.Designation? data) async {
            setState(() {
              _selectedDesignation = data;
            });
          },
          itemAsString: (de.Designation value) => "${value.designationName}",
          items: designationList.map<de.Designation>((var value) {
            return value;
          }).toList(),
        ),
      );
}
