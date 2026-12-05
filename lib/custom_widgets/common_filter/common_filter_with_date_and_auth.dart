import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/branch_filter/select_branch_screen.dart';
import 'package:hrms/custom_widgets/department_filter/department.dart';
import 'package:hrms/custom_widgets/designation_filter/designation_filter.dart';
import 'package:hrms/custom_widgets/division_filter/division_filter.dart';
import 'package:hrms/custom_widgets/user_filters/users_report_filter.dart';
import 'package:hrms/custom_widgets/working_area_filter/working_area_filter.dart';
import 'package:hrms/custom_widgets/working_location_filter/working_location_filter.dart';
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
import '../../models/gatepass_company_model.dart';
import 'package:hrms/models/menu/master/employee_master/emp_project/emp_project_list_model.dart';
import 'package:hrms/base/navigation_route_constants.dart';
import 'package:hrms/models/menu/org/auth/add_auth/auth_master_list_model.dart' as am;
import 'package:intl/intl.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

class CommonFilterWithDateAndAuth extends StatefulWidget {
  final bool showBranch;
  final bool showDepartment;
  final bool showDesignation;
  final bool showDivision;
  final bool showWorkingArea;
  final bool showWorkingLocation;
  final bool showProject;
  final bool showSkillCategory;
  final bool showSalaryType;
  final bool showEmploymentType;
  final bool isDateRequired;
  final bool allowFutureDates;
  final bool showStatus;
  final bool isStatusRequired;
  final bool isAdminStatus;
  final bool isAdvanceStatus;
  final String? statusLabel;
  final bool showPayrollFreq;
  final bool showDate;
  final bool showUser;
  final bool isUserRequired;
  final bool isBranchMultiple;
  final bool isDepartmentMultiple;
  final bool isDesignationMultiple;
  final bool isDivisionMultiple;
  final bool showSortFields;
  final bool isReportStatus;
  final bool showFromToMonth;
  final bool isFromToMonthRequired;
  final String? initialFromMonth;
  final String? initialToMonth;

  const CommonFilterWithDateAndAuth({
    super.key,
    this.showBranch = true,
    this.showPayrollFreq = false,
    this.showDepartment = true,
    this.showDesignation = true,
    this.showDivision = true,
    this.showWorkingArea = true,
    this.showWorkingLocation = true,
    this.showProject = true,
    this.showSkillCategory = true,
    this.showSalaryType = true,
    this.showEmploymentType = true,
    this.isDateRequired = true,
    this.allowFutureDates = true,
    this.showStatus = true,
    this.isStatusRequired = false,
    this.isAdminStatus = true,
    this.isAdvanceStatus = false,
    this.statusLabel,
    this.showDate = true,
    this.showUser = true,
    this.isUserRequired = false,
    this.isBranchMultiple = true,
    this.isDepartmentMultiple = true,
    this.isDesignationMultiple = true,
    this.isDivisionMultiple = true,
    this.showSortFields = false,
    this.isReportStatus = false,
    this.showFromToMonth = false,
    this.isFromToMonthRequired = false,
    this.initialFromMonth,
    this.initialToMonth,
  });

  @override
  State<CommonFilterWithDateAndAuth> createState() => _CommonFilterWithDateAndAuthState();
}

class _CommonFilterWithDateAndAuthState extends State<CommonFilterWithDateAndAuth> {
  bool _loading = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<am.Data> authMasterList = [];
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  List<CompanyBranchListModel> branchs = [];
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  TextEditingController fromMonthController = TextEditingController();
  TextEditingController toMonthController = TextEditingController();
  DateTime? fromMonthDate;
  DateTime? toMonthDate;
  var startDate, endDate;
  String? _selectedSortField = 'Employee Name';
  final List<String> _sortFieldOptions = ['Employee Code', 'Employee Name'];
  final Map<String, String> _sortFieldMap = {
    'Employee Code': 'EMPLOYEECODE',
    'Employee Name': 'EMPLOYEENAME',
  };

  Future<void> _loadAuthMasterData() async {
    String url = AppColors.baseURL + authMasterListUrl;
    Map req = {"page": "", "limit": ""};
    await Network().getAuthMasterList(url, jsonEncode(req)).then((resp) {
      if (resp.status == 200) {
        for (var element in resp.data!) {
          authMasterList.add(element);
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
      }
    }).catchError((e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> _loadCompany() async {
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
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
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
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _branchController = TextEditingController();
  final TextEditingController _workingLocationController = TextEditingController();
  List<int?> workingLocationIds = [];
  TextEditingController fromMonthYearController = TextEditingController();
  final TextEditingController _departmentController = TextEditingController();
  String? selectReportType;

  @override
  void dispose() {
    _userController.dispose();
    fromMonthYearController.dispose();
    _branchController.dispose();
    _departmentController.dispose();
    _workingLocationController.dispose();
    super.dispose();
  }

  Future<void> _loadProject() async {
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
    if (widget.initialFromMonth != null && widget.initialFromMonth!.length == 6) {
      try {
        int year = int.parse(widget.initialFromMonth!.substring(0, 4));
        int month = int.parse(widget.initialFromMonth!.substring(4, 6));
        fromMonthDate = DateTime(year, month);
        fromMonthController.text = DateFormat('MMMM, yyyy').format(fromMonthDate!);
      } catch (_) {}
    }
    if (widget.initialToMonth != null && widget.initialToMonth!.length == 6) {
      try {
        int year = int.parse(widget.initialToMonth!.substring(0, 4));
        int month = int.parse(widget.initialToMonth!.substring(4, 6));
        toMonthDate = DateTime(year, month);
        toMonthController.text = DateFormat('MMMM, yyyy').format(toMonthDate!);
      } catch (_) {}
    }
    if (widget.isAdvanceStatus) {
      statusList = [
        {"Pending": "0"},
        {"Approved": "1"},
        {"Rejected": "2"},
      ];
    } else if (widget.isReportStatus) {
      statusList = [
        {"PENDING": 2},
        {"APPROVED": 3},
        {"REJECTED": 4},
      ];
    } else if (widget.isAdminStatus) {
      statusList = [
        {"PENDING": 1},
        {"APPROVED": 3},
        {"REJECTED": 4},
      ];
    } else {
      statusList = [
        {"PENDING": 2},
        {"APPROVED": 1},
        {"REJECT": 0},
      ];
    }
    // Set default status to PENDING if status is required
    if (widget.isStatusRequired) {
      _selectedStatus = statusList[0]; // First item (PENDING)
    }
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
    return Stack(
      children: [
        Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _company(),
                      if (widget.showBranch) _branch(),
                      if (widget.showDepartment) _departMent(),
                      if (widget.showDesignation) _designationDrop(),
                      if (widget.showDivision) _division(),
                      if (widget.showWorkingArea) _workingArea(),
                      if (widget.showWorkingLocation) _workingLocation(),
                      if (widget.showProject) _projectWidget(),
                      if (widget.showSkillCategory) _skillWidget(),
                      if (widget.showSalaryType) _salaryTypeWidget(),
                      if (widget.showEmploymentType) _employmentTypeWidget(),
                      if (widget.showPayrollFreq) _payrollFreq(),
                      if (widget.showUser) _user(),
                      if (widget.showDate) _getDateField(startDateController, "From Date"),
                      if (widget.showDate) _getDateField(endDateController, "To Date"),
                      if (widget.showStatus) _status(),
                      if (widget.showFromToMonth) ..._fromToMonthWidgets(),
                      if (widget.showSortFields) _sortFieldsDropdown(),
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
                            'company': _selectedCompany!.companyMasterID.toString(),
                            'branches': branchIds,
                            'departments': departmentIds,
                            'designations': designationIds,
                            'divisions': divisionIds,
                            'workingAreas': workingAreaIds,
                            'workingLocations': workingLocationIds,
                            'projectID': _selectedProject?.projectID,
                            'skillCategory': _selectedSkill?.toLowerCase(),
                            'salaryType': _selectedSalary?.value,
                            'employmentTypes': _selectedEmploymentTypes.map((e) => e.value).toList(),
                            'user': userIds,
                            'startdate': startDate != null ? DateFormat('yyyy-MM-dd').format(startDate) : "",
                            'enddate': endDate != null ? DateFormat('yyyy-MM-dd').format(endDate) : "",
                            'status': _selectedStatus?.values.first,
                            'sortField': _selectedSortField != null ? _sortFieldMap[_selectedSortField] : "",
                            'fromMonth': fromMonthDate != null ? DateFormat('yyyyMM').format(fromMonthDate!) : null,
                            'toMonth': toMonthDate != null ? DateFormat('yyyyMM').format(toMonthDate!) : null,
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
        if (_loading)
          Positioned.fill(
            child: Center(
              child: const CircularProgressIndicator(),
            ),
          ),
      ],
    );
  }

  Widget _payrollFreq() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        enable: false,
        controller: TextEditingController(text: "Monthly"),
        label: "Payroll Frequency *",
      ),
    );
  }

  Widget _company() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyData>(
          validator: (CompanyData? value) {
            if (value == null) {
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
              _workingLocationController.clear();
              workingLocationIds.clear();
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
      padding: setTextFormPaddingStyle(context),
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
                    isMultiple: widget.isBranchMultiple,
                  ),
                ));
            if (data != null) {
              Branchs mydata = data as Branchs;
              branchIds = mydata.selectedIds;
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
      padding: setTextFormPaddingStyle(context),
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
                    isMultiple: widget.isDepartmentMultiple,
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

  final TextEditingController _designationController = TextEditingController();
  List<int?> designationIds = [];

  Widget _designationDrop() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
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
                    isMultiple: widget.isDesignationMultiple,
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

  final TextEditingController _divisionController = TextEditingController();
  List<int?> divisionIds = [];

  Widget _division() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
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
                    isMultiple: widget.isDivisionMultiple,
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

  final TextEditingController _workingAreaController = TextEditingController();
  List<int?> workingAreaIds = [];

  Widget _workingArea() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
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

  Widget _workingLocation() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _workingLocationController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WorkingMultipleSelect(
                    comId: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              WorkingLocationFilter mydata = data as WorkingLocationFilter;
              workingLocationIds = mydata.selectedIds;
              _workingLocationController.text = mydata.selectedData.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
            }
          }
        },
        label: "Select Working Location",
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
                  builder: (context) => UserReportFilterScreen(
                    cmpId: _selectedCompany!.companyMasterID.toString(),
                    branchIds: branchIds,
                    departmentIds: departmentIds,
                    designationIds: designationIds,
                    divisionIds: divisionIds,
                    workingAreaIds: workingAreaIds,
                    workingLocationIds: workingLocationIds,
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
        label: widget.isUserRequired ? "Select User *" : "Select User",
        validator: widget.isUserRequired
            ? (args) {
                if (args.toString().isEmpty) {
                  return "This field is required";
                } else {
                  return null;
                }
              }
            : null,
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _projectWidget() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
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
          padding: setTextFormPaddingStyle(context),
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
            itemAsString: (String? value) => "$value",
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
          padding: setTextFormPaddingStyle(context),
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

  Widget _employmentTypeWidget() => Padding(
        padding: setTextFormPaddingStyle(context),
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
      );

  Map? _selectedStatus;
  List<Map> statusList = [];

  Widget _status() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
          child: DropdownSearch<Map>(
            validator: widget.isStatusRequired
                ? (Map? value) {
                    if (value == null) {
                      return 'This field is required';
                    } else {
                      return null;
                    }
                  }
                : null,
            selectedItem: _selectedStatus,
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
                labelText: widget.statusLabel ?? (widget.isStatusRequired ? "Authorization Status *" : "Authorization Status"),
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
            itemAsString: (Map? value) => "${value?.keys.first}",
            items: statusList,
            onChanged: (Map? data) async {
              setState(() {
                _selectedStatus = data!;
              });
            },
          ),
        ),
      );

  Padding _getDateField(TextEditingController controller, String hint) => Padding(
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
              lastDate: widget.allowFutureDates ? DateTime(2050) : DateTime.now(),
            ).then((value) {
              if (value != null) {
                if (hint == "From Date") {
                  startDate = value;
                } else {
                  endDate = value;
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                // Validate date range
                if (startDateController.text.trim().isNotEmpty && endDateController.text.trim().isNotEmpty) {
                  DateTime sDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime eDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);
                  if (eDate.isBefore(sDate)) {
                    customToast("End date cannot be before the start date");
                    setState(() {
                      controller.text = "";
                      if (hint == "From Date") {
                        startDate = null;
                      } else {
                        endDate = null;
                      }
                    });
                    return;
                  }
                }
              }
            });
          },
          hint: widget.isDateRequired ? "$hint *" : hint,
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: widget.isDateRequired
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

  Widget _sortFieldsDropdown() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: DropdownSearch<String>(
        selectedItem: _selectedSortField,
        popupProps: const PopupProps.menu(
          showSearchBox: true,
        ),
        items: _sortFieldOptions,
        onChanged: (String? data) {
          setState(() {
            _selectedSortField = data;
          });
        },
        dropdownDecoratorProps: DropDownDecoratorProps(
          baseStyle: setTitleStyle(context),
          dropdownSearchDecoration: InputDecoration(
            labelText: "Select Sort Fields",
            labelStyle: setTitleStyle(context),
            errorStyle: setErrorTextStyle(context),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            isDense: true,
          ),
        ),
      ),
    );
  }

  List<Widget> _fromToMonthWidgets() {
    return [
      Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: fromMonthController,
          label: widget.isFromToMonthRequired ? "From Month *" : "From Month",
          hint: "---------, ----",
          readOnly: true,
          onTap: () => _fromMonthYearPicker(context),
          isCloseButton: fromMonthController.text.isNotEmpty,
          onClosePressed: () {
            setState(() {
              fromMonthController.clear();
              fromMonthDate = null;
            });
          },
          validator: widget.isFromToMonthRequired
              ? (value) {
                  if (value == null || value.toString().isEmpty) {
                    return "This field is required";
                  }
                  return null;
                }
              : null,
        ),
      ),
      Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: toMonthController,
          label: widget.isFromToMonthRequired ? "To Month *" : "To Month",
          hint: "---------, ----",
          readOnly: true,
          onTap: () => _toMonthYearPicker(context),
          isCloseButton: toMonthController.text.isNotEmpty,
          onClosePressed: () {
            setState(() {
              toMonthController.clear();
              toMonthDate = null;
            });
          },
          validator: widget.isFromToMonthRequired
              ? (value) {
                  if (value == null || value.toString().isEmpty) {
                    return "This field is required";
                  }
                  return null;
                }
              : null,
        ),
      ),
    ];
  }

  Future<void> _fromMonthYearPicker(BuildContext context) async {
    final selectedDate = await showMonthPicker(
      context: context,
      monthPickerDialogSettings: MonthPickerDialogSettings(
        headerSettings: const PickerHeaderSettings(
          headerCurrentPageTextStyle: TextStyle(color: Colors.white),
          headerSelectedIntervalTextStyle: TextStyle(color: Colors.white),
        ),
        dateButtonsSettings: PickerDateButtonsSettings(
          unselectedMonthsTextColor: Colors.black,
          selectedMonthBackgroundColor: AppColors.primaryColor,
        ),
      ),
      initialDate: fromMonthDate ?? DateTime.now(),
      firstDate: DateTime(2018),
      lastDate: widget.allowFutureDates ? DateTime(2050) : DateTime.now(),
    );
    if (selectedDate != null) {
      if (toMonthDate != null && selectedDate.isAfter(toMonthDate!)) {
        customToast("To month cannot be less than From month");
        toMonthController.clear();
        toMonthDate = null;
      }
      setState(() {
        fromMonthDate = selectedDate;
        fromMonthController.text = DateFormat('MMMM, yyyy').format(selectedDate);
      });
    }
  }

  Future<void> _toMonthYearPicker(BuildContext context) async {
    final selectedDate = await showMonthPicker(
      context: context,
      monthPickerDialogSettings: MonthPickerDialogSettings(
        headerSettings: const PickerHeaderSettings(
          headerCurrentPageTextStyle: TextStyle(color: Colors.white),
          headerSelectedIntervalTextStyle: TextStyle(color: Colors.white),
        ),
        dateButtonsSettings: PickerDateButtonsSettings(
          unselectedMonthsTextColor: Colors.black,
          selectedMonthBackgroundColor: AppColors.primaryColor,
        ),
      ),
      initialDate: toMonthDate ?? (fromMonthDate ?? DateTime.now()),
      firstDate: DateTime(2018),
      lastDate: widget.allowFutureDates ? DateTime(2050) : DateTime.now(),
    );
    if (selectedDate != null) {
      if (fromMonthDate != null && selectedDate.isBefore(fromMonthDate!)) {
        customToast("To month cannot be less than From month");
        toMonthController.clear();
        toMonthDate = null;
      } else {
        setState(() {
          toMonthDate = selectedDate;
          toMonthController.text = DateFormat('MMMM, yyyy').format(selectedDate);
        });
      }
    }
  }
}
