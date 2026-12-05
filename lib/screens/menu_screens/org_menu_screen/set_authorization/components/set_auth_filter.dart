import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/branch_filter/select_branch_screen.dart';
import 'package:hrms/custom_widgets/designation_filter/designation_filter.dart';
import 'package:hrms/custom_widgets/division_filter/division_filter.dart';
import 'package:hrms/custom_widgets/user_filters/users_report_filter.dart';
import 'package:hrms/custom_widgets/working_area_filter/working_area_filter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import '../../../../../custom_widgets/department_filter/department.dart';
import '../../../../../models/gatepass_company_model.dart';
import 'package:hrms/models/menu/master/employee_master/emp_project/emp_project_list_model.dart';
import 'package:hrms/base/navigation_route_constants.dart';
import 'package:hrms/models/menu/org/auth/add_auth/auth_master_list_model.dart' as am;

class SetAuthFilter extends StatefulWidget {
  const SetAuthFilter({super.key});

  @override
  State<SetAuthFilter> createState() => _SetAuthFilterState();
}

class _SetAuthFilterState extends State<SetAuthFilter> {
  bool _loading = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  am.Data? _selectedAuthMaster;
  List<am.Data> authMasterList = [];
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  List<CompanyBranchListModel> branchs = [];

  _loadAuthMasterData() async {
    String url = AppColors.baseURL + authMasterListUrl;
    Map req = {"page": "", "limit": ""};
    await Network().getAuthMasterList(url, jsonEncode(req)).then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((element) {
          authMasterList.add(element);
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
      if (mounted)
        setState(() {
          _loading = false;
        });
    });
  }

  _loadCompany() async {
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
          if (companyId.toString() == element.companyMasterID.toString()) {
            _selectedCompany = element;
          }
          companyList.add(element);
        });
        if (_selectedCompany != null) {
          await _loadProject();
        }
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
  }

  List<String> policyList = ['Skilled', 'SemiSkilled', 'UnSkilled'];
  String? _selectedSkill;
  WorkerType? _selectedSalary;
  List<EmploymentType> _selectedEmploymentTypes = [];

  Data? _selectedProject;

  List<Data> projectList = [];
  List<CompanyBranchListModel> branches = [];
  List<int?> userIds = [];
  List<int?> branchIds = [];
  List<int?> departmentIds = [];
  TextEditingController _userController = TextEditingController();
  TextEditingController _branchController = TextEditingController();
  TextEditingController FromMonthYearController = TextEditingController();
  TextEditingController _departmentController = TextEditingController();
  String? selectReportType;

  @override
  void dispose() {
    _userController.dispose();
    FromMonthYearController.dispose();
    _branchController.dispose();
    _departmentController.dispose();
    super.dispose();
  }

  _loadProject() async {
    String url = "${AppColors.baseURL}project/v1/listProjects";
    Map req = {
      "status": 1,
      "companyMasterID": _selectedCompany!.companyMasterID,
    };
    await Network.postRequest<EmpProjectListModel>(
      url: url,
      fromJson: (json) => EmpProjectListModel.fromJson(json),
      body: jsonEncode(req),
    ).then((resp) async {
      if (resp.status == 200) {
        projectList.clear();
        resp.data?.forEach((element) {
          projectList.add(element);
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
        customToast(e.toString());
      }
    });
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      var result = await checkConnectivity();
      if (result) {
        await _loadCompany();
        await _loadAuthMasterData();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Column(
                        children: [
                          _company(),
                          _branch(),
                          _departMent(),
                          _designationDrop(),
                          _division(),
                          _workingArea(),
                          _projectWidget(),
                          _skillWidget(),
                          _salaryTypeWidget(),
                          _employmentTypeWidget(),
                          _user(),
                          _authMaster(),
                        ],
                      ),
                      if (_loading) const Center(child: CircularProgressIndicator()),
                    ],
                  ),
                ],
              ),
            ),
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
                      final data = {
                        'company': _selectedCompany!.companyMasterID,
                        'user': userIds,
                        'authId': _selectedAuthMaster?.authorizationMasterID ?? "",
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

  Widget _company() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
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
              branchIds.clear();
              departmentIds.clear();
              userIds.clear();
              _userController.clear();
              _branchController.clear();
              _departmentController.clear();
              designationIds.clear();
              _designationController.clear();
              _divisionController.clear();
              divisionIds.clear();
              _workingAreaController.clear();
              workingAreaIds.clear();
              _selectedProject = null;
              projectList.clear();
              _selectedSkill = null;
              _selectedSalary = null;
              _selectedEmploymentTypes.clear();
            });
            _loadProject();
          },
        ),
      );

  // branch
  Widget _branch() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: KFormField(
        controller: _branchController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Branches(
                    cmpid: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              Branchs mydata = data as Branchs;
              branchIds = mydata.selectedIds;
              print(branchIds);
              _branchController.text = mydata.selectedBranch.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
            }
          } else {
            var data = await Navigator.pushNamed(context, FilterUserRoute,
                arguments: Branchs(branchIds, _branchController.text.split("\n")));
            if (data != null) {
              Branchs mydata = data as Branchs;
              branchIds = mydata.selectedIds;
              print(branchIds);
              _branchController.text = mydata.selectedBranch.join("\n");
            }
          }
        },
        label: "Select Branch",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  // Department filter
  Widget _departMent() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: KFormField(
        controller: _departmentController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DepartmentSelectScreen(
                    cmpid: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              departments mydata = data as departments;
              departmentIds = mydata.selectedIds;
              _departmentController.text = mydata.selectedDepartment.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
            }
          } else {
            var data = await Navigator.pushNamed(context, FilterUserRoute,
                arguments: departments(departmentIds, _departmentController.text.split("\n")));
            if (data != null) {
              departments mydata = data as departments;
              departmentIds = mydata.selectedIds;
              _departmentController.text = mydata.selectedDepartment.join("\n");
            }
          }
        },
        label: "Select Department",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  TextEditingController _designationController = TextEditingController();
  List<int?> designationIds = [];

  Widget _designationDrop() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: KFormField(
        controller: _designationController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MultipleDesignationFilter(
                    cmpid: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              multipleDesignations mydata = data as multipleDesignations;
              designationIds = mydata.selectedIds;
              _designationController.text = mydata.selectedDesignation.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
            }
          }
        },
        label: "Select Designation",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  TextEditingController _divisionController = TextEditingController();
  List<int?> divisionIds = [];

  Widget _division() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: KFormField(
        controller: _divisionController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MultipleDivisionFilter(
                    cmpId: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              multipleDivision mydata = data as multipleDivision;
              divisionIds = mydata.selectedIds;
              _divisionController.text = mydata.selectedDivision.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
            }
          }
        },
        label: "Select Division",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  TextEditingController _workingAreaController = TextEditingController();
  List<int?> workingAreaIds = [];

  Widget _workingArea() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
      child: KFormField(
        controller: _workingAreaController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MultipleWorkingAreaFilter(
                    cmpId: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              multipleWorkingArea mydata = data as multipleWorkingArea;
              workingAreaIds = mydata.selectedIds;
              _workingAreaController.text = mydata.selectedWorkingArea.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
            }
          }
        },
        label: "Select Working Area",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  // user filter
  Widget _user() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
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
                  builder: (context) => UserReportFilterScreen(
                    cmpId: _selectedCompany!.companyMasterID.toString(),
                    branchIds: branchIds,
                    departmentIds: departmentIds,
                    designationIds: designationIds,
                    divisionIds: divisionIds,
                    workingAreaIds: workingAreaIds,
                    skillCategory: _selectedSkill?.toLowerCase(),
                    salarytype: _selectedSalary?.value,
                    projectID: _selectedProject?.projectID,
                    employmentTypeIds: _selectedEmploymentTypes.map((e) => e.value).toList(),
                  ),
                ));
            if (data != null) {
              AttendanceUsers mydata = data as AttendanceUsers;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
            }
          }
        },
        label: "Select User *",
        validator: (args) {
          if (args.toString().isEmpty) {
            return "This field is required";
          } else {
            return null;
          }
        },
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _projectWidget() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: DropdownSearch<Data>(
            selectedItem: _selectedProject,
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
                labelText: "Select Project",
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
            itemAsString: (Data? value) => "${value?.projectName}",
            items: projectList,
            onChanged: (Data? data) async {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedProject = data;
              });
            },
          ),
        ),
      );

  Widget _skillWidget() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: DropdownSearch<String>(
            selectedItem: _selectedSkill,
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
                labelText: "Select Skill Category",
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
            itemAsString: (String? value) => "${value}",
            items: policyList,
            onChanged: (String? data) async {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedSkill = data;
              });
            },
          ),
        ),
      );

  Widget _salaryTypeWidget() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: DropdownSearch<WorkerType>(
            selectedItem: _selectedSalary,
            items: listWorkerTypes,
            popupProps: PopupProps.menu(
              showSearchBox: true,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height / 3,
              ),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: MediaQuery.of(context).size.width / 15,
            ),
            dropdownDecoratorProps: DropDownDecoratorProps(
              baseStyle: setTitleStyle(context),
              dropdownSearchDecoration: InputDecoration(
                labelText: "Select Type of Worker",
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
            itemAsString: (WorkerType? value) => value?.name ?? "",
            onChanged: (WorkerType? data) {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedSalary = data;
              });
            },
          ),
        ),
      );

  Widget _employmentTypeWidget() => Visibility(
          child: Padding(
        padding: const EdgeInsets.all(10),
        child: DropdownSearch<EmploymentType>.multiSelection(
          items: employmentTypeList,
          selectedItems: _selectedEmploymentTypes,
          itemAsString: (EmploymentType item) => item.key,
          dropdownBuilder: (context, selectedItems) {
            if (selectedItems.isEmpty) {
              return Text(
                "Select Employment Type",
                style: setTitleStyle(context).copyWith(color: Colors.black54),
              );
            }

            return Wrap(
              spacing: 6,
              children: selectedItems.map((item) {
                return Chip(
                  backgroundColor: Colors.grey.shade300,
                  visualDensity: VisualDensity.compact,
                  deleteIconColor: Colors.grey,
                  label: Text(item.key),
                  onDeleted: () {
                    setState(() {
                      _selectedEmploymentTypes = _selectedEmploymentTypes.where((e) => e != item).toList();
                    });
                  },
                );
              }).toList(),
            );
          },
          popupProps: PopupPropsMultiSelection.menu(
            itemBuilder: (context, item, isSelected) {
              return ListTile(
                dense: true,
                visualDensity: VisualDensity.compact,
                title: Text(item.key),
                trailing: isSelected ? const Icon(Icons.check, size: 18) : null,
              );
            },
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTeamTextStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Employment Type",
              labelStyle: setTitleStyle(context),
              filled: true,
              fillColor: Colors.white,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          onChanged: (value) {
            setState(() {
              userIds.clear();
              _userController.clear();
              _selectedEmploymentTypes = value;
            });
          },
        ),
      ));

  Widget _authMaster() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: DropdownSearch<am.Data>(
            selectedItem: _selectedAuthMaster,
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
                labelText: "Select Authorization",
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
            //   if (args == null || _selectedAuthMaster == "") {
            //     return 'This field is required';
            //   } else {
            //     return null;
            //   }
            // },
            onChanged: (am.Data? val) async {
              setState(() {
                _selectedAuthMaster = val;
                print("Criteria id : ${_selectedAuthMaster}");
              });
            },
            itemAsString: (am.Data value) => "${value.authorizationMasterName}",
            items: authMasterList.map<am.Data>((var value) {
              return value;
            }).toList(),
          ),
        ),
      );
}
