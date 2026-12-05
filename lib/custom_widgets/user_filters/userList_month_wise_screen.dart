import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:intl/intl.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/EmployeeListModel.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class FilterDateWiseUser {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  FilterDateWiseUser(this.selectedIds, this.selectedUsers);
}

class DateWiseUserFilterScreen extends StatefulWidget {
  final String? cmpid;
  final bool? isMultiple;
  final String? selectedMonth;
  final String? startDate;
  final String? endDate;
  final String? branchId;
  const DateWiseUserFilterScreen(
      {super.key,
      this.cmpid,
      this.isMultiple = true,
      this.selectedMonth,
      this.startDate,
      this.endDate,
      this.branchId});

  @override
  State<DateWiseUserFilterScreen> createState() => _DateWiseUserFilterScreenState();
}

class _DateWiseUserFilterScreenState extends State<DateWiseUserFilterScreen> {
  bool _loading = false;
  final List<Data> userList = [];
  List<Data> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  bool isMultiSelect = false;
  bool isFromExpense = false;
  bool selectAll = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await loadUserData();
    });
  }

  loadUserData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      final args = ModalRoute.of(context)!.settings.arguments;
      if (args != null) {
        if (args.toString() == "FromExpense") {
          isFromExpense = true;
        } else {
          isMultiSelect = true;
          FilterDateWiseUser data = args as FilterDateWiseUser;
          selectedIds = data.selectedIds;
          selectedUsers = data.selectedUsers;
        }
      }
      Map req = {
        'companyMasterID': widget.cmpid,
      };
      if (widget.branchId != null && widget.branchId != '') {
        req['branchMasterID'] = widget.branchId;
      }
      if (widget.startDate != null &&
          widget.endDate != null &&
          widget.startDate!.isNotEmpty &&
          widget.endDate!.isNotEmpty) {
        String startDate =
            DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(widget.startDate!));
        String endDate =
            DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(widget.endDate!));
        req['employeeStartDate'] = startDate;
        req['employeeEndDate '] = endDate;
      } else if (widget.selectedMonth != null && widget.selectedMonth!.isNotEmpty) {
        List<String> parts = widget.selectedMonth!.split("-");
        int year = int.parse(parts[0]);
        int month = int.parse(parts[1]);
        DateTime firstDate = DateTime(year, month, 1);
        DateTime lastDate = DateTime(year, month + 1, 0);
        req['employeeStartDate'] = firstDate.toString().split(' ')[0];
        req['employeeEndDate '] = lastDate.toString().split(' ')[0];
      }
      String url = AppColors.baseURL + getEmployeeListApi;

      await Network().getEmployeeListModel(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          userList.clear();
          duplicateList.clear();

          resp.data?.forEach((element) {
            userList.add(element);
            duplicateList.add(element);
          });

          for (int i = 0; i < userList.length; i++) {
            selectedIds.forEach((element) {
              if (userList[i].userMasterID == element) {
                userList[i].isSelected = true;
                duplicateList[i].isSelected = true;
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
            visible: userList.isNotEmpty,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  FilterDateWiseUser(selectedIds, selectedUsers),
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
                    border: const OutlineInputBorder(
                      borderRadius: BorderRadius.all(
                        Radius.circular(15.0),
                      ),
                    ),
                  ),
                ),
              ),
              // if (widget.isMultiple == true)

              Visibility(
                visible: widget.isMultiple == true && userList.isNotEmpty,
                child: CheckboxListTile(
                  controlAffinity: ListTileControlAffinity.leading,
                  value: selectAll,
                  title: Text(
                    selectAll ? 'Clear All' : 'Select All',
                    style: setTitleStyle(context),
                  ),
                  onChanged: (value) {
                    if (!selectAll) {
                      // Logic to select all users
                      userList.forEach((user) {
                        if (!selectedIds.contains(user.userMasterID)) {
                          selectedIds.add(user.userMasterID);
                          selectedUsers.add(user.displayName!);
                          user.isSelected = true;
                        }
                      });
                    } else {
                      // Logic to clear all selections
                      userList.forEach((user) {
                        user.isSelected = false;
                      });
                      selectedIds.clear();
                      selectedUsers.clear();
                    }
                    selectAll = !selectAll; // Toggle selectAll
                    setState(() {});
                  },
                ),
              ),
              if (widget.isMultiple == true) const Divider(),
              Expanded(
                child: _loading
                    ? SizedBox(
                        height: MediaQuery.of(context).size.height * 0.9,
                        child: const Center(child: const CircularProgressIndicator()),
                      )
                    : userList.isNotEmpty
                        ? ListView.separated(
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
                                padding:
                                    const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                                child: GestureDetector(
                                  onTap: () {
                                    if (widget.isMultiple == true) {
                                      userList[index].isSelected = !userList[index].isSelected;
                                      if (userList[index].isSelected) {
                                        selectedIds.add(userList[index].userMasterID);
                                        selectedUsers.add('${userList[index].displayName}');
                                      } else {
                                        selectedIds.remove(userList[index].userMasterID);
                                        selectedUsers.remove(userList[index].displayName);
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
                                      selectedUsers = [userList[index].displayName!];
                                      Navigator.pop(
                                        context,
                                        FilterDateWiseUser(selectedIds, selectedUsers),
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
                                              selectedUsers.add('${userList[index].displayName}');
                                            } else {
                                              selectedIds.remove(userList[index].userMasterID);
                                              selectedUsers.remove(userList[index].displayName);
                                            }
                                            setState(() {});
                                          },
                                        ),
                                      ],
                                      Expanded(
                                        child: ListTile(
                                          title: Text(
                                            "${userList[index].displayName} ",
                                            style: setTitleStyle(context),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        : const Center(
                            child: EmptyWidget(msg: "Data not found !!"),
                          ),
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
        String name = "${item.displayName}".toLowerCase();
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
