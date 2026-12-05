import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/env_var.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/branch_filter/leave_auth_branch_filter.dart';
import 'package:hrms/custom_widgets/user_filters/filter_user_screen.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:intl/intl.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../base/app_colors.dart';
import '../../base/common_methods.dart';
import '../../main.dart';
import '../../responsive_ui/responsive_ui.dart';
import '../misc/custom_button.dart';

class ExpenseReqFilterScreen extends StatefulWidget {
  const ExpenseReqFilterScreen({super.key});

  @override
  _ExpenseReqFilterScreenState createState() => _ExpenseReqFilterScreenState();
}

class _ExpenseReqFilterScreenState extends State<ExpenseReqFilterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _loading = true;

  var startDate = "";
  var endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();

  var _selectedExpenseType = "";
  List<String> expenseType = ["All", 'Visit', "Project", 'Tour', 'Personal'];

  List<int?> userIds = [];
  final TextEditingController _userController = TextEditingController();

  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];

  List<int?> branchIds = [];
  final TextEditingController _branchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadCompanyData();
    });
  }

  Future<void> _loadCompanyData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = "${AppColors.baseURL}$allCompanyDropdownUrl";

      Map req = {
        paramCompanyMasterId: companyId,
        "AuthorizationMasterID": AuthorizationMasterTypes.expense,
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

          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          customToast(resp.message.toString());
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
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
      child: Stack(
        alignment: Alignment.center,
        children: [
          Visibility(
            visible: !_loading || companyList.isNotEmpty,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _company(),
                  _branch(),
                  _user(),
                  _getDateField(startDateCtrl, "From Date *"),
                  _getDateField(endDateCtrl, "To Date *"),
                  _getSelectExpenseType(),
                  _status(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                          top: MediaQuery.of(context).size.height * 0.01,
                          bottom: MediaQuery.of(context).size.height * 0.01,
                        ),
                        child: CustomButton(
                          title: "    SUBMIT",
                          onPressed: () async {
                            var result = await checkConnectivity();
                            if (result) {
                              if (_formKey.currentState!.validate()) {
                                Map data = {
                                  "StartDate": startDate,
                                  "EndDate": endDate,
                                  'ExpenseType': _selectedExpenseType,
                                  'companyId': _selectedCompany?.companyMasterID,
                                  'SelectedUser': userIds,
                                  'status': _selectedStatus?.values.first,
                                };
                                Navigator.pop(context, data);
                              }
                            } else {
                              connectionToast(context);
                            }
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          Visibility(visible: _loading, child: loadingProgressbar())
        ],
      ),
    );
  }

// select company
  Widget _company() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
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
                branchIds.clear();
                _branchController.clear();
                userIds.clear();
                _userController.clear();
              });
            },
          ),
        ),
      );

  Map? _selectedStatus = {'Pending': 2};

  List<Map> statusList = [
    {'Approved': 1},
    {'Rejected': 0},
    {'Pending': 2}
  ];

  Widget _status() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
          child: KDropdown<Map>(
            selectedItem: _selectedStatus,
            label: "Select Status",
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
                  builder: (context) => LeaveAuthBranches(
                    companyId: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              BranchData myData = data as BranchData;
              branchIds = myData.selectedIds;
              _branchController.text = myData.selectedBranch.join("\n");
              userIds.clear();
              _userController.clear();
              setState(() {});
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
                    branchIds: branchIds,
                    authFilterId: AuthorizationMasterTypes.expense,
                  ),
                ));
            if (data != null) {
              FilterUserData mydata = data as FilterUserData;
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

// expense type
  Widget _getSelectExpenseType() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KDropdown<String>(
          selectedItem: _selectedExpenseType,
          label: "Select Expense Type",
          onChanged: (var data) async {
            setState(() {
              _selectedExpenseType = data!;
            });
          },
          items: expenseType,
          itemAsString: (String? value) => "$value",
        ),
      );

// date filter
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
              lastDate: DateTime.now(),
            ).then((value) {
              if (value != null) {
                if (hint == "From Date *") {
                  startDate = DateFormat('yyyy-MM-dd').format(value).toString();
                } else {
                  endDate = DateFormat('yyyy-MM-dd').format(value).toString();
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                if (startDateCtrl.text.trim().isNotEmpty && endDateCtrl.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateCtrl.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateCtrl.text);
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
