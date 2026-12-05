import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/custom_widgets/branch_filter/select_branch_screen.dart';
import 'package:hrms/models/base_model.dart';
import 'package:hrms/models/misc/employee_tree_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/org/auth/add_auth/auth_criteria_list_model.dart' as ac;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import '../../../../models/gatepass_company_model.dart';
import 'package:hrms/models/menu/master/site/site_list_model.dart' as sa;
import 'models/edit_org_auth_model.dart' as ad;
import 'models/org_auth_type_model.dart' as oa;

class AEOrgAuthorizationScreen extends StatefulWidget {
  final bool isEdit;
  final String? orgAuthId;
  final int? cmpId;
  const AEOrgAuthorizationScreen({super.key, this.isEdit = false, this.orgAuthId, this.cmpId});

  @override
  State<AEOrgAuthorizationScreen> createState() => _AEOrgAuthorizationScreenState();
}

class _AEOrgAuthorizationScreenState extends State<AEOrgAuthorizationScreen> {
  bool _loading = true;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  List<sa.Data> siteList = [];
  sa.Data? _selectedSite;

  List<oa.Data> orgAuthList = [];
  oa.Data? _selectedOrgAuth;

  List<ac.Data> authCriteriaList = [];
  ac.Data? _selectedCriteria;

  final List<CompanyData> companyList = [];
  CompanyData? _selectedCompany;

  List<int?> branchIds = [];
  TextEditingController _branchController = TextEditingController();
  List<CompanyBranchListModel> branchs = [];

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
        await _loadCompanyData();
        await _loadOrgAuthType();
        await _loadAuthCompanyData();
        await _loadCriteriaData();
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
      String url = AppColors.baseURL + "organizationAuthorization/v1/getbyid/" + widget.orgAuthId.toString();

      await Network.getRequest<ad.EditOrgAuthModel>(
        url: url,
        fromJson: (json) => ad.EditOrgAuthModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          authData = resp.data!;
          authIndex = authData!.authorizedByUserMasterId!.length;
          siteList.forEach((element) {
            if (element.siteID.toString() == authData?.siteID) {
              _selectedSite = element;
            }
          });
          for (var cmp in companyList) {
            if (cmp.companyMasterID.toString() == authData!.companyMasterID.toString()) {
              _selectedCompany = cmp;
              break;
            }
          }
          if (_selectedCompany != null) {
            await _loadBranchData(_selectedCompany!.companyMasterID);
          }
          for (var bran in branchs) {
            if (bran.branchMasterID.toString() == authData?.branchMasterID) {
              branchIds.add(bran.branchMasterID);
              _branchController.text += bran.branchName.toString();
              break;
            }
          }
          if (_selectedCompany != null && branchIds.isNotEmpty) {
            await _loadSite();
          }
          for (var site in siteList) {
            if (site.siteID.toString() == authData?.siteID.toString()) {
              _selectedSite = site;
              break;
            }
          }
          for (var auth in orgAuthList) {
            if (auth.orgAuthorizationTypeID.toString() == authData?.orgAuthorizationTypeID.toString()) {
              _selectedOrgAuth = auth;
              break;
            }
          }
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

  _loadSite() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "site/v1/listSite";
      Map req = {"companyMasterID": _selectedCompany?.companyMasterID, "branchMasterID": branchIds};
      await Network.postRequest<sa.SiteListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => sa.SiteListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          siteList.clear();
          resp.data?.forEach((element) {
            siteList.add(element);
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

  _loadOrgAuthType() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "orgAuthorizationType/v1/getalldata";
      Map req = {};
      await Network.postRequest<oa.OrgAuthTypeModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => oa.OrgAuthTypeModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          orgAuthList.clear();
          resp.data?.forEach((element) {
            orgAuthList.add(element);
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
          widget.isEdit ? 'Update Organization Authorization' : 'Add Organization Authorization',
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
              visible: !initLoad,
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: MediaQuery.of(context).size.height * 0.01,
                    horizontal: MediaQuery.of(context).size.width * 0.03,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      _company(),
                      _branch(),
                      if (siteList.isNotEmpty) _site(),
                      _orgAuth(),
                      _criteria(),
                      const SizedBox(height: 8),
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
      String url;
      url = AppColors.baseURL + "organizationAuthorization/v1/add";

      List<int> authorizedByUserMasterIdList = [];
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
        "AuthorizedByUserMasterId": authorizedByUserMasterIdList,
        "AuthorizationCriteriaID": _selectedCriteria!.authorizationCriteriaID,
        paramCompanyMasterId: _selectedCompany!.companyMasterID,
        "SequenceNo": _selectedCriteria!.authorizationCriteria!.contains("Any")
            ? List.filled(authIndex, 0)
            : List.generate(authIndex, (i) => i + 1),
        "branchMasterID": branchIds,
        "siteID": _selectedSite?.siteID,
        "orgAuthorizationTypeID": _selectedOrgAuth?.orgAuthorizationTypeID,
      };

      await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).then((resp) async {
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
      url = AppColors.baseURL + "organizationAuthorization/v1/updatebyid";

      List<int> authorizedByUserMasterIdList = [];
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
        paramCompanyMasterId: _selectedCompany!.companyMasterID,
        "branchMasterID": branchIds.isEmpty ? null : branchIds.first,
        "orgAuthorizationTypeID": _selectedOrgAuth?.orgAuthorizationTypeID,
        "organizationAuthorizationID": widget.orgAuthId,
        "AuthorizedByUserMasterId": authorizedByUserMasterIdList,
        "AuthorizationCriteriaID": _selectedCriteria!.authorizationCriteriaID,
        "SequenceNo": _selectedCriteria!.authorizationCriteria!.contains("Any")
            ? List.filled(authIndex, 0)
            : List.generate(authIndex, (i) => i + 1),
      };

      await Network.putRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).then((resp) async {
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

  Widget _company() => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: DropdownSearch<CompanyData>(
          enabled: !widget.isEdit,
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
              _branchController.clear();
            });
            await _loadBranchData(_selectedCompany!.companyMasterID);
          },
          itemAsString: (CompanyData value) => "${value.companyName}",
          items: companyList.map<CompanyData>((var value) {
            return value;
          }).toList(),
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

  Widget _site() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: DropdownSearch<sa.Data>(
              selectedItem: _selectedSite,
              enabled: !widget.isEdit,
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
                  labelText: "Select Site",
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
              onChanged: (sa.Data? val) async {
                setState(() {
                  _selectedSite = val;
                });
              },
              itemAsString: (sa.Data value) => "${value.siteName}",
              items: siteList),
        ),
      );

  Widget _orgAuth() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: DropdownSearch<oa.Data>(
              enabled: !widget.isEdit,
              selectedItem: _selectedOrgAuth,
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
                  labelText: "Select Org Auth Type *",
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
              onChanged: (oa.Data? val) async {
                setState(() {
                  _selectedOrgAuth = val;
                });
              },
              validator: (var args) {
                if (args == null || _selectedOrgAuth == "") {
                  return 'This field is required';
                } else {
                  return null;
                }
              },
              itemAsString: (oa.Data value) => "${value.orgAuthorizationType}",
              items: orgAuthList),
        ),
      );

  // branch
  Widget _branch() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: KFormField(
        enable: !widget.isEdit,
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
              _selectedSite = null;
              await _loadSite();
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

  _loadBranchData(comId) async {
    setState(() {
      _loading = true;
    });
    String url = "${AppColors.baseURL}$branchDropdownUrl${comId}";
    await Network().BranchList(url).then((resp) {
      if (resp.isNotEmpty) {
        for (var element in resp) {
          branchs.add(element);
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
  }
}
