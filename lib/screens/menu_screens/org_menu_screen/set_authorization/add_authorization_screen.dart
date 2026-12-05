import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/models/misc/employee_tree_model.dart';
import 'package:hrms/models/penalty/penalty_user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/org/auth/add_auth/auth_criteria_list_model.dart' as ac;
import 'package:hrms/models/menu/org/auth/add_auth/auth_detail_model.dart' as ad;
import 'package:hrms/models/menu/org/auth/add_auth/auth_master_list_model.dart' as am;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import '../../../../models/gatepass_company_model.dart';
import 'components/select_auth_users_screen.dart';

class AddAuthorizationScreen extends StatefulWidget {
  final bool isEdit;
  final int? authId;
  final int? cmpId;
  const AddAuthorizationScreen({super.key, this.isEdit = false, this.authId, this.cmpId});

  @override
  State<AddAuthorizationScreen> createState() => _AddAuthorizationScreenState();
}

class _AddAuthorizationScreenState extends State<AddAuthorizationScreen> {
  bool _loading = true;
  List<ac.Data> authCriteriaList = [];
  List<am.Data> authMasterList = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;
  ac.Data? _selectedCriteria;
  am.Data? _selectedAuthMaster;
  List<CompanyBranchListModel> branchs = [];
  CompanyBranchListModel? _selectedBranch;
  int authIndex = 1;
  ad.Data? authData;
  List<List<Data>> multipleUsersList = [];
  List<CompanyData?> multipleSelectedCompany = [];
  List<Data?> multipleSelectedUsers = [];

  bool initLoad = false;
  @override
  void initState() {
    super.initState();
    setState(() {
      initLoad = true;
      _loading = true;
    });
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (!widget.isEdit) {
        CompanyData? _selectedCompany;
        List<Data> userList = [];
        multipleUsersList.add(userList);
        multipleSelectedCompany.add(_selectedCompany);
        for (var i = 0; i < authIndex; i++) {
          Data? _selectedUser;
          multipleSelectedUsers.add(_selectedUser);
        }
      }
      var result = await checkConnectivity();
      if (result) {
        await _loadAuthMasterData();
        await _loadCriteriaData();
        await _loadCompanyData();
        await _loadAuthCompanyData();
        // await loadUserData();
        if (widget.isEdit) {
          await _loadData();
        }
        setState(() {
          initLoad = false;
          _loading = false;
        });
      } else {
        setState(() {
          initLoad = false;
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _loadAuthCompanyData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}$allCompanyDropdownUrl";

      Map req = {
        paramCompanyMasterId: widget.cmpId,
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
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  Future _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + getAuthDetailUrl + widget.authId.toString();

      await Network().getAuthDetail(url).then((resp) async {
        if (resp.status == 200) {
          authData = resp.data!;
          authIndex = authData!.authorizedByUserMasterId!.length;
          authMasterList.forEach((element) {
            if (element.authorizationMasterID.toString() == authData!.authorizationMasterID) {
              _selectedAuthMaster = element;
            }
          });
          companyList.forEach((element) {
            if (element.companyMasterID == authData!.companyMasterID) {
              _selectedCompany = element;
            }
          });

          await loadEmployeeDataList();
          authCriteriaList.forEach((element) {
            if (element.authorizationCriteriaID.toString() == authData!.authorizationCriteriaID) {
              _selectedCriteria = element;
            }
          });
          int i = -1;
          if (authData!.authorizedCompany!.isNotEmpty) {
            for (var element in authData!.authorizedCompany!) {
              i++;
              CompanyData? _selectedCompany;
              multipleSelectedCompany.add(_selectedCompany);
              authCompanyList.forEach((cmp) {
                if (element.toString() == cmp.companyMasterID.toString()) {
                  multipleSelectedCompany[i] = cmp;
                }
              });
            }
          }
          if (authData!.authorizedByUserMasterId!.isNotEmpty) {
            for (var i = 0; i < authData!.authorizedByUserMasterId!.length; i++) {
              Data? _selectedUser;
              List<Data> userList = [];
              multipleSelectedUsers.add(_selectedUser);
              multipleUsersList.add(userList);
              int authId = authData!.authorizedByUserMasterId![i];
              if (multipleSelectedCompany[i]?.companyMasterID != null) {
                await loadUserData(multipleSelectedCompany[i]!.companyMasterID!, i, authId);
              }
            }
          }

          setState(() {
            _loading = false;
          });
          // reason[0].text = leaveData.remark!;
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
        print("Errorr: ${e.toString()}");
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  List<String> selectedUsers = [];

  loadEmployeeDataList() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = AppColors.baseURL + "AuthorizationDetails/v1/nonauthorizeduser";

      Map req = {
        paramCompanyMasterId: _selectedCompany!.companyMasterID,
        paramBranchMasterID: '',
        "authorizationMasterID": widget.authId,
      };

      await Network.postRequest<PenaltyUserModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => PenaltyUserModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          resp.data?.forEach((element) {
            if (authData!.userMasterID == element.userMasterID.toString()) {
              userIds.clear();
              userIds.add(int.parse(authData!.userMasterID!));
              _userController.text = element.displayName!;
            }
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
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  _loadCompanyData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + getCompanyGatePass;

      Map req = {
        paramCompanyMasterId: widget.cmpId,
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
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  _loadCriteriaData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + authCriteriaListUrl;
      Map req;

      req = {"page": "", "limit": ""};
      await Network().getAuthCriteriaList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          resp.data!.forEach((element) {
            authCriteriaList.add(element);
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
          resp.data!.forEach((element) {
            authMasterList.add(element);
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

  loadUserData(int cmpId, int index, int? userMasterID) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}companymaster/v1/getUser';

      Map req = {
        paramCompanyMasterId: cmpId,
      };

      await Network.postRequest<EmployeeTreeModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => EmployeeTreeModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          multipleUsersList[index].clear();
          resp.data?.forEach((element) {
            multipleUsersList[index].add(element);
          });
          if (userMasterID != null) {
            multipleUsersList[index].forEach((user) {
              if (user.userMasterID.toString() == userMasterID.toString()) {
                multipleSelectedUsers[index] = user;
              }
            });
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

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? 'Update Form Authorization' : 'Add Form Authorization',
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
                if (widget.isEdit) {
                  _editAuth();
                } else {
                  _addAuth();
                }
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
              visible: !initLoad,
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.01,
                    horizontal: MediaQuery.of(context).size.width * 0.03,
                  ),
                  child: Column(
                    children: [
                      SizedBox(
                        height: height * 0.02,
                      ),
                      _authMaster(),
                      _company(),
                      widget.isEdit ? Container() : _branch(),
                      SizedBox(
                        height: height * 0.01,
                      ),
                      _user(),
                      SizedBox(
                        height: height * 0.01,
                      ),
                      _criteria(),
                      SizedBox(
                        height: height * 0.01,
                      ),
                      ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: authIndex,
                          itemBuilder: (BuildContext context, int index) {
                            return Container(
                              margin: const EdgeInsets.symmetric(
                                // horizontal: 20.0,
                                vertical: 5.0,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15.0,
                                vertical: 10.0,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "Select Authorization Person",
                                        style: setTitleStyle(context),
                                      ),
                                      Visibility(
                                        visible: authIndex != 1,
                                        child: IconButton(
                                          alignment: Alignment.topRight,
                                          onPressed: () {
                                            setState(() {
                                              authIndex--;
                                              multipleUsersList.removeAt(index);
                                              multipleSelectedCompany.removeAt(index);
                                              multipleSelectedUsers.removeAt(index);
                                            });
                                          },
                                          icon: const Icon(
                                            Icons.clear,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10.0),
                                  multipleSelectedCompany.isNotEmpty ? _authCompany(index) : Container(),
                                  multipleSelectedUsers.isNotEmpty ? _authUsers(index) : Container(),
                                ],
                              ),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  12.0,
                                ),
                                border: Border.all(
                                  color: AppColors.primaryColor,
                                  width: 1,
                                ),
                                color: Colors.white,
                                boxShadow: const [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 8.0,
                                    offset: Offset(
                                      0.0,
                                      5.0,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: ElevatedButton(
                            onPressed: () {
                              authIndex++;
                              CompanyData? _selectedCompany;
                              List<Data> userList = [];
                              multipleUsersList.add(userList);
                              multipleSelectedCompany.add(_selectedCompany);
                              Data? _selectedUser;
                              multipleSelectedUsers.add(_selectedUser);
                              setState(() {});
                            },
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                              child: Text(
                                "Add Authorization Person",
                                style: setButtonTextStyle(context),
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
            Visibility(visible: _loading, child: loadingProgressbar())
          ],
        ),
      ),
    );
  }

  List<CompanyData> authCompanyList = [];

  Widget _authCompany(int index) => DropdownSearch<CompanyData>(
        validator: (CompanyData? value) {
          if (value == null) {
            return 'This field is required';
          } else {
            return null;
          }
        },
        selectedItem: multipleSelectedCompany[index],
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
        items: authCompanyList,
        onChanged: (CompanyData? data) async {
          setState(() {
            multipleSelectedCompany[index] = data!;
            multipleSelectedUsers[index] = null;
          });
          setState(() {
            _loading = true;
          });
          await loadUserData(multipleSelectedCompany[index]!.companyMasterID!, index, null);
        },
      );

  Future _addAuth() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userid = prefs.getString("userid");

      String url;
      url = AppColors.baseURL + addAuthorizationUrl;

      List<int> authorizedByUserMasterIdList = [];
      List<dynamic> fromAmountList = [];
      List<dynamic> toAmountList = [];
      List<String> requiredAuthorizationMessageList = [];
      List commonIds = [];
      for (int i = 0; i < authIndex; i++) {
        if (!commonIds.contains(multipleSelectedUsers[i]!.userMasterID!)) {
          commonIds.add(multipleSelectedUsers[i]!.userMasterID!);
        } else {
          customToast("Repeated user found in Authorization!");
          setState(() {
            _loading = false;
          });
          return;
        }
        authorizedByUserMasterIdList.add(multipleSelectedUsers[i]!.userMasterID!);
      }

      Map req = {
        "AuthorizationMasterID": _selectedAuthMaster!.authorizationMasterID!,
        "AuthorizedByUserMasterId": authorizedByUserMasterIdList,
        "AuthorizationCriteriaID": _selectedCriteria!.authorizationCriteriaID,
        paramCompanyMasterId: _selectedCompany!.companyMasterID,
        "FromAmount": fromAmountList,
        "ToAmount": toAmountList,
        "userMasterID": userIds,
        "SequenceNo": _selectedCriteria!.authorizationCriteria!.contains("Any")
            ? List.filled(authIndex, 0)
            : List.generate(authIndex, (i) => i + 1),
        "RequiredAuthorizationMessage": requiredAuthorizationMessageList,
        "createBy": userid,
      };

      await Network().addAuthUsers(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          Navigator.pop(context, true);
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
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  Future _editAuth() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url;
      url = AppColors.baseURL + updateAuthorizationUrl;
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userid = prefs.getString("userid");

      List<int> authorizedByUserMasterIdList = [];
      List<dynamic> fromAmountList = [];
      List<dynamic> toAmountList = [];
      List<String> requiredAuthorizationMessageList = [];
      List commonIds = [];
      for (int i = 0; i < authIndex; i++) {
        if (!commonIds.contains(multipleSelectedUsers[i]!.userMasterID!)) {
          commonIds.add(multipleSelectedUsers[i]!.userMasterID!);
        } else {
          customToast("Repeated user found in Authorization!");
          setState(() {
            _loading = false;
          });
          return;
        }
        authorizedByUserMasterIdList.add(multipleSelectedUsers[i]!.userMasterID!);
      }
      Map req = {
        "AuthorizationDetailsId": widget.authId,
        "AuthorizationMasterID": _selectedAuthMaster!.authorizationMasterID!,
        "AuthorizedByUserMasterId": authorizedByUserMasterIdList,
        "AuthorizationCriteriaID": _selectedCriteria!.authorizationCriteriaID,
        paramCompanyMasterId: _selectedCompany!.companyMasterID,
        "userMasterID": authData!.userMasterID,
        "FromAmount": fromAmountList,
        "ToAmount": toAmountList,
        "SequenceNo": _selectedCriteria!.authorizationCriteria!.contains("Any")
            ? List.filled(authIndex, 0)
            : List.generate(authIndex, (i) => i + 1),
        "RequiredAuthorizationMessage": requiredAuthorizationMessageList,
        "createBy": userid,
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          Navigator.pop(context, true);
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
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  Widget _company() => IgnorePointer(
        ignoring: widget.isEdit ? true : false,
        child: Padding(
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
                _selectedCompany = val;
                print("company id : ${_selectedCompany}");
                branchs.clear();
                _selectedBranch = null;
                selectedBranchId = null;
              });
              var result = await checkConnectivity();
              if (result) {
                await _loadBranchData(_selectedCompany!.companyMasterID);
              } else {
                Navigator.pop(context);
                customToast(AppColors.connectError);
              }
            },
            itemAsString: (CompanyData value) => "${value.companyName}",
            items: companyList.map<CompanyData>((var value) {
              return value;
            }).toList(),
          ),
        ),
      );

  Widget _authUsers(int index) => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: DropdownSearch<Data>(
            selectedItem: multipleSelectedUsers[index],
            popupProps: const PopupProps.menu(
              showSearchBox: true,
              constraints: BoxConstraints(maxHeight: 240),
            ),
            dropdownButtonProps: DropdownButtonProps(
              icon: const Icon(Icons.arrow_drop_down),
              iconSize: MediaQuery.of(context).size.width / 15,
            ),
            dropdownDecoratorProps: DropDownDecoratorProps(
              baseStyle: setTitleStyle(context),
              dropdownSearchDecoration: InputDecoration(
                  errorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Colors.grey,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(
                      12.0,
                    ),
                  ),
                  focusedErrorBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                      color: Colors.grey,
                      width: 1.5,
                    ),
                    borderRadius: BorderRadius.circular(
                      12.0,
                    ),
                  ),
                  labelText: "Authorization User *",
                  enabled: multipleUsersList[index].isNotEmpty,
                  errorStyle: setErrorTextStyle(context),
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
                  isDense: true),
            ),
            onChanged: (var data) async {
              setState(() {
                multipleSelectedUsers[index] = data;
              });
            },
            validator: (var args) {
              if (args == null || multipleSelectedUsers[index] == null) {
                return 'This field is required';
              } else {
                return null;
              }
            },
            itemAsString: (Data? value) => "${value?.displayName}",
            items: multipleUsersList[index].map<Data>((var value) {
              return value;
            }).toList(),
          ),
        ),
      );

  Widget _criteria() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: DropdownSearch<ac.Data>(
            selectedItem: _selectedCriteria,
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
                labelText: "Select Authorization Criteria *",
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
              if (args == null || _selectedCriteria == "") {
                return 'This field is required';
              } else {
                return null;
              }
            },
            onChanged: (ac.Data? val) async {
              setState(() {
                _selectedCriteria = val;
                print("Criteria id : ${_selectedCriteria}");
              });
            },
            itemAsString: (ac.Data value) => "${value.authorizationCriteria}",
            items: authCriteriaList.map<ac.Data>((var value) {
              return value;
            }).toList(),
          ),
        ),
      );

  Widget _authMaster() => IgnorePointer(
        ignoring: widget.isEdit ? true : false,
        child: Visibility(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: DropdownSearch<am.Data>(
              selectedItem: _selectedAuthMaster,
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
                  labelText: "Select Authorization Master *",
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
                if (args == null || _selectedAuthMaster == "") {
                  return 'This field is required';
                } else {
                  return null;
                }
              },
              onChanged: (am.Data? val) async {
                setState(() {
                  _selectedAuthMaster = val;
                  print("Criteria id : ${_selectedAuthMaster}");
                });
              },
              itemAsString: (am.Data value) => "${value.authorizationMasterName}",
              items: authMasterList.map<am.Data>((var value) {
                return value;
              }).toList(),
            ),
          ),
        ),
      );
  TextEditingController _userController = TextEditingController();
  List<int?> departmentIds = [];
  List<int?> userIds = [];
  var _selectedUser;

  // branch
  Widget _branch() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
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
          onChanged: (CompanyBranchListModel? data) async {
            setState(() {
              _selectedBranch = data;
              selectedBranchId = data!.branchMasterID;
            });
          },
          itemAsString: (CompanyBranchListModel value) => "${value.branchName}",
          items: branchs.map<CompanyBranchListModel>((var value) {
            return value;
          }).toList(),
        ),
      );
  int? selectedBranchId;

  _loadBranchData(comId) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}$branchDropdownUrl${comId}";
      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            branchs.add(element);
            // if (isEditData) if (dataList!.branchMasterID != null ||
            //     dataList!.branchMasterID != '') if (element
            //     .branchMasterID ==
            //     dataList!.branchMasterID) {
            //   _selectedBranch = element;
            // }
          }
        }
        if (mounted)
          setState(() {
            _loading = false;
          });
      }).catchError((e) {
        debugPrint(e.toString());
        print("Errorr branch : ${e.toString()}");
        if (mounted) customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  Widget _user() {
    return IgnorePointer(
      ignoring: widget.isEdit ? true : false,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: KFormField(
          controller: _userController,
          readOnly: true,
          maxLines: 4,
          onTap: () async {
            if (_selectedCompany == null) {
              customToast("Please Select Your Company !");
            } else if (_selectedCompany != null) {
              if (_selectedAuthMaster != null) {
                print("Called..1");
                print("Called..1");

                var data = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SelectAuthUsersScreen(
                        authorizationMasterID: _selectedAuthMaster!.authorizationMasterID!,
                        branchId: _selectedBranch == null ? "" : _selectedBranch!.branchMasterID.toString(),
                        cmpid: _selectedCompany!.companyMasterID.toString(),
                      ),
                    ));
                if (data != null) {
                  AuthUsers mydata = data as AuthUsers;
                  userIds = mydata.selectedIds;
                  _userController.text = mydata.selectedUsers.join("\n");
                }
              } else {
                customToast("Please Select authorization Master!");
              }
            }
          },
          label: "Select User *",
          validator: (var args) {
            if (args == "" || _selectedUser == "") {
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
      ),
    );
  }
}
