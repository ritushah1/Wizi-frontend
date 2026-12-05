import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/misc/change_password_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import 'components/change_pass_user_filter.dart';

class ChangePasswordMaster extends StatefulWidget {
  const ChangePasswordMaster({super.key});

  @override
  State<ChangePasswordMaster> createState() => _ChangePasswordMasterState();
}

class _ChangePasswordMasterState extends State<ChangePasswordMaster> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autoValidateMode = AutovalidateMode.disabled;
  bool _loading = true;
  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;
  List<String?> userIds = [];
  final TextEditingController _userController = TextEditingController();
  bool pwdHide = true;
  TextEditingController newPassword = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadCompanyData();
    });
  }

  Future<void> _loadCompanyData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      String url = AppColors.baseURL + getCompanyGatePass;

      Map req = {
        paramCompanyMasterId: companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();

          resp.data?.forEach((element) {
            companyList.add(element);
            if (element.companyMasterID.toString() == companyId.toString()) {
              _selectedCompany = element;
            }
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
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  Future<void> _changePassword() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}auth/v1/changepasswordMultipleEmp";

      Map req = {
        "companyMasterID": _selectedCompany?.companyMasterID,
        "mobile": userIds,
        "new_password": newPassword.text,
      };

      await Network.postRequest<ChangePasswordModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ChangePasswordModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          if (resp.data != null) {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            await prefs.setString('auth_token', resp.data!);
          }
          Navigator.pop(context);
          if (mounted) customToast(resp.message.toString());
          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          if (mounted) customToast(resp.message.toString());
          setState(() {
            _loading = false;
          });
        }
      }).catchError((e) {});
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Change Password",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            onTap: () {
              FocusScope.of(context).unfocus();
              if (_formKey.currentState!.validate()) {
                _changePassword();
              } else {
                customToast('Please fill in all the required fields');
                setState(() {
                  _autoValidateMode = AutovalidateMode.always;
                });
              }
            },
            icon: Icons.check,
            isLoading: _loading,
          ),
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || companyList.isNotEmpty,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Form(
                key: _formKey,
                autovalidateMode: _autoValidateMode,
                child: Column(
                  children: [
                    _company(),
                    _user(),
                    _newPassword(),
                  ],
                ),
              ),
            ),
          ),
          Visibility(
            visible: _loading,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          )
        ],
      ),
    );
  }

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
            if (args == null || _selectedCompany == null) {
              return 'This field is required';
            } else {
              return null;
            }
          },
          itemAsString: (CompanyData value) => "${value.companyName}",
          items: companyList.map<CompanyData>((var value) {
            return value;
          }).toList(),
          onChanged: (CompanyData? data) async {
            setState(() {
              _selectedCompany = data;
              userIds.clear();
              _userController.clear();
            });
          },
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
                  builder: (context) => ChangePassFilterUserScreen(
                    cmpId: _selectedCompany!.companyMasterID.toString(),
                  ),
                ));
            if (data != null) {
              ChangePassUserFilterData mydata = data as ChangePassUserFilterData;
              userIds = mydata.selectedIds;
              _userController.text = mydata.selectedUsers.join("\n");
            }
          }
        },
        label: "Select User *",
        validator: (var args) {
          if (args == "" || userIds.isEmpty) {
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

  Widget _newPassword() {
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextFormField(
        obscuringCharacter: '*',
        obscureText: pwdHide,
        controller: newPassword,
        style: setTitleStyle(context),
        textAlignVertical: TextAlignVertical.center,
        keyboardType: TextInputType.text,
        decoration: InputDecoration(
          errorStyle: setErrorTextStyle(context),
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(
              12.0,
            ),
          ),
          labelText: "New Password *",
          labelStyle: setTitleStyle(context),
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
          suffixIcon: InkWell(
            onTap: () {
              pwdHide = !pwdHide;
              setState(() {});
            },
            child: pwdHide
                ? Padding(
                    padding: EdgeInsets.only(
                      right: 0.02 * responsiveUi().adjustWidth(width),
                    ),
                    child: Icon(
                      Icons.visibility_off,
                      color: Colors.grey,
                      size: responsiveUi().adjustWidth(width) / 18,
                    ),
                  )
                : Icon(
                    Icons.visibility,
                    color: Colors.grey,
                    size: responsiveUi().adjustWidth(width) / 18,
                  ),
          ),
        ),
        validator: (String? arg) {
          if (arg!.isEmpty) {
            return 'Enter Password';
          } else {
            return null;
          }
        },
      ),
    );
  }
}
