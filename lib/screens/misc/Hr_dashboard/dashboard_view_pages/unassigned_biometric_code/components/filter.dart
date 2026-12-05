import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/screens/misc/Hr_dashboard/dashboard_view_pages/unassigned_biometric_code/models/biometric_by_company_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class FilterBiometricData {
  final List<Data> selectedIds;
  final List<String> selectedUsers;

  FilterBiometricData(this.selectedIds, this.selectedUsers);
}

class BiometricListFilter extends StatefulWidget {
  final String? cmpId;
  final bool isMultiple;
  final String? branchId;

  const BiometricListFilter({
    super.key,
    this.cmpId,
    this.isMultiple = true,
    this.branchId,
  });

  @override
  State<BiometricListFilter> createState() => _BiometricListFilterState();
}

class _BiometricListFilterState extends State<BiometricListFilter> {
  bool _loading = false;
  final List<Data> userList = [];
  List<Data> duplicateList = [];
  List<Data> selectedIds = [];
  List<String> selectedUsers = [];
  bool isMultiSelect = false;
  bool selectAllUser = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadBiometricData();
    });
  }

  Future<void> _loadBiometricData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = "${AppColors.baseURL}$allChildParentCompanyBiometricIntegrationDropdownUrl";
      SharedPreferences pref = await SharedPreferences.getInstance();
      int selectedCompany = pref.getInt("companyId")!;
      Map req = {
        "page": "",
        "limit": "",
        paramCompanyMasterId: selectedCompany,
      };

      await Network.postRequest<BiometricByCompanyModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BiometricByCompanyModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          userList.clear();
          duplicateList.clear();

          resp.data?.forEach((element) {
            userList.add(element);
            duplicateList.add(element);
          });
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
          customToast(AppColors.serverError);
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
          "Select Biometric",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: userList.isNotEmpty && widget.isMultiple,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  FilterBiometricData(selectedIds, selectedUsers),
                );
              },
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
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
                    ? SizedBox(
                        height: MediaQuery.of(context).size.height * 0.9,
                        child: const Center(child: const CircularProgressIndicator()),
                      )
                    : userList.isNotEmpty
                        ? Column(
                            children: [
                              Visibility(
                                visible: widget.isMultiple,
                                child: Column(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                                      child: Row(
                                        children: [
                                          Checkbox(
                                            value: selectAllUser,
                                            onChanged: (value) {
                                              if (value == true) {
                                                userList.forEach((element) {
                                                  element.isSelected = true;
                                                  selectedIds.add(element);
                                                  selectedUsers.add('${element.displayText}');
                                                });
                                              } else {
                                                userList.forEach((element) {
                                                  element.isSelected = false;
                                                  selectedIds.remove(element);
                                                  selectedUsers.remove('${element.displayText}');
                                                });
                                              }
                                              setState(() {
                                                selectAllUser = value!;
                                              });
                                            },
                                          ),
                                          Expanded(
                                            child: ListTile(
                                              title: Text(
                                                "Select All",
                                                style: setTitleStyle(context),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 20.0),
                                      child: Divider(
                                        thickness: 2,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount: userList.length,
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
                                          if (widget.isMultiple == true) {
                                            userList[index].isSelected = !userList[index].isSelected;
                                            if (userList[index].isSelected) {
                                              selectedIds.add(userList[index]);
                                              selectedUsers.add('${userList[index].displayText}');
                                            } else {
                                              selectedIds.remove(userList[index]);
                                              selectedUsers.remove(userList[index].displayText);
                                            }
                                          } else {
                                            // Single selection logic
                                            // Clear previous selections
                                            for (var user in userList) {
                                              user.isSelected = false;
                                            }
                                            // Select the current one
                                            userList[index].isSelected = true;
                                            selectedIds = [userList[index]];
                                            selectedUsers = [userList[index].displayText!];

                                            Navigator.pop(
                                              context,
                                              FilterBiometricData(selectedIds, selectedUsers),
                                            );
                                          }
                                          setState(() {});
                                        },
                                        child: Row(
                                          children: [
                                            if (widget.isMultiple == true) ...[
                                              Checkbox(
                                                value: userList[index].isSelected,
                                                onChanged: (value) {
                                                  userList[index].isSelected = value ?? false;
                                                  if (userList[index].isSelected) {
                                                    selectedIds.add(userList[index]);
                                                    selectedUsers.add('${userList[index].displayText}');
                                                  } else {
                                                    selectedIds.remove(userList[index]);
                                                    selectedUsers.remove(userList[index].displayText);
                                                  }
                                                  setState(() {});
                                                },
                                              ),
                                            ],
                                            Expanded(
                                              child: ListTile(
                                                title: Text(
                                                  "${userList[index].displayText} ",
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
                              ),
                            ],
                          )
                        : Visibility(visible: !_loading, child: const EmptyWidget(msg: "No user available")),
              ),
            ],
          ),
        ],
      ),
    );
  }

  //
  void filterSearchResults(String query) {
    List<Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<Data> dummyListData = <Data>[];
      dummySearchList.forEach((item) {
        String name = "${item.displayText}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        userList.clear();
        userList.addAll(dummyListData);
      });
      return;
    } else {
      userList.clear();
      userList.addAll(duplicateList);
      setState(() {});
    }
  }
}
