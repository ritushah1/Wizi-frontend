import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class FilterCompanyData {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  FilterCompanyData(this.selectedIds, this.selectedUsers);
}

class FilterMultipleCompany extends StatefulWidget {
  const FilterMultipleCompany({super.key});

  @override
  State<FilterMultipleCompany> createState() => _FilterMultipleCompanyState();
}

class _FilterMultipleCompanyState extends State<FilterMultipleCompany> {
  bool _loading = false;
  List<CompanyData> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  final List<CompanyData> companyList = [];

  @override
  void initState() {
    super.initState();
    _loadCompanyData();
  }

  Future<void> _loadCompanyData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");
      String url = "${AppColors.baseURL}$companyDropdownUrl";

      Map req = {
        "companyMasterID": companyId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();
          resp.data?.forEach((element) {
            companyList.add(element);
            duplicateList.add(element);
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
        debugPrint(e.toString());
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  bool isAllSelect = false;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select Company",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.check,
            onTap: () {
              Navigator.pop(
                context,
                FilterCompanyData(selectedIds, selectedUsers),
              );
            },
          ),
        ],
      ),
      body: _loading
          ? loadingProgressbar()
          : Column(
              children: [
                Container(
                  color: Colors.grey,
                  padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
                  child: TextField(
                    onTapOutside: (event) {
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    onChanged: (value) {
                      filterSearchResults(value);
                    },
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                        fillColor: Colors.white,
                        filled: true,
                        hintText: "Search Here",
                        hintStyle: setTitleStyle(context),
                        contentPadding: const EdgeInsets.only(left: 10.0),
                        prefixIcon: const Icon(Icons.search),
                        border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15.0)))),
                  ),
                ),
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : companyList.isEmpty
                          ? const EmptyWidget(msg: "Data not found!!")
                          : SingleChildScrollView(
                              child: Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                                    child: Visibility(
                                      visible: companyList.isNotEmpty,
                                      child: Row(
                                        children: [
                                          Checkbox(
                                            value: isAllSelect,
                                            onChanged: (value) {
                                              for (var element in companyList) {
                                                element.isSelected = value!;
                                                if (value == true) {
                                                  selectedIds.add(element.companyMasterID);
                                                  selectedUsers.add('${element.companyName}');
                                                } else {
                                                  selectedIds.remove(element.companyMasterID);
                                                  selectedUsers.remove(element.companyName);
                                                }
                                              }
                                              setState(() {
                                                isAllSelect = value!;
                                              });
                                            },
                                          ),
                                          Expanded(
                                            child: ListTile(
                                              title: Text(
                                                "Select All ",
                                                style: setTitleStyle(context),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  Visibility(
                                      visible: companyList.isNotEmpty,
                                      child: const Divider(
                                        thickness: 1,
                                      )),
                                  ListView.separated(
                                    physics: const NeverScrollableScrollPhysics(),
                                    shrinkWrap: true,
                                    itemCount: companyList.length,
                                    padding: const EdgeInsets.only(bottom: 15.0),
                                    separatorBuilder: (context, index) {
                                      return const Divider(
                                        color: Colors.grey,
                                        height: 1.0,
                                      );
                                    },
                                    itemBuilder: (BuildContext context, int index) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                                        child: GestureDetector(
                                          onTap: () {
                                            companyList[index].isSelected;
                                          },
                                          child: Row(
                                            children: [
                                              Checkbox(
                                                value: companyList[index].isSelected,
                                                onChanged: (value) {
                                                  if (value == true) {
                                                    companyList[index].isSelected = true;
                                                    selectedIds.add(companyList[index].companyMasterID);
                                                    selectedUsers.add('${companyList[index].companyName}');
                                                  } else {
                                                    companyList[index].isSelected = false;
                                                    selectedIds.remove(companyList[index].companyMasterID);
                                                    selectedUsers.remove(companyList[index].companyName);
                                                  }
                                                  setState(() {});
                                                },
                                              ),
                                              Expanded(
                                                child: ListTile(
                                                  title: Text(
                                                    "${companyList[index].companyName} ",
                                                    style: setTitleStyle(context),
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                ),
              ],
            ),
    );
  }

  //
  void filterSearchResults(String query) {
    List<CompanyData> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.isNotEmpty) {
      List<CompanyData> dummyListData = <CompanyData>[];
      for (var item in dummySearchList) {
        String name = "${item.companyName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      }
      setState(() {
        companyList.clear();
        companyList.addAll(dummyListData);
      });
      return;
    } else {
      companyList.clear();
      companyList.addAll(duplicateList);
      setState(() {});
    }
  }
}
