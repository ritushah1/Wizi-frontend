import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/models/EmployeeListModel.dart';
import '../../../base/app_colors.dart';
import '../../../base/constants.dart';
import '../../../custom_widgets/misc/custom_button.dart';
import '../../../models/company_branch_list_model.dart';
import '../../../models/gatepass_company_model.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';
import 'filter_user_screen.dart';

class CmpBranchUserFilter extends StatefulWidget {
  const CmpBranchUserFilter({Key? key}) : super(key: key);

  @override
  State<CmpBranchUserFilter> createState() => _CmpBranchUserFilterState();
}

class _CmpBranchUserFilterState extends State<CmpBranchUserFilter> {
  bool _loading = false;
  var companyId;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  int? userId;
  TextEditingController _userController = TextEditingController();

//
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];

  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];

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
    companyId = prefs.getInt("companyId");

    String url = AppColors.baseURL + getCompanyGatePass;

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
                                    'userid': userId,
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
                userId = null;
                _userController.clear();
              });
              await _BranchList(_selectedCompany?.companyMasterID);
            },
          ),
        ),
      );
  final List<Data> userList = [];

// branch
  Widget _branch() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<CompanyBranchListModel>(
          validator: (CompanyBranchListModel? value) {
            if (value == "" || value == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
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
              labelText: "Select Branch *",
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
              userId = null;
              _userController.clear();
            });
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
          } else if (_selectedBranch == null) {
            customToast("Please Select Branch !");
          } else if (_selectedCompany != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => FilterUserScreen(
                    isMultiple: false,
                    cmpId: _selectedCompany?.companyMasterID.toString(),
                    branchId: _selectedBranch?.branchMasterID.toString(),
                  ),
                ));
            if (data != null) {
              FilterUserData mydata = data as FilterUserData;
              setState(() {
                userId = mydata.selectedIds.first;
                _userController.text = mydata.selectedUsers.first;
              });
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
        label: "Select User *",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }
}
