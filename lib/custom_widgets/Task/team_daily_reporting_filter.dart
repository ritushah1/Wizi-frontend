import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/user_filters/filter_user_screen.dart';
import '../../base/app_colors.dart';
import '../../base/common_methods.dart';
import '../../base/constants.dart';
import '../../base/session_expire_alert.dart';
import '../../main.dart';
import '../../network/network.dart';
import '../../responsive_ui/responsive_ui.dart';
import '../misc/custom_button.dart';
import '../custom_form_field.dart';
import '../../../models/company_branch_list_model.dart';
import '../../../models/gatepass_company_model.dart';
import '../../../models/user_auth_list_model.dart' as username;
import '../../../../models/menu/check list/checklist/GetDesignationModel.dart' as te;
import 'package:hrms/models/menu/PreBoarding/department_model.dart';
import 'package:hrms/models/menu/master/task_stage/task_stage_model.dart' as taskStage;

class TeamDailyReportingFilter extends StatefulWidget {
  final bool assignTask;
  const TeamDailyReportingFilter({super.key, this.assignTask = false});

  @override
  State<TeamDailyReportingFilter> createState() => _TeamDailyReportingFilterState();
}

class _TeamDailyReportingFilterState extends State<TeamDailyReportingFilter> {
  bool _loading = false;
  var startDate, endDate;
  var companyId;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  List<DepartmentList> departmentList = [];
  DepartmentList? _selectedDepartment;
  te.Designation? _selectedDesignation;
  List<te.Designation> designationList = [];
  List<int?> userIds = [];
  final TextEditingController _userController = TextEditingController();
  List<username.UserList> dataList = [];
  List<taskStage.Data> taskStageList = [];
  taskStage.Data? _selectedTaskStage;

//
  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;

  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];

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
      companyId = prefs.getInt("companyId");

      String url = AppColors.baseURL + getCompanyGatePass;

      Map req = {
        "companyMasterID": companyId,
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
          customToast(resp.message.toString());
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
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}$branchDropdownUrl${cmpId}";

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
        setState(() {
          _loading = false;
        });

        customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  _designation(comId) async {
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

  _taskStages(cmpId) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + taskStageUrl;
      Map req = {"page": "", "limit": "", "companyMasterID": cmpId, "searchQuery": ""};

      await Network.postRequest<taskStage.TaskStageModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => taskStage.TaskStageModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          taskStageList.clear();

          resp.data!.forEach((element) {
            taskStageList.add(element);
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
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Visibility(
          visible: _loading || companyList.isNotEmpty,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _company(),
                  _branch(),
                  _department(),
                  _designationDrop(),
                  widget.assignTask ? _taskStageDrop() : Container(),
                  _user(),
                  _getDateField(startDateController, "Select Start Date*"),
                  _getDateField(endDateController, "Select End Date*"),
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
                                  'startdate': DateFormat('yyyy-MM-dd').format(startDate),
                                  'enddate': DateFormat('yyyy-MM-dd').format(endDate),
                                  'userid': userIds,
                                  'taskstageId': _selectedTaskStage?.tasksStagesID,
                                  'companyId': _selectedCompany!.companyMasterID,
                                };

                                Navigator.pop(context, data);
                              }
                            } else {
                              Navigator.pop(context);
                              customToast(AppColors.connectError);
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
          ),
        ),
        Visibility(
          visible: _loading,
          child: loadingProgressbar(),
        ),
      ],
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
                _selectedBranch = null;
                _selectedDepartment = null;
                _selectedDesignation = null;
                _selectedTaskStage = null;
                _userController.clear();
                branchs.clear();
                userIds.clear();
              });
              await _BranchList(_selectedCompany?.companyMasterID);
              await _departmentLoad(_selectedCompany?.companyMasterID);
              await _designation(_selectedCompany?.companyMasterID);
              widget.assignTask ? await _taskStages(_selectedCompany?.companyMasterID) : null;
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
              _userController.clear();
              userIds.clear();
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
        child: DropdownSearch<te.Designation>(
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
          onChanged: (te.Designation? data) async {
            setState(() {
              _selectedDesignation = data;
            });
          },
          itemAsString: (te.Designation value) => "${value.designationName}",
          items: designationList.map<te.Designation>((var value) {
            return value;
          }).toList(),
        ),
      );

  Widget _taskStageDrop() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<taskStage.Data>(
          selectedItem: _selectedTaskStage,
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
              labelText: "Task Stage",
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
          onChanged: (taskStage.Data? data) async {
            setState(() {
              _selectedTaskStage = data;
            });
          },
          itemAsString: (taskStage.Data value) => "${value.taskStage}",
          items: taskStageList.map<taskStage.Data>((var value) {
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
        maxLines: 4,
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
            return "This field is required";
          } else {
            return null;
          }
        },
        label: "Select User *",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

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
              lastDate: widget.assignTask ? DateTime(2050) : DateTime.now(),
            ).then((value) {
              if (value != null) {
                if (hint == "Select Start Date*") {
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
            if (args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );
}
