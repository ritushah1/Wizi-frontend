import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/user_filters/filter_user_screen.dart';
import 'package:hrms/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/models/menu/PreBoarding/department_model.dart';
import '../../../base/app_colors.dart';
import '../../../base/constants.dart';
import '../../../custom_widgets/misc/custom_button.dart';
import '../../../models/company_branch_list_model.dart';
import '../../../models/gatepass_company_model.dart';
import '../../../models/user_auth_list_model.dart' as username;
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';
import '../../../../models/menu/check list/checklist/GetDesignationModel.dart' as de;
import 'package:hrms/models/menu/master/division_model/division_list_model.dart' as te;
import 'package:hrms/models/menu/master/working_area_model/list_working_area_model.dart'
    as we;
import 'package:intl/intl.dart';

class CommonAllFilterWithDate extends StatefulWidget {
  final bool dateReq;
  const CommonAllFilterWithDate({
    Key? key,
    this.dateReq = false,
  }) : super(key: key);

  @override
  State<CommonAllFilterWithDate> createState() => _CommonAllFilterWithDateState();
}

class _CommonAllFilterWithDateState extends State<CommonAllFilterWithDate> {
  bool _loading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<int?> userIds = [];
  TextEditingController _userController = TextEditingController();
  List<username.UserList> dataList = [];
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];
  var startDate, endDate;
  te.Data? _selectedDivision;
  we.Data? _selectedWorkingArea;
  List<DepartmentList> departmentList = [];
  DepartmentList? _selectedDepartment;
  de.Designation? _selectedDesignation;
  List<de.Designation> designationList = [];
  List<te.Data> divisionDataList = [];
  List<we.Data> workingAreaData = [];
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();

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
          await _loadWorkingArea(_selectedCompany!.companyMasterID.toString());
          await _loadDivision(_selectedCompany!.companyMasterID.toString());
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

  _loadDivision(String companyId) async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}$divisionDropdownUrl?companyMasterID=$companyId&status=1";

      await Network().viewDivision(url).then((resp) {
        if (resp.status == 200) {
          divisionDataList.clear();
          resp.data!.forEach((element) {
            divisionDataList.add(element);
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
        setState(() {
          _loading = false;
        });
      });
    } else {
      connectionToast();
    }
  }

  _loadWorkingArea(String companyId) async {
    if (mounted)
      setState(() {
        _loading = true;
      });

    var result = await checkConnectivity();
    if (result) {
      String url =
          "${AppColors.baseURL}$workingAreaDropdownUrl?companyMasterID=$companyId&status=1";

      await Network().viewWorkingArea(url).then((resp) {
        if (resp.status == 200) {
          workingAreaData.clear();

          resp.data?.forEach((element) {
            workingAreaData.add(element);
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
          customToast(AppColors.baseError);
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
      connectionToast();
    }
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
                    _workingArea(),
                    _division(),
                    _getDateField(startDateController,
                        widget.dateReq ? "Select Start Date *" : "Select Start Date"),
                    _getDateField(endDateController, "Select End Date"),
                    _user(),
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
                                    'departmentId': _selectedDepartment != null
                                        ? _selectedDepartment!.departmentId
                                        : null,
                                    'designationId': _selectedDesignation != null
                                        ? _selectedDesignation!.designationId
                                        : null,
                                    'workingArea': _selectedWorkingArea != null
                                        ? _selectedWorkingArea!.id
                                        : null,
                                    'division':
                                        _selectedDivision != null ? _selectedDivision!.id : null,
                                    'userid': userIds,
                                    if (startDate != null)
                                      paramStartDate: DateFormat('yyyy-MM-dd').format(startDate),
                                    if (endDate != null)
                                      paramEndDate: DateFormat('yyyy-MM-dd').format(endDate),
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
                _selectedDivision = null;
                _selectedWorkingArea = null;
                userIds.clear();
                _userController.clear();
              });
              await _BranchList(_selectedCompany!.companyMasterID);
              await _departmentLoad(_selectedCompany!.companyMasterID);
              await _designation(_selectedCompany!.companyMasterID);
              await _loadWorkingArea(_selectedCompany!.companyMasterID.toString());
              await _loadDivision(_selectedCompany!.companyMasterID.toString());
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
              userIds.clear();
              _userController.clear();
            });
          },
        ),
      );

  Widget _division() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<te.Data>(
            selectedItem: _selectedDivision,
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
                labelText: "Select Division",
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
            //   if (args == null || _selectedBranch == "") {
            //     return 'This field is required';
            //   } else {
            //     return null;
            //   }
            // },
            onChanged: (te.Data? data) async {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedDivision = data;
              });
            },
            itemAsString: (te.Data value) => "${value.divisionName}",
            items: divisionDataList),
      );
  Widget _workingArea() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<we.Data>(
            selectedItem: _selectedWorkingArea,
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
                labelText: "Select Working Area",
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
            //   if (args == null || _selectedBranch == "") {
            //     return 'This field is required';
            //   } else {
            //     return null;
            //   }
            // },
            onChanged: (we.Data? data) async {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedWorkingArea = data;
              });
            },
            itemAsString: (we.Data value) => "${value.workingAreaName}",
            items: workingAreaData),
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
              userIds.clear();
              _userController.clear();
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
              userIds.clear();
              _userController.clear();
              _selectedDesignation = data;
            });
          },
          itemAsString: (de.Designation value) => "${value.designationName}",
          items: designationList.map<de.Designation>((var value) {
            return value;
          }).toList(),
        ),
      );

// user filter
  Widget _user() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _userController,
        readOnly: true,
        maxLines: 3,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FilterUserScreen(
                    cmpId: _selectedCompany?.companyMasterID.toString(),
                    branchId: _selectedBranch?.branchMasterID.toString(),
                    departmentId: _selectedDepartment?.departmentId.toString(),
                    designationId: _selectedDesignation?.designationId.toString(),
                    divisionId: _selectedDivision?.id.toString(),
                    workingAreaId: _selectedWorkingArea?.id.toString(),
                  ),
                ));
            if (data != null) {
              FilterUserData mydata = data as FilterUserData;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
            }
          }
        },
        validator: (args) {
          if (args.toString().isEmpty) {
            return 'This field is required';
          } else {
            return null;
          }
        },
        label: "Select Employee *",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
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
                if (hint == "Select Start Date *" || hint == "Select Start Date") {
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
          validator: widget.dateReq
              ? (args) {
                  if (args.toString().isEmpty) {
                    return "This field is required";
                  } else {
                    return null;
                  }
                }
              : null,
        ),
      );
}
