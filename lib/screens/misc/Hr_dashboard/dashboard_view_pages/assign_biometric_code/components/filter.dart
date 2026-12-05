import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/models/menu/check%20list/checklist/GetDesignationModel.dart' as de;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/models/menu/PreBoarding/department_model.dart';
import '../../../../../../../base/app_colors.dart';
import '../../../../../../../models/user_auth_list_model.dart' as username;

class AssignBiometricFilter extends StatefulWidget {
  final bool isProfileStatus;
  const AssignBiometricFilter({Key? key, this.isProfileStatus = false}) : super(key: key);

  @override
  State<AssignBiometricFilter> createState() => _AssignBiometricFilterState();
}

class _AssignBiometricFilterState extends State<AssignBiometricFilter> {
  bool _loading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<username.UserList> dataList = [];
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];
  String? _selectedAssignType = "Assigned";
  List<DepartmentList> departmentList = [];
  DepartmentList? _selectedDepartment;
  de.Designation? _selectedDesignation;
  List<de.Designation> designationList = [];
  final List<String> _assignTypeDataList = ["Assigned", "Not Assigned"];
  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadCompanyData();
      } else {
        Navigator.pop(context);
        connectionToast();
      }
    });
  }

  _loadCompanyData() async {
    setState(() {
      _loading = true;
    });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? companyId = prefs.getInt("companyId");

    String url = AppColors.baseURL + getCompanyGatePass;

    Map req = {
      paramCompanyMasterId: companyId,
    };

    await Network().getCompanyList(url, jsonEncode(req)).then((resp) async {
      if (resp.status == 200) {
        companyList.clear();

        resp.data?.forEach((element) {
          if (element.companyMasterID.toString() == companyId.toString()) {
            _selectedCompany = element;
          }
          companyList.add(element);
        });
        if (_selectedCompany != null) {
          await _BranchList(_selectedCompany!.companyMasterID);
          await _departmentLoad(_selectedCompany!.companyMasterID);
          await _designation(_selectedCompany!.companyMasterID);
        }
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
      if (mounted)
        setState(() {
          _loading = false;
        });
      if (mounted) customToast(e.toString());
    });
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
      if (mounted) customToast(e.toString());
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
      connectionToast();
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
                    _assignType(),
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
                                    'id': _selectedCompany?.companyMasterID,
                                    'departmentId': _selectedDepartment?.departmentId,
                                    'designationId': _selectedDesignation?.designationId,
                                    'assignType': _selectedAssignType == "Assigned" ? true : false,
                                    'branchId': _selectedBranch?.branchMasterID,
                                  };
                                  Navigator.pop(context, data);
                                }
                              } else {
                                Navigator.pop(context);
                                connectionToast();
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

// select company
  Widget _company() => Visibility(
        child: Padding(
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
                branchs.clear();
                _selectedBranch = null;
                _selectedDepartment = null;
                _selectedDesignation = null;
                _selectedAssignType = null;
              });
              await _BranchList(_selectedCompany!.companyMasterID);
              await _departmentLoad(_selectedCompany!.companyMasterID);
              await _designation(_selectedCompany!.companyMasterID);
            },
          ),
        ),
      );

// branch
  Widget _branch() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyBranchListModel>(
          // validator: (CompanyBranchListModel? value) {
          //   if (value == "" || value == null) {
          //     return 'This field is required';
          //   } else {
          //     return null;
          //   }
          // },
          selectedItem: _selectedBranch,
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

  Widget _assignType() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<String>(
            selectedItem: _selectedAssignType,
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
                labelText: "Select Assign Type *",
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
              if (args == null || _selectedAssignType == "") {
                return 'This field is required';
              } else {
                return null;
              }
            },
            onChanged: (String? data) async {
              setState(() {
                _selectedAssignType = data;
              });
            },
            itemAsString: (String value) => "${value}",
            items: _assignTypeDataList),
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
