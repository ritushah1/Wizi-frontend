import 'dart:convert';
import 'package:hrms/models/misc/employee_tree_model.dart' as ae;
import 'package:multi_dropdown/multiselect_dropdown.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/models/menu/org/auth/add_auth/auth_master_list_model.dart' as am;
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/models/menu/org/auth_replace/replace_auth_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class AuthReplaceScreen extends StatefulWidget {
  const AuthReplaceScreen({super.key});

  @override
  State<AuthReplaceScreen> createState() => _AuthReplaceScreenState();
}

class _AuthReplaceScreenState extends State<AuthReplaceScreen> {
  final List<CompanyData> companyList = [];
  bool _loading = true, _loadingMore = false;
  ae.Data? _selectedFindEmp, _selectedReplaceEmp;
  final List<ae.Data> userList = [];
  List<int?> userIds = [];
  List<am.Data> authMasterList = [];
  List<int>? selectedAuth = [];
  List<Data> replaceAuthModelList = [];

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

  _replaceAuthData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + replaceAuthListUrl;
      selectedAuth!.clear();
      authList2.forEach((element) {
        selectedAuth!.add(int.parse(element.value.toString()));
      });

      Map req = {
        "findID": _selectedFindEmp!.userMasterID,
        "replaceID": _selectedReplaceEmp!.userMasterID,
        "criteria": selectedAuth,
      };
      setState(() {
        _loading = false;
      });

      await Network().resetAuthData(url, jsonEncode(req)).then((resp) {
        replaceAuthModelList = resp.data ?? [];
        customToast(resp.message.toString());
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        print("Errorr: ${e.toString()}");
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted)
        setState(() {
          _loading = false;
        });
      connectionToast(context);
    }
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  CompanyData? _selectedCompany;
  MultiSelectController relievingDateController = MultiSelectController();
  List<ValueItem> authList = [];
  List<ValueItem<Object?>> authList2 = [];

  @override
  void initState() {
    setState(() {
      _loading = true;
    });
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      await _loadCompanyData();
      await _loadAuthCompanyData();
      await _loadAuthMasterData();
      setState(() {
        _loading = false;
      });
    });
    super.initState();
  }

  final List<CompanyData> authCompanyList = [];

  _loadAuthCompanyData() async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}$allCompanyDropdownUrl";
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");

      Map req = {
        paramCompanyMasterId: companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          authCompanyList.clear();
          resp.data?.forEach((element) {
            authCompanyList.add(element);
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(e.toString());
        }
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

  List<ae.Data> authUsersList = [];

  _loadAuthUserData() async {
    setState(() {
      _loadingMore = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + 'companymaster/v1/getUser';

      Map req = {
        paramCompanyMasterId: _selectedAuthCompany!.companyMasterID,
      };

      await Network.postRequest<ae.EmployeeTreeModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ae.EmployeeTreeModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          authUsersList.clear();
          resp.data?.forEach((element) {
            authUsersList.add(element);
          });

          setState(() {
            _loadingMore = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loadingMore = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loadingMore = false;
          });
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loadingMore = false;
          });
          customToast(e.toString());
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loadingMore = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Replace Authorization',
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.done,
            isLoading: _loading,
            onTap: () async {
              if (_formKey.currentState!.validate()) {
                if (authList2.isNotEmpty) {
                  await _replaceAuthData();
                } else {
                  customToast("Please select Auth type");
                }
              } else {
                customToast('Please fill in all the required fields');
              }
            },
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: Stack(
          children: [
            Visibility(
              visible: !_loading,
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.01,
                    horizontal: MediaQuery.of(context).size.width * 0.03,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * 0.01,
                      ),
                      _company(),
                      _findUser(),
                      _authCompany(),
                      _replaceUser(),
                      _authTypeDropDown(),
                      Visibility(
                        visible: !_loading && replaceAuthModelList.isNotEmpty,
                        child: Padding(
                          padding: EdgeInsets.only(top: height * 0.03),
                          child: ListView.builder(
                            shrinkWrap: true,
                            itemCount: 1 + replaceAuthModelList.length,
                            itemBuilder: (context, index) {
                              if (_loading == true && index == replaceAuthModelList.length) {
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
              ),
            ),
            Visibility(visible: _loading || _loadingMore, child: loadingProgressbar()),
          ],
        ),
      ),
    );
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
            getWidget(replaceAuthModelList[i].count!.toString(), replaceAuthModelList[i].name.toString()),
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
      ],
    );
  }

  Widget _company() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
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
              _selectedFindEmp = null;
              replaceAuthModelList.clear();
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
  CompanyData? _selectedAuthCompany;
  Widget _authCompany() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: DropdownSearch<CompanyData>(
          selectedItem: _selectedAuthCompany,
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
            if (args == null || _selectedAuthCompany == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
          onChanged: (CompanyData? val) async {
            setState(() {
              _selectedAuthCompany = val;
              _selectedReplaceEmp = null;
              replaceAuthModelList.clear();
              print("company id : ${_selectedCompany}");
            });
            await _loadAuthUserData();
          },
          itemAsString: (CompanyData value) => "${value.companyName}",
          items: authCompanyList.map<CompanyData>((var value) {
            return value;
          }).toList(),
        ),
      );

  Widget _findUser() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: DropdownSearch<ae.Data>(
          selectedItem: _selectedFindEmp,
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
              labelText: "Find Employee *",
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
            if (args == null || _selectedFindEmp == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
          onChanged: (ae.Data? val) async {
            setState(() {
              _selectedFindEmp = val;
              replaceAuthModelList.clear();
              print("company id : ${_selectedFindEmp}");
            });
          },
          itemAsString: (ae.Data value) => "${value.displayName}",
          items: userList.map<ae.Data>((var value) {
            return value;
          }).toList(),
        ),
      );

  Widget _replaceUser() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: DropdownSearch<ae.Data>(
          selectedItem: _selectedReplaceEmp,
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
              labelText: "Replace Employee *",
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
            if (args == null || _selectedReplaceEmp == "") {
              return 'This field is required';
            } else {
              return null;
            }
          },
          onChanged: (ae.Data? val) async {
            setState(() {
              _selectedReplaceEmp = val;
              replaceAuthModelList.clear();
              print("company id : ${_selectedReplaceEmp}");
            });
            // await loadUserData();
          },
          itemAsString: (ae.Data value) => "${value.displayName}",
          items: authUsersList.map<ae.Data>((var value) {
            return value;
          }).toList(),
        ),
      );

  _loadAuthMasterData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + authMasterListUrl;
      Map req;

      req = {"page": "", "limit": ""};
      await Network().getAuthMasterList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          authList.clear();
          // int id = 0;

          resp.data!.forEach((element) {
            authMasterList.add(element);
          });

          List<String> biometricSerialNoList = resp.data!.toString().split(',');

          resp.data?.forEach((element) {
            int id = element.authorizationMasterID!;
            authList.add(ValueItem(label: "${element.authorizationMasterName.toString()}", value: "$id"));
          });

          if (biometricSerialNoList.isNotEmpty) {
            authList.forEach((bio) {
              biometricSerialNoList.forEach((element) {
                if (bio.label == element) {
                  authList2.add(bio);
                }
              });
            });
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

  loadUserData() async {
    setState(() {
      _loadingMore = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + getEmployeeListApi;

      Map req = {
        paramCompanyMasterId: _selectedCompany!.companyMasterID,
      };

      await Network.postRequest<ae.EmployeeTreeModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ae.EmployeeTreeModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          userList.clear();

          resp.data?.forEach((element) {
            userList.add(element);
          });

          setState(() {
            _loadingMore = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            _loadingMore = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loadingMore = false;
          });
          customToast(AppColors.baseError);
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loadingMore = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loadingMore = false;
      });

      connectionToast(context);
    }
  }

  AutovalidateMode _autoValidateMode = AutovalidateMode.disabled;

  Widget _authTypeDropDown() {
    return FormField(
      autovalidateMode: _autoValidateMode,
      initialValue: authList2,
      validator: (value) {
        if (authList2.isEmpty) {
          return "This field is required";
        } else {
          return null;
        }
      },
      builder: (field) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: MultiSelectDropDown(
              controller: relievingDateController,
              hint: "Select Authorization *",
              inputDecoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(),
              ),
              alwaysShowOptionIcon: true,
              fieldBackgroundColor: Colors.white,
              dropdownBackgroundColor: Colors.white,
              optionsBackgroundColor: Colors.white,
              onOptionSelected: (options) {
                replaceAuthModelList.clear();
                authList2 = options;
                debugPrint(authList2.toString());
              },
              selectedOptions: authList2,
              options: authList,
              selectionType: SelectionType.multi,
              chipConfig: const ChipConfig(wrapType: WrapType.scroll),
              dropdownHeight: 300,
              optionTextStyle: const TextStyle(fontSize: 16),
              selectedOptionIcon: const Icon(Icons.check_circle),
            ),
          ),
          if (field.hasError)
            Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: Text(
                field.errorText ?? "",
                style: setErrorTextStyle(context),
              ),
            ),
        ],
      ),
    );
  }
}
