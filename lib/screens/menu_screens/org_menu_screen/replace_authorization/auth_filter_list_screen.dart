import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/models/misc/dropdown_user_model.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/models/menu/org/auth_replace/auth_list_model.dart' as al;

import 'auth_replace_screen.dart';

class AuthFilterListScreen extends StatefulWidget {
  const AuthFilterListScreen({super.key});

  @override
  State<AuthFilterListScreen> createState() => _AuthFilterListScreenState();
}

class _AuthFilterListScreenState extends State<AuthFilterListScreen> {
  bool _loading = true;
  final List<CompanyData> companyList = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  CompanyData? _selectedCompany;
  Data? _selectedUser;
  final List<Data> userList = [];
  List<int?> userIds = [];
  bool isEdit = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      await _loadPermissionData();
      await _loadCompanyData();
    });
  }

  _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((value) {
          if (value.formName == "AuthorizationReplace") {
            if (value.operationName!.contains(editPermission)) {
              setState(() {
                isEdit = true;
              });
            }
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
      if (mounted)
        setState(() {
          _loading = false;
        });

      if (mounted) customToast(e.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List Authorization',
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Form(
                      key: _formKey,
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: MediaQuery.of(context).size.height * 0.01,
                          horizontal: MediaQuery.of(context).size.width * 0.03,
                        ),
                        child: Column(
                          children: [
                            _company(),
                            _user(),
                            GestureDetector(
                              onTap: () async {
                                FocusScope.of(context).unfocus();
                                var result = await checkConnectivity();
                                if (result) {
                                  if (_formKey.currentState!.validate()) {
                                    _loadData(_selectedUser!.userMasterID!);
                                  }
                                } else
                                  connectionToast(context);
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 10, top: 10),
                                child: Material(
                                  elevation: 4,
                                  color: AppColors.primaryBtnColor,
                                  borderRadius: BorderRadius.circular(10),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(13),
                                          child: Text(
                                            "Submit",
                                            style: setBigTitleStyle(context).copyWith(color: Colors.white),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Visibility(
                    visible: !_loading && dataList.isNotEmpty,
                    child: Padding(
                      padding: EdgeInsets.only(top: height * 0.03),
                      child: ListView.builder(
                        physics: NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemCount: 1 + dataList.length,
                        itemBuilder: (context, index) {
                          if (_loading == true && index == dataList.length) {
                            return const Padding(
                              padding: EdgeInsets.only(top: 10.0, bottom: 10),
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            );
                          } else {
                            if (index == 0) {
                              return Container(
                                color: Colors.grey[200],
                                padding: EdgeInsets.all(
                                  MediaQuery.of(context).size.width * 0.02,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(
                                    MediaQuery.of(context).size.width * 0.02,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Authorization Type",
                                        style: setButtonTextStyle(context).copyWith(color: Colors.black),
                                      ),
                                      // Spacer(),
                                      Padding(
                                        padding: EdgeInsets.only(left: width * 0.02),
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: Text(
                                            "Authorization Count",
                                            style: setButtonTextStyle(context).copyWith(color: Colors.black),
                                            overflow: TextOverflow.fade,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            } else {
                              int i = index - 1;

                              return authUIListData(i);
                            }
                          }
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Visibility(visible: _loading, child: loadingProgressbar()),
          ],
        ),
      ),
      bottomNavigationBar: Visibility(
        visible: isEdit,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.04, vertical: height * 0.02),
          child: KElevatedBtn(
              btnText: "Replace",
              onPressed: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AuthReplaceScreen(),
                    )).then((data) async {
                  if (data == true) {
                    dataList.clear();
                    _loading = true;
                    await _loadData(_selectedUser!.userMasterID!);
                  }
                });
              }),
        ),
      ),
    );
  }

  Widget _company() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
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
              _selectedUser = null;

              _selectedCompany = val;
              userList.clear();
              dataList.clear();
              print("company id : ${_selectedCompany}");
            });
            await loadUserData();
          },
          itemAsString: (CompanyData value) => "${value.companyName}",
          items: companyList.map<CompanyData>((var value) {
            return value;
          }).toList(),
        ),
      );
  Widget _user() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: DropdownSearch<Data>(
          selectedItem: _selectedUser,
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
              labelText: "Select Employee *",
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
            if (args == null || _selectedUser == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
          onChanged: (Data? val) async {
            setState(() {
              _selectedUser = val;
              dataList.clear();
              print("company id : ${_selectedUser}");
            });
            // await loadUserData();
          },
          itemAsString: (Data value) => "${value.displayNameWithCodeAndNumber}",
          items: userList.map<Data>((var value) {
            return value;
          }).toList(),
        ),
      );
  loadUserData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = "${AppColors.baseURL}$allCompanyWiseUsersDropdownUrl";

      Map req = {
        paramCompanyMasterId: _selectedCompany!.companyMasterID,
      };

      await Network.postRequest<DropDownUserModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => DropDownUserModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          userList.clear();

          resp.data?.forEach((element) {
            userList.add(element);
            // userIds.add(element.userMasterID);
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
          customToast(AppColors.baseError);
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

  _loadCompanyData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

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
          });
          setState(() {
            _loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          if (mounted)
            setState(() {
              _loading = false;
            });
          SessionExpireAlert().show(context);
        } else {
          if (mounted)
            setState(() {
              _loading = false;
            });
          customToast(resp.message.toString());
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        print("Errorr comp : ${e.toString()}");
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  List<al.Data> dataList = [];
  _loadData(int userIds) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + authListUrl;
      Map req = {
        "userMasterID": userIds,
      };

      await Network().getAuthDataList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          // if (totalCount == 0) {
          //   dataList.clear();
          //   totalCount = resp.totalcount!;
          // }
          dataList.clear();
          resp.data!.forEach((element) {
            dataList.add(element);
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
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  Widget authUIListData(int i) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          left: BorderSide(
            color: Color(0xFFEEEEEE),
            width: 2.0,
          ),
          right: BorderSide(
            color: Color(0xFFEEEEEE),
            width: 2.0,
          ),
          bottom: BorderSide(
            color: Color(0xFFEEEEEE),
            width: 2.0,
          ),
        ),
      ),
      // decoration: primaryDecoration(),
      padding: EdgeInsets.all(
        MediaQuery.of(context).size.width * 0.02,
      ),
      child: Padding(
        padding: EdgeInsets.all(
          MediaQuery.of(context).size.width * 0.02,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getWidget(dataList[i].count!.toString(), dataList[i].name.toString()),
            // SizedBox(height: MediaQuery.of(context).size.height * 0.01),
          ],
        ),
      ),
    );
  }

  Widget getWidget(String? title, String value) {
    return Row(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.015,
          ),
          child: Text(
            "$value",
            style: setTitleStyle(context),
          ),
        ),
        const Spacer(),
        Text(
          title!,
          style: setTitleStyle(context),
          overflow: TextOverflow.fade,
        ),
        // Padding(
        //   padding: EdgeInsets.symmetric(
        //     horizontal: MediaQuery.of(context).size.width * 0.015,
        //   ),
        //   child: Text(
        //     "$icon",
        //     style: setTitleStyle(context),
        //   ),
        // ),
      ],
    );
  }
}
