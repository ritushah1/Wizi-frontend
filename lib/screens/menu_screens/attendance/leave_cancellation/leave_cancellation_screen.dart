import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/custom_widgets/user_filters/multiple_user_filter.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_cancellation/leave_cancellation_list_screen.dart';

class LeaveCancellationScreen extends StatefulWidget {
  const LeaveCancellationScreen({super.key});

  @override
  State<LeaveCancellationScreen> createState() => _LeaveCancellationScreenState();
}

class _LeaveCancellationScreenState extends State<LeaveCancellationScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;
  bool _loading = false;
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  List<CompanyBranchListModel> branchs = [];
  CompanyBranchListModel? _selectedBranch;
  List<int?> userIds = [];
  TextEditingController _userController = TextEditingController();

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
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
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
          branchs.clear();
          for (var element in resp) {
            branchs.add(element);
          }
          setState(() {
            _loading = false;
          });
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
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Leave Cancellation",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                children: [
                  Material(
                    elevation: 3,
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    child: Form(
                      autovalidateMode: _autovalidateMode,
                      key: _formKey,
                      child: Column(
                        children: [
                          _company(),
                          _branch(),
                          _user(),
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: GestureDetector(
                              onTap: () {
                                FocusScope.of(context).unfocus();
                                if (_formKey.currentState!.validate()) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LeaveCancellationListScreen(
                                        userIds: userIds,
                                      ),
                                    ),
                                  );
                                } else {
                                  setState(() {
                                    _autovalidateMode = AutovalidateMode.always;
                                  });
                                }
                              },
                              child: Container(
                                alignment: Alignment.center,
                                width: width,
                                padding: const EdgeInsets.all(18),
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryBtnColor,
                                  borderRadius: BorderRadius.only(
                                    bottomLeft: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                ),
                                child: Text(
                                  "Submit",
                                  style: setButtonTextStyle(context),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Visibility(
            visible: _loading,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      ),
    );
  }

  // company
  Widget _company() => Padding(
        padding: const EdgeInsets.all(12),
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
            if (args == null || _selectedCompany == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
          onChanged: (CompanyData? val) async {
            setState(() {
              _selectedCompany = val;
              _selectedBranch = null;
              _userController.clear();
            });
            setState(() {
              _loading = true;
            });
            await _BranchList(_selectedCompany?.companyMasterID);
          },
          itemAsString: (CompanyData value) => "${value.companyName}",
          items: companyList.map<CompanyData>((var value) {
            return value;
          }).toList(),
        ),
      );

  // branch
  Widget _branch() => Padding(
        padding: const EdgeInsets.all(12),
        child: DropdownSearch<CompanyBranchListModel>(
          selectedItem: _selectedBranch,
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
              labelText: "Select Branch",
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
          onChanged: (CompanyBranchListModel? data) async {
            setState(() {
              _selectedBranch = data;
              _userController.clear();
            });
          },
          itemAsString: (CompanyBranchListModel value) => "${value.branchName}",
          items: branchs.map<CompanyBranchListModel>((var value) {
            return value;
          }).toList(),
        ),
      );

  Widget _user() {
    return Padding(
      padding: const EdgeInsets.all(12),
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
                  builder: (context) => MultipleUserFilter(
                    departmentIds: const [],
                    branchIds: _selectedBranch != null
                        ? [
                            _selectedBranch!.branchMasterID,
                          ]
                        : [],
                    cmpid: _selectedCompany?.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              MultipleUserData mydata = data as MultipleUserData;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
            }
          }
        },
        label: "Select User *",
        validator: (args) {
          if (args.toString().isEmpty) {
            return 'This field is required';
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
}
