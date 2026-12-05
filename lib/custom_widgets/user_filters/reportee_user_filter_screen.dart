import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../base/app_colors.dart';
import '../../network/network.dart';
import '../../models/menu/attendance/reportee_shift_roster/reportee_child_model.dart';

class ReporteeUserFilterData {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  ReporteeUserFilterData(this.selectedIds, this.selectedUsers);
}

class ReporteeUserFilterScreen extends StatefulWidget {
  final bool isMultiple;

  const ReporteeUserFilterScreen({
    super.key,
    this.isMultiple = true,
  });

  @override
  State<ReporteeUserFilterScreen> createState() => _ReporteeUserFilterScreenState();
}

class _ReporteeUserFilterScreenState extends State<ReporteeUserFilterScreen> {
  bool _loading = false;
  final List<Child> userList = [];
  List<Child> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  String? companyMasterId;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await loadUserData();
    });
  }

  Future<void> loadUserData() async {
    setState(() => _loading = true);

    var result = await checkConnectivity();
    if (!result) {
      setState(() => _loading = false);
      connectionToast(context);
      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString("userid");

    String url =
        "${AppColors.baseURL}reportTo/v1/reportstoImmediateChild?userMasterID=$userId&date=${DateFormat('yyyy-MM-dd').format(DateTime.now())}";

    await Network.getRequest<ReporteeChildModel>(
      url: url,
      fromJson: (json) => ReporteeChildModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        userList.clear();
        duplicateList.clear();

        if (resp.data?.child != null) {
          for (var element in resp.data!.child!) {
            userList.add(element);
            duplicateList.add(element);
          }
        }

        setState(() => _loading = false);
      } else if (resp.status == sessionTimeout) {
        setState(() => _loading = false);
        SessionExpireAlert().show(context);
      } else {
        setState(() => _loading = false);
        if (mounted) customToast(AppColors.baseError);
      }
    }).catchError((e) {
      if (mounted) {
        setState(() => _loading = false);
        customToast(e.toString());
      }
    });
  }

  String getUserDisplayName(Child user) {
    String displayName = user.employee?.displayName ?? '';
    String employeeCode = '';

    if (user.employee?.employeeJoiningDetails?.isNotEmpty == true &&
        user.employee?.employeeJoiningDetails?.first.employeeCode != null) {
      employeeCode = user.employee!.employeeJoiningDetails!.first.employeeCode!;
    }

    if (employeeCode.isNotEmpty) {
      return '$displayName ($employeeCode)';
    }
    return displayName;
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Select User",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: selectedIds.isNotEmpty && widget.isMultiple,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  ReporteeUserFilterData(selectedIds, selectedUsers),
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
                        child: const Center(child: CircularProgressIndicator()),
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
                                            value: selectedIds.length == userList.length,
                                            onChanged: (value) {
                                              selectedIds.clear();
                                              selectedUsers.clear();
                                              if (value == true) {
                                                for (var element in userList) {
                                                  element.isSelected = true;
                                                  selectedIds.add(element.userMasterID);
                                                  selectedUsers.add(getUserDisplayName(element));
                                                }
                                              } else {
                                                for (var element in userList) {
                                                  element.isSelected = false;
                                                }
                                              }
                                              setState(() {});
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
                                              selectedIds.add(userList[index].userMasterID);
                                              selectedUsers.add(getUserDisplayName(userList[index]));
                                            } else {
                                              selectedIds.remove(userList[index].userMasterID);
                                              selectedUsers.remove(getUserDisplayName(userList[index]));
                                            }
                                          } else {
                                            // Single selection logic
                                            // Clear previous selections
                                            for (var user in userList) {
                                              user.isSelected = false;
                                            }
                                            // Select the current one
                                            userList[index].isSelected = true;
                                            selectedIds = [userList[index].userMasterID];
                                            selectedUsers = [getUserDisplayName(userList[index])];
                                            Navigator.pop(
                                              context,
                                              ReporteeUserFilterData(selectedIds, selectedUsers),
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
                                                    selectedIds.add(userList[index].userMasterID);
                                                    selectedUsers.add(getUserDisplayName(userList[index]));
                                                  } else {
                                                    selectedIds.remove(userList[index].userMasterID);
                                                    selectedUsers.remove(getUserDisplayName(userList[index]));
                                                  }
                                                  setState(() {});
                                                },
                                              ),
                                            ],
                                            Expanded(
                                              child: ListTile(
                                                title: Text(
                                                  "${getUserDisplayName(userList[index])} ",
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

  void filterSearchResults(String query) {
    List<Child> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.isNotEmpty) {
      List<Child> dummyListData = <Child>[];
      for (var item in dummySearchList) {
        String name = getUserDisplayName(item).toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      }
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
