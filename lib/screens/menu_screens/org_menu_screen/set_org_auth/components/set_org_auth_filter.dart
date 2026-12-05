import 'dart:convert';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/models/menu/master/site/site_list_model.dart' as sa;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/models/company_branch_list_model.dart';
import '../../../../../models/gatepass_company_model.dart';

class SetOrgAuthFilter extends StatefulWidget {
  const SetOrgAuthFilter({super.key});

  @override
  State<SetOrgAuthFilter> createState() => _SetOrgAuthFilterState();
}

class _SetOrgAuthFilterState extends State<SetOrgAuthFilter> {
  bool _loading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  CompanyData? _selectedCompany;
  final List<CompanyData> companyList = [];
  CompanyBranchListModel? _selectedBranch;
  List<CompanyBranchListModel> branchs = [];
  sa.Data? _selectedSite;
  List<sa.Data> siteList = [];

  _loadSite() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + "site/v1/listSite";
      Map req = {
        "companyMasterID": _selectedCompany?.companyMasterID,
        "branchMasterID":_selectedBranch?.branchMasterID

      };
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
      connectionToast(context);
    }
  }

  _loadCompany() async {
    var result = await checkConnectivity();
    if (result) {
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
          if (mounted) customToast(resp.message.toString());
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

  _loadBranchList() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + getCompany + "${_selectedCompany?.companyMasterID}";

      await Network().BranchList(url).then((resp) {
        if (resp.isNotEmpty) {
          for (var element in resp) {
            branchs.add(element);
          }
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted) customToast(e.toString());
      });
    } else {
      customToast(AppColors.connectError);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      await _loadCompany();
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
              Column(
                children: [
                  _company(),
                  _branch(),
                  _site(),
                ],
              ),
              _loading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : const SizedBox.shrink()
            ],
          ),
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
                        'companyId': _selectedCompany?.companyMasterID,
                        'branchId': _selectedBranch?.branchMasterID,
                        'siteId': _selectedSite?.siteID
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
    );
  }

  Widget _company() => Padding(
        padding: const EdgeInsets.all(5),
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
              _selectedSite = null;
            });
            await _loadBranchList();
          },
        ),
      );

  // branch
  Widget _branch() => Padding(
        padding: const EdgeInsets.all(5),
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
          items: branchs,
          onChanged: (CompanyBranchListModel? data) async {
            setState(() {
              _selectedSite = null;
              _selectedBranch = data;
            });
            _loadSite();
          },
        ),
      );

  Widget _site() => Visibility(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: DropdownSearch<sa.Data>(
            selectedItem: _selectedSite,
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
            // validator: (var args) {
            //   if (args == null || _selectedAuthMaster == "") {
            //     return 'This field is required';
            //   } else {
            //     return null;
            //   }
            // },
            onChanged: (sa.Data? val) async {
              setState(() {
                _selectedSite = val;
              });
            },
            itemAsString: (sa.Data value) => "${value.siteName}",
            items: siteList
          ),
        ),
      );
}
