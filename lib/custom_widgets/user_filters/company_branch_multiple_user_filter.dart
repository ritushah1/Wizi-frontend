import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/user_filters/register_user_filter.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';

import 'filter_user_screen.dart';

class CompanyBranchMultipleUserFilter extends StatefulWidget {
  final bool isRegisterUser;
  final bool isUserReq;
  final bool showAuthStatus;
  const CompanyBranchMultipleUserFilter(
      {super.key, this.isRegisterUser = false, this.isUserReq = false, this.showAuthStatus = false});

  @override
  State<CompanyBranchMultipleUserFilter> createState() => _CompanyBranchMultipleUserFilterState();
}

class _CompanyBranchMultipleUserFilterState extends State<CompanyBranchMultipleUserFilter> {
  bool _loading = false;
  var startDate, endDate;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  List<int?> userIds = [];
  TextEditingController _userController = TextEditingController();
  List<CompanyBranchListModel> branches = [];
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  List<dynamic>? userid;
  var _selectedBranch;
  int? selectedBranchId;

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
      int companyId = prefs.getInt("companyId")!;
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
            await _loadBranchList();
            await _loadUserData();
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
          customToast(resp.message.toString());
        }
      }).catchError((e) {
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

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  _company(),
                  _branch(),
                  _user(),
                  _getStartDateField(
                      startDateController, "${widget.isRegisterUser ? 'Select Start Date' : 'Select Start Date *'}  "),
                  _getEndDateField(
                      endDateController, "${widget.isRegisterUser ? 'Select End Date' : 'Select End Date *'}"),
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
                            FocusScope.of(context).unfocus();
                            if (_formKey.currentState!.validate()) {
                              Map data = {
                                'startdate': startDate != null && startDate != ''
                                    ? DateFormat('yyyy-MM-dd').format(startDate)
                                    : "",
                                'enddate':
                                    endDate != null && endDate != '' ? DateFormat('yyyy-MM-dd').format(endDate) : "",
                                'companyid': _selectedCompany.toString(),
                                'userid': userIds,
                                'branchId': selectedBranchId != null ? selectedBranchId : 0,
                                'authStatus': _selectedStatus?.values.first,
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
              _selectedCompany = data;
              userIds.clear();
              _userController.clear();
              branches.clear();
              _selectedBranch = null;
              selectedBranchId = null;
            });
            await _loadBranchList();
            await _loadUserData();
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
          items: branches,
          onChanged: (CompanyBranchListModel? data) async {
            setState(
              () {
                _selectedBranch = data;
                selectedBranchId = int.tryParse(data!.branchMasterID.toString());
                userIds.clear();
                _userController.clear();
              },
            );
          },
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
            if (widget.isRegisterUser) {
              var data = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RegisterUserFilter(
                      branchId: selectedBranchId == null ? null : selectedBranchId.toString(),
                      cmpId: _selectedCompany?.companyMasterID.toString(),
                    ),
                  ));
              if (data != null) {
                FilterRegisterUserData mydata = data as FilterRegisterUserData;
                userIds = mydata.selectedIds;
                _userController.text = mydata.selectedUsers.join("\n");
              }
            } else {
              var data = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => FilterUserScreen(
                      branchId: selectedBranchId == null ? null : selectedBranchId.toString(),
                      cmpId: _selectedCompany?.companyMasterID.toString(),
                    ),
                  ));
              if (data != null) {
                FilterUserData mydata = data as FilterUserData;
                userIds = mydata.selectedIds;
                _userController.text = mydata.selectedUsers.join("\n");
              }
            }
          }
        },
        label: widget.isUserReq ? "Select User *" : "Select User ",
        validator: widget.isUserReq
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

  _loadUserData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userid') ?? '';
      String url = AppColors.baseURL + resignationUserUrl;
      Map req = {
        paramCompanyMasterId: int.parse(_selectedCompany!.companyMasterID.toString()),
        paramBranchMasterID: selectedBranchId == null ? "" : selectedBranchId.toString(),
        "authPersonid": int.parse(userId)
      };

      await Network().getEmployeeListModel(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          userIds.clear();

          resp.data?.forEach((element) {
            userIds.add(element.userMasterID);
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
        if (mounted) debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast();
    }
  }

  _loadBranchList() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}$getCompany${_selectedCompany?.companyMasterID.toString()}";

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            branches.add(element);
          }
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        if (mounted) debugPrint(e.toString());
        if (mounted) customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  _getStartDateField(TextEditingController controller, String hint) => Padding(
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
                startDate = value;

                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
              }
            });
          },
          hint: hint,
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if (!widget.isRegisterUser && args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );

  _getEndDateField(TextEditingController controller, String hint) => Padding(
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
                endDate = value;

                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
              }
            });
          },
          hint: hint,
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if (!widget.isRegisterUser && args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );

  Map? _selectedStatus;
  List<Map> statusList = [
    {"PENDING": "2"},
    {"APPROVED": "1"},
    {"REJECTED": "0"},
  ];

  Widget _status() => Visibility(
        child: Padding(
          padding: setTextFormPaddingStyle(context),
          child: DropdownSearch<Map>(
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
                labelText: "Authorization Status",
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
}
