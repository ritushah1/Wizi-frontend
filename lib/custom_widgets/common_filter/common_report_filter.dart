import 'dart:convert';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/department_filter/department.dart';
import 'package:intl/intl.dart';
import 'package:dropdown_search/dropdown_search.dart';

import 'package:month_picker_dialog/month_picker_dialog.dart';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/custom_widgets/branch_filter/select_branch_screen.dart';
import 'package:hrms/custom_widgets/common_filter/employment_type_multi_select.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/designation_filter/designation_filter.dart';
import 'package:hrms/custom_widgets/division_filter/division_filter.dart';
import 'package:hrms/custom_widgets/project_filter/project_filter.dart';
import 'package:hrms/custom_widgets/user_filters/filter_user_screen.dart';
import 'package:hrms/custom_widgets/working_area_filter/working_area_filter.dart';
import 'package:hrms/custom_widgets/working_location_filter/working_location_filter.dart';

import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/models/menu/master/employee_master/emp_project/emp_project_list_model.dart' as proj;

import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import 'package:shared_preferences/shared_preferences.dart';

class ReportFilterData {
  final CompanyData? company;
  final List<int?> branchIds;
  final List<int?> departmentIds;
  final List<int?> designationIds;
  final List<int?> divisionIds;
  final List<int?> workingAreaIds;
  final List<int?> workingLocationIds;
  final proj.Data? project;
  final List<String?> projectIds;
  final String? skillCategory;
  final String? salaryType;
  final List<String> employmentTypeIds;
  final List<int?> userIds;
  final String? startDate;
  final String? endDate;
  final String? yearMonth;
  final String? fromMonth;
  final String? toMonth;
  final String? sortField;
  final dynamic userStatus;

  ReportFilterData({
    this.company,
    this.branchIds = const [],
    this.departmentIds = const [],
    this.designationIds = const [],
    this.divisionIds = const [],
    this.workingAreaIds = const [],
    this.workingLocationIds = const [],
    this.project,
    this.projectIds = const [],
    this.skillCategory,
    this.salaryType,
    this.employmentTypeIds = const [],
    this.userIds = const [],
    this.startDate,
    this.endDate,
    this.yearMonth,
    this.fromMonth,
    this.toMonth,
    this.sortField,
    this.userStatus,
  });
}

typedef FilterActionBuilder = Widget Function(
  BuildContext context,
  ReportFilterData filterData,
  bool Function() validateForm,
);

class CommonReportFilter extends StatefulWidget {
  final String title;
  final FilterActionBuilder actionBuilder;
  final bool showDateFilter;
  final bool isDateRequired;
  final bool isUserRequired;
  final bool isUserMultiple;
  final bool showWorkingLocation;
  final bool showBranch;
  final bool isBranchRequired;
  final bool showDepartment;
  final bool showDesignation;
  final bool showDivision;
  final bool showWorkingArea;
  final bool showUser;
  final bool showProject;
  final bool isProjectMultiple;
  final bool showSkillCategory;
  final bool showSalaryType;
  final bool showEmploymentType;
  final bool showYearMonth;
  final bool isYearMonthRequired;
  final bool showFromToMonth;
  final bool isFromToMonthRequired;
  final bool showIsUserActive;
  final bool showSortFields;
  final List<Widget>? customFilters;
  final ValueChanged<CompanyData?>? onCompanyChanged;
  final bool allowFutureDates;
  final bool isUserStatusMultiple;

  const CommonReportFilter({
    super.key,
    required this.title,
    required this.actionBuilder,
    this.showDateFilter = false,
    this.isDateRequired = true,
    this.isUserRequired = true,
    this.isUserMultiple = true,
    this.showWorkingLocation = true,
    this.showBranch = true,
    this.isBranchRequired = false,
    this.showDepartment = true,
    this.showDesignation = true,
    this.showDivision = true,
    this.showWorkingArea = true,
    this.showUser = true,
    this.showProject = true,
    this.isProjectMultiple = false,
    this.showSkillCategory = true,
    this.showSalaryType = true,
    this.showEmploymentType = true,
    this.showYearMonth = false,
    this.isYearMonthRequired = true,
    this.showFromToMonth = false,
    this.isFromToMonthRequired = true,
    this.showIsUserActive = false,
    this.showSortFields = false,
    this.customFilters,
    this.onCompanyChanged,
    this.allowFutureDates = true,
    this.isUserStatusMultiple = false,
  });

  @override
  State<CommonReportFilter> createState() => _CommonReportFilterState();
}

class _CommonReportFilterState extends State<CommonReportFilter> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = false;
  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;
  List<int?> userIds = [];
  List<int?> branchIds = [];
  TextEditingController _userController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  var startDate, endDate;
  List<int?> departmentIds = [];
  final TextEditingController _departmentController = TextEditingController();
  List<int?> designationIds = [];
  final TextEditingController _designationController = TextEditingController();
  List<int?> divisionIds = [];
  final TextEditingController _divisionController = TextEditingController();
  List<int?> workingAreaIds = [];
  final TextEditingController _workingAreaController = TextEditingController();
  List<int?> workingLocationIds = [];
  final TextEditingController _workingLocationController = TextEditingController();

  List<proj.Data> projectList = [];
  proj.Data? _selectedProject;
  List<String?> selectedProjectIds = [];
  final TextEditingController _projectController = TextEditingController();

  List<String> policyList = ['Skilled', 'SemiSkilled', 'UnSkilled'];
  String? _selectedSkill;
  WorkerType? _selectedSalary;
  final TextEditingController _employmentTypeController = TextEditingController();
  List<String> _selectedEmploymentType = [];

  final TextEditingController _branchController = TextEditingController();
  final TextEditingController _yearMonthController = TextEditingController();
  final TextEditingController _fromMonthController = TextEditingController();
  final TextEditingController _toMonthController = TextEditingController();
  DateTime? fromSelected;
  DateTime? toSelected;
  List<String> userStatusList = ['Active', "Deactive"];
  String? _selectedUserStatus = "Active";
  List<String> _selectedUserStatuses = ["Active"];
  String? _selectedSortField = "Employee Name"; // Default value
  final List<String> _sortFieldOptions = ['Employee Code', 'Employee Name'];
  final Map<String, String> _sortFieldMap = {
    'Employee Code': 'EMPLOYEECODE',
    'Employee Name': 'EMPLOYEENAME',
  };

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      await _loadData();
    });
  }

  @override
  void dispose() {
    _userController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    _departmentController.dispose();
    _designationController.dispose();
    _divisionController.dispose();
    _workingAreaController.dispose();
    _workingLocationController.dispose();
    _employmentTypeController.dispose();
    _branchController.dispose();
    _yearMonthController.dispose();
    _fromMonthController.dispose();
    _toMonthController.dispose();
    _projectController.dispose();
    super.dispose();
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

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();

          resp.data?.forEach((element) {
            if (companyId.toString() == element.companyMasterID.toString()) {
              _selectedCompany = element;
            }
            companyList.add(element);
          });

          if (_selectedCompany != null) {
            _loadProject();
            if (widget.onCompanyChanged != null) {
              widget.onCompanyChanged!(_selectedCompany);
            }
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

  _loadProject() async {
    String url = "${AppColors.baseURL}project/v1/listProjects";
    Map req = {
      "status": 1,
      "companyMasterID": _selectedCompany?.companyMasterID,
    };
    await Network.postRequest<proj.EmpProjectListModel>(
      url: url,
      fromJson: (json) => proj.EmpProjectListModel.fromJson(json),
      body: jsonEncode(req),
    ).then((resp) async {
      if (resp.status == 200) {
        projectList.clear();
        resp.data?.forEach((element) {
          projectList.add(element);
        });
        setState(() {});
      }
    }).catchError((e) {
      debugPrint(e.toString());
    });
  }

  bool _validateForm() {
    return _formKey.currentState?.validate() ?? false;
  }

  ReportFilterData _getFilterData() {
    return ReportFilterData(
      company: _selectedCompany,
      branchIds: branchIds,
      departmentIds: departmentIds,
      designationIds: designationIds,
      divisionIds: divisionIds,
      workingAreaIds: workingAreaIds,
      workingLocationIds: workingLocationIds,
      project: _selectedProject,
      projectIds: selectedProjectIds,
      skillCategory: _selectedSkill,
      salaryType: _selectedSalary?.value,
      employmentTypeIds: _selectedEmploymentType,
      userIds: userIds,
      startDate: startDateController.text.isNotEmpty ? convertDDtoYYYY(startDateController.text) : null,
      endDate: endDateController.text.isNotEmpty ? convertDDtoYYYY(endDateController.text) : null,
      yearMonth: _yearMonthController.text.isNotEmpty ? _yearMonthController.text.replaceAll("-", "") : null,
      fromMonth: _fromMonthController.text.isNotEmpty ? _fromMonthController.text : null,
      toMonth: _toMonthController.text.isNotEmpty ? _toMonthController.text : null,
      sortField: _selectedSortField != null ? _sortFieldMap[_selectedSortField] : null,
      userStatus: widget.isUserStatusMultiple ? _selectedUserStatuses : _selectedUserStatus,
    );
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Visibility(
              visible: companyList.isNotEmpty,
              child: companyList.isNotEmpty
                  ? Form(
                      key: _formKey,
                      child: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Material(
                          borderRadius: BorderRadius.circular(10),
                          elevation: 3,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Column(
                              children: [
                                _company(),
                                if (widget.showBranch) _branch(),
                                if (widget.showDepartment) _department(),
                                if (widget.showDesignation) _designationDrop(),
                                if (widget.showDivision) _division(),
                                if (widget.showWorkingArea) _workingArea(),
                                if (widget.showWorkingLocation) _workingLocation(),
                                if (widget.showProject) _projectWidget(),
                                if (widget.showSkillCategory) _skillWidget(),
                                if (widget.showSalaryType) _salaryWidget(),
                                if (widget.showEmploymentType) _employmentType(),
                                if (widget.showIsUserActive) _userStatusWidget(),
                                if (widget.showUser) _user(),
                                if (widget.showSortFields && userIds.isNotEmpty) _sortFieldsDropdown(),
                                if (widget.showYearMonth) _yearMonth(),
                                if (widget.showFromToMonth) ..._fromToMonthFields(),
                                if (widget.showDateFilter) ..._dateFields(),
                                if (widget.customFilters != null) ...widget.customFilters!,
                                SizedBox(
                                  height: height * 0.01,
                                ),
                                widget.actionBuilder(context, _getFilterData(), _validateForm),
                                SizedBox(
                                  height: height * 0.01,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    )
                  : const Center(
                      child: CircularProgressIndicator(),
                    ),
            ),
          ),
          if (_loading)
            const SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
        ],
      ),
    );
  }

  Widget _company() => Padding(
        padding: const EdgeInsets.all(10),
        child: KDropdown<CompanyData>(
          validator: (CompanyData? value) {
            if (value == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          selectedItem: _selectedCompany,
          label: "Select Company *",
          itemAsString: (CompanyData? value) => "${value?.companyName}",
          items: companyList,
          onChanged: (CompanyData? data) async {
            setState(() {
              _selectedCompany = data;
              userIds.clear();
              _userController.clear();
              branchIds.clear();
              _branchController.clear();
              departmentIds.clear();
              _departmentController.clear();
              designationIds.clear();
              _designationController.clear();
              divisionIds.clear();
              _divisionController.clear();
              workingAreaIds.clear();
              _workingAreaController.clear();
              workingLocationIds.clear();
              _workingLocationController.clear();
              _selectedProject = null;
              selectedProjectIds.clear();
              _projectController.clear();
              _selectedSkill = null;
              _selectedSalary = null;
              _selectedEmploymentType.clear();
              _employmentTypeController.clear();
            });
            await _loadProject();
            if (widget.onCompanyChanged != null) {
              widget.onCompanyChanged!(data);
            }
          },
        ),
      );

  Widget _branch() {
    return Padding(
      padding: const EdgeInsets.all(10),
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
                    cmpid: _selectedCompany?.companyMasterID.toString(),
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
          }
        },
        label: widget.isBranchRequired ? "Select Branch *" : "Select Branch",
        validator: widget.isBranchRequired
            ? (var args) {
                if (args == "" || branchIds.isEmpty) {
                  return 'This field is required';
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

  Widget _department() {
    return Padding(
      padding: const EdgeInsets.all(10),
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
                    cmpid: _selectedCompany?.companyMasterID.toString(),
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

  Widget _designationDrop() {
    return Padding(
      padding: const EdgeInsets.all(10),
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
                    cmpid: _selectedCompany?.companyMasterID.toString(),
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

  Widget _division() {
    return Padding(
      padding: const EdgeInsets.all(10),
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
                    cmpId: _selectedCompany?.companyMasterID.toString(),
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

  Widget _workingArea() {
    return Padding(
      padding: const EdgeInsets.all(10),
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
                    cmpId: _selectedCompany?.companyMasterID.toString(),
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
      padding: const EdgeInsets.all(10),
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
                    comId: _selectedCompany?.companyMasterID.toString(),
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

  Widget _projectWidget() {
    if (widget.isProjectMultiple) {
      // Multiple project selection
      return Padding(
        padding: const EdgeInsets.all(10),
        child: KFormField(
          controller: _projectController,
          readOnly: true,
          maxLines: 4,
          onTap: () async {
            if (_selectedCompany == null) {
              customToast("Please Select Your Company !");
            } else {
              var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MultipleProjectFilter(
                    cmpId: _selectedCompany?.companyMasterID.toString(),
                    projectList: projectList,
                  ),
                ),
              );
              if (data != null) {
                MultipleProjectData mydata = data as MultipleProjectData;
                selectedProjectIds = mydata.selectedIds;
                _projectController.text = mydata.selectedProjects.join("\n");
                userIds.clear();
                _userController.clear();
                setState(() {});
              }
            }
          },
          label: "Select Project",
          suffix: Icon(
            Icons.arrow_forward_ios,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
        ),
      );
    } else {
      // Single project selection
      return Visibility(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: KDropdown<proj.Data>(
            selectedItem: _selectedProject,
            label: "Select Project",
            itemAsString: (proj.Data? value) => "${value?.projectName}",
            items: projectList,
            onChanged: (proj.Data? data) async {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedProject = data;
              });
            },
          ),
        ),
      );
    }
  }

  Widget _skillWidget() => Visibility(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: KDropdown<String>(
            selectedItem: _selectedSkill,
            label: "Select Skill Category",
            items: policyList,
            onChanged: (String? data) async {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedSkill = data;
              });
            },
            itemAsString: (String? value) => "${value}",
          ),
        ),
      );

  Widget _salaryWidget() => Visibility(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: KDropdown<WorkerType>(
            selectedItem: _selectedSalary,
            label: "Select Type of Worker",
            items: listWorkerTypes,
            onChanged: (WorkerType? data) async {
              setState(() {
                userIds.clear();
                _userController.clear();
                _selectedSalary = data;
              });
            },
            itemAsString: (WorkerType? value) => value?.name ?? "",
          ),
        ),
      );

  Widget _employmentType() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: KFormField(
        controller: _employmentTypeController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (_selectedCompany == null) {
            customToast("Please Select Your Company !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const EmploymentTypeSelectionScreen(),
                ));
            if (data != null) {
              SelectedEmploymentType mydata = data as SelectedEmploymentType;
              _selectedEmploymentType = mydata.selectedData;
              _employmentTypeController.text = _selectedEmploymentType.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
            }
          }
        },
        label: "Select Employment Type",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _userStatusWidget() => Visibility(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: widget.isUserStatusMultiple
              ? DropdownSearch<String>.multiSelection(
                  items: userStatusList,
                  selectedItems: _selectedUserStatuses,
                  dropdownBuilder: (context, selectedItems) {
                    if (selectedItems.isEmpty) {
                      return const Text("Select User Status");
                    }
                    return Wrap(
                      spacing: 6,
                      children: selectedItems.map((item) {
                        return Chip(
                          backgroundColor: Colors.grey.shade300,
                          visualDensity: VisualDensity.compact,
                          deleteIconColor: Colors.grey,
                          label: Text(item),
                          onDeleted: () {
                            setState(() {
                              _selectedUserStatuses.remove(item);
                              userIds.clear();
                              _userController.clear();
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
                        title: Text(item),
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
                      labelText: "Select User Status *",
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
                      _selectedUserStatuses = value;
                    });
                  },
                )
              : KDropdown<String>(
                  selectedItem: _selectedUserStatus,
                  label: "Select User Status *",
                  itemAsString: (String? value) => "${value}",
                  items: userStatusList,
                  validator: (value) {
                    if (value == "" || value == null) {
                      return "This field is required";
                    } else {
                      return null;
                    }
                  },
                  onChanged: (String? data) async {
                    setState(() {
                      userIds.clear();
                      _userController.clear();
                      _selectedUserStatus = data;
                    });
                  },
                ),
        ),
      );

  // user filter
  Widget _user() {
    return Padding(
      padding: const EdgeInsets.all(10),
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
                    branchIds: branchIds,
                    departmentIds: departmentIds,
                    designationIds: designationIds,
                    divisionIds: divisionIds,
                    workingAreaIds: workingAreaIds,
                    skillCategory: _selectedSkill?.toLowerCase(),
                    salarytype: _selectedSalary?.value,
                    projectID: _selectedProject?.projectID,
                    employmentTypeIds: _selectedEmploymentType,
                    workingLocationIds: workingLocationIds,
                    isMultiple: widget.isUserMultiple,
                    userStatus: widget.showIsUserActive
                        ? (widget.isUserStatusMultiple ? _selectedUserStatuses : _selectedUserStatus)
                        : null,
                  ),
                ));
            if (data != null) {
              FilterUserData mydata = data as FilterUserData;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
              setState(() {});
            }
          }
        },
        label: widget.isUserRequired ? "Select User *" : "Select User",
        validator: widget.isUserRequired
            ? (var args) {
                if (args == "" || userIds.isEmpty) {
                  return 'This field is required';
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

  List<Widget> _dateFields() {
    return [
      _getDateField(startDateController, "Start Date${widget.isDateRequired ? ' *' : ''}"),
      _getDateField(endDateController, "To Date${widget.isDateRequired ? ' *' : ''}"),
    ];
  }

  Widget _getDateField(TextEditingController controller, String hint) => Padding(
        padding: const EdgeInsets.all(10),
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
                if (hint.startsWith("Start")) {
                  startDate = value;
                } else {
                  endDate = value;
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                if (startDateController.text.trim().isNotEmpty && endDateController.text.trim().isNotEmpty) {
                  DateTime sDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime eDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);
                  if (eDate.isBefore(sDate)) {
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

  Widget _yearMonth() => Padding(
        padding: const EdgeInsets.all(10),
        child: KFormField(
          controller: _yearMonthController,
          readOnly: true,
          label: widget.isYearMonthRequired ? "YearMonth *" : "YearMonth",
          validator: widget.isYearMonthRequired
              ? (args) {
                  if (args.toString().isEmpty) {
                    return "This field is required";
                  } else {
                    return null;
                  }
                }
              : null,
          onTap: () async {
            DateTime? pickedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime.now(),
              initialDatePickerMode: DatePickerMode.year,
            );
            if (pickedDate != null) {
              showDialog(
                context: context,
                builder: (BuildContext context) {
                  return AlertDialog(
                    title: const Text("Select Month"),
                    content: SizedBox(
                      height: 300,
                      width: 300,
                      child: GridView.builder(
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          childAspectRatio: 2,
                        ),
                        itemCount: 12,
                        itemBuilder: (context, index) {
                          return InkWell(
                            onTap: () {
                              DateTime selectedDate = DateTime(pickedDate.year, index + 1);
                              setState(() {
                                _yearMonthController.text = DateFormat('yyyy-MM').format(selectedDate);
                              });
                              Navigator.pop(context);
                            },
                            child: Card(
                              child: Center(
                                child: Text(
                                  DateFormat('MMM').format(DateTime(2000, index + 1)),
                                  style: setTitleStyle(context),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  );
                },
              );
            }
          },
        ),
      );

  List<Widget> _fromToMonthFields() {
    return [
      Padding(
        padding: const EdgeInsets.all(10),
        child: KFormField(
          controller: _fromMonthController,
          label: widget.isFromToMonthRequired ? "From Month *" : "From Month",
          readOnly: true,
          onTap: () {
            _fromMonthYearPicker(context);
          },
          validator: widget.isFromToMonthRequired
              ? (value) {
                  if (value == "" || value == null) {
                    return 'This field is required';
                  } else {
                    return null;
                  }
                }
              : null,
        ),
      ),
      Padding(
        padding: const EdgeInsets.all(10),
        child: KFormField(
          controller: _toMonthController,
          label: widget.isFromToMonthRequired ? "To Month *" : "To Month",
          readOnly: true,
          onTap: () {
            _toMonthYearPicker(context);
          },
          validator: widget.isFromToMonthRequired
              ? (value) {
                  if (value == "" || value == null) {
                    return 'This field is required';
                  } else {
                    return null;
                  }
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
        headerSettings: PickerHeaderSettings(
          headerCurrentPageTextStyle: const TextStyle(color: Colors.white),
          headerSelectedIntervalTextStyle: const TextStyle(color: Colors.white),
        ),
        dateButtonsSettings: PickerDateButtonsSettings(
          unselectedMonthsTextColor: Colors.black,
          selectedMonthBackgroundColor: AppColors.primaryColor,
        ),
      ),
      initialDate: DateTime.now(),
      firstDate: DateTime(2018),
      lastDate: widget.allowFutureDates ? DateTime(2050) : DateTime.now(),
    );
    if (selectedDate != null) {
      if (toSelected != null && selectedDate.isAfter(toSelected!)) {
        customToast("To month cannot be less than From month");
        _toMonthController.clear();
        toSelected = null;
      } else {
        setState(() {
          fromSelected = selectedDate;
          _fromMonthController.text = "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
        });
      }
    }
  }

  Future<void> _toMonthYearPicker(BuildContext context) async {
    final selectedDate = await showMonthPicker(
      context: context,
      monthPickerDialogSettings: MonthPickerDialogSettings(
        headerSettings: PickerHeaderSettings(
          headerCurrentPageTextStyle: const TextStyle(color: Colors.white),
          headerSelectedIntervalTextStyle: const TextStyle(color: Colors.white),
        ),
        dateButtonsSettings: PickerDateButtonsSettings(
          unselectedMonthsTextColor: Colors.black,
          selectedMonthBackgroundColor: AppColors.primaryColor,
        ),
      ),
      initialDate: DateTime.now(),
      firstDate: DateTime(2018),
      lastDate: widget.allowFutureDates ? DateTime(2050) : DateTime.now(),
    );
    if (selectedDate != null) {
      if (fromSelected != null && selectedDate.isBefore(fromSelected!)) {
        _toMonthController.clear();
        customToast("To month cannot be less than From month");
      } else {
        setState(() {
          toSelected = selectedDate;
          _toMonthController.text = "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
        });
      }
    }
  }

  Widget _sortFieldsDropdown() {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: KDropdown<String>(
        maxDropDownHeight: 150,
        selectedItem: _selectedSortField,
        label: "Select Sort Field",
        items: _sortFieldOptions,
        onChanged: (String? data) {
          setState(() {
            _selectedSortField = data;
          });
        },
        itemAsString: (String? value) => value ?? "",
      ),
    );
  }
}
