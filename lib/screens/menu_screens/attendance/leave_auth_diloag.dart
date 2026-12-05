import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/env_var.dart';
import 'package:hrms/custom_widgets/branch_filter/leave_auth_branch_filter.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/user_filters/filter_user_screen.dart';
import '../../../base/app_colors.dart';
import '../../../base/common_methods.dart';
import '../../../base/session_expire_alert.dart';
import '../../../custom_widgets/misc/custom_button.dart';
import '../../../main.dart';
import '../../../models/gatepass_company_model.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';

class LeaveAuthFilter extends StatefulWidget {
  final int? authorizationMasterTypeId;
  final bool isUserRequired;

  const LeaveAuthFilter({
    super.key,
    this.authorizationMasterTypeId,
    this.isUserRequired = true,
  });

  @override
  State<LeaveAuthFilter> createState() => _LeaveAuthFilterState();
}

class _LeaveAuthFilterState extends State<LeaveAuthFilter> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool _loading = true;

  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];

  List<int?> branchIds = [];
  final TextEditingController _branchController = TextEditingController();

  List<int?> userIds = [];
  final TextEditingController _userController = TextEditingController();

  var startDate, endDate;
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadCompanyData();
  }

  Future<void> _loadCompanyData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = "${AppColors.baseURL}$allCompanyDropdownUrl";

      Map req = {
        paramCompanyMasterId: companyId,
        "AuthorizationMasterID": widget.authorizationMasterTypeId ?? AuthorizationMasterTypes.leave,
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
        children: [
          Visibility(
            visible: !_loading || companyList.isNotEmpty,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _company(),
                  _branch(),
                  _user(),
                  _getDateField(startDateController, "From Date *"),
                  _getDateField(endDateController, "To Date *"),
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
                          onPressed: () async {
                            var result = await checkConnectivity();

                            if (result) {
                              FocusScope.of(context).unfocus();

                              if (_formKey.currentState!.validate()) {
                                Map data = {
                                  'startdate': startDate == null ? null : DateFormat('yyyy-MM-dd').format(startDate),
                                  'enddate': endDate == null ? null : DateFormat('yyyy-MM-dd').format(endDate),
                                  'companyId': _selectedCompany?.companyMasterID,
                                  'branchId': branchIds,
                                  'userid': userIds,
                                  'status': _selectedStatus?.values.first,
                                };

                                Navigator.pop(context, data);
                              }
                            } else {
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
                    authFilterId: widget.authorizationMasterTypeId ?? AuthorizationMasterTypes.leave,
                  ),
                ));
            if (data != null) {
              FilterUserData mydata = data as FilterUserData;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
            }
          }
        },
        label: widget.isUserRequired ? "Select User *" : "Select User",
        validator: (args) {
          if (!widget.isUserRequired) {
            return null;
          }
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
              lastDate: DateTime(2050),
            ).then((value) {
              if (value != null) {
                if (hint == "From Date *") {
                  startDate = value;
                } else {
                  endDate = value;
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                if (startDateController.text.trim().isNotEmpty && endDateController.text.trim().isNotEmpty) {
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
