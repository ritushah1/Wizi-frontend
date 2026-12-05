import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/misc/dropdown_user_model.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import '../../base/app_colors.dart';
import '../../base/constants.dart';
import '../../network/network.dart';

class FilterUserData {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  FilterUserData(this.selectedIds, this.selectedUsers);
}

class FilterUserScreen extends StatefulWidget {
  final String? cmpId;
  final bool isMultiple;
  final int? authFilterId;
  final String? branchId, designationId, departmentId, divisionId, workingAreaId;
  final List<int?> departmentIds;
  final List<int?> designationIds;
  final List<int?> divisionIds;
  final List<int?> workingAreaIds;
  final List<int?> branchIds;
  final dynamic userStatus;
  final String? skillCategory;
  final String? salarytype;
  final String? projectID;
  final List<String> employmentTypeIds;
  final List<int?> workingLocationIds;

  const FilterUserScreen({
    super.key,
    this.cmpId,
    this.isMultiple = true,
    this.branchId,
    this.designationId,
    this.departmentId,
    this.workingAreaId,
    this.divisionId,
    this.userStatus,
    this.designationIds = const [],
    this.workingAreaIds = const [],
    this.divisionIds = const [],
    this.branchIds = const [],
    this.departmentIds = const [],
    this.skillCategory,
    this.salarytype,
    this.projectID,
    this.employmentTypeIds = const [],
    this.workingLocationIds = const [],
    this.authFilterId,
  });

  @override
  State<FilterUserScreen> createState() => _FilterUserScreenState();
}

class _FilterUserScreenState extends State<FilterUserScreen> {
  bool _loading = false;
  final List<Data> userList = [];
  List<Data> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  bool isMultiSelect = false;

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
    late String url;
    if (widget.authFilterId != null) {
      url = "${AppColors.baseURL}$authorizationedUserDropDownUrl";
    } else {
      url = "${AppColors.baseURL}$allCompanyWiseUsersDropdownUrl";
    }

    Map req = {};
    if (widget.authFilterId != null) {
      req['AuthorizationMasterID'] = widget.authFilterId;
    }
    if (widget.userStatus != null) {
      final statusMap = {
        "Active": 1,
        "Deactive": 0,
      };
      if (widget.userStatus is List) {
        final List<dynamic> list = widget.userStatus as List;
        final mappedList = list.map((e) => statusMap[e.toString()]).whereType<int>().toList();
        if (mappedList.isNotEmpty) {
          req['status'] = mappedList.map((e) => e.toString()).toList();
        }
      } else if (widget.userStatus is String && widget.userStatus.toString().isNotEmpty) {
        final mappedStatus = statusMap[widget.userStatus.toString()];
        if (mappedStatus != null) {
          req['status'] = mappedStatus;
        }
      }
    }
    if (widget.branchId != null && widget.branchId.toString().trim().isNotEmpty && widget.branchId != 'null') {
      req[paramBranchMasterID] = widget.branchId;
    }
    if (widget.cmpId != null && widget.cmpId.toString().trim().isNotEmpty && widget.cmpId != 'null') {
      req[paramCompanyMasterId] = widget.cmpId.toString();
    }
    if (widget.departmentId != null && widget.departmentId != 'null' && widget.departmentId != '') {
      req['departmentID'] = widget.departmentId;
    }
    if (widget.designationId != null && widget.designationId != 'null' && widget.designationId != '') {
      req['designationID'] = widget.designationId;
    }
    if (widget.divisionId != null && widget.divisionId != 'null' && widget.divisionId != '') {
      req['divisionId'] = widget.divisionId;
    }
    if (widget.workingAreaId != null && widget.workingAreaId != 'null' && widget.workingAreaId != '') {
      req['workingAreaId'] = widget.workingAreaId;
    }

    if (widget.departmentIds.isNotEmpty && !widget.departmentIds.contains(null)) {
      req['departmentID'] = widget.departmentIds;
    }
    if (widget.designationIds.isNotEmpty && !widget.designationIds.contains(null)) {
      req['designationID'] = widget.designationIds;
    }
    if (widget.divisionIds.isNotEmpty && !widget.divisionIds.contains(null)) {
      req['divisionId'] = widget.divisionIds;
    }
    if (widget.workingAreaIds.isNotEmpty && !widget.workingAreaIds.contains(null)) {
      req['workingAreaId'] = widget.workingAreaIds;
    }

    if (widget.skillCategory?.trim().isNotEmpty == true) {
      req['skillCategory'] = widget.skillCategory!.toLowerCase();
    }

    if (widget.salarytype?.trim().isNotEmpty == true) {
      req['salarytype'] = widget.salarytype;
    }

    if (widget.projectID?.trim().isNotEmpty == true) {
      req['projectID'] = widget.projectID;
    }

    if (widget.employmentTypeIds.isNotEmpty && !widget.employmentTypeIds.contains(null)) {
      req['employmentType'] = widget.employmentTypeIds;
    }

    if (widget.workingLocationIds.isNotEmpty && !widget.workingLocationIds.contains(null)) {
      if (widget.workingLocationIds.length == 1) {
        req['workingLocationID'] = widget.workingLocationIds.first;
      } else {
        req['workingLocationID'] = widget.workingLocationIds;
      }
    }

    await Network.postRequest<DropDownUserModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => DropDownUserModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        userList.clear();
        duplicateList.clear();

        resp.data?.forEach((element) {
          userList.add(element);
          duplicateList.add(element);
        });

        setState(() => _loading = false);
      } else if (resp.status == sessionTimeout) {
        setState(() => _loading = false);
        SessionExpireAlert().show(context);
      } else {
        setState(() => _loading = false);
        customToast(AppColors.baseError);
      }
    }).catchError((e) {
      if (mounted) {
        setState(() => _loading = false);
        customToast(e.toString());
      }
    });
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
                  FilterUserData(selectedIds, selectedUsers),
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
                                            value: selectedIds.length == userList.length,
                                            onChanged: (value) {
                                              selectedIds.clear();
                                              selectedUsers.clear();
                                              if (value == true) {
                                                userList.forEach((element) {
                                                  element.isSelected = true;
                                                  selectedIds.add(element.userMasterID);
                                                  selectedUsers.add('${element.displayNameWithCodeAndNumber}');
                                                });
                                              } else {
                                                userList.forEach((element) {
                                                  element.isSelected = false;
                                                });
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
                                              selectedUsers.add('${userList[index].displayNameWithCodeAndNumber}');
                                            } else {
                                              selectedIds.remove(userList[index].userMasterID);
                                              selectedUsers.remove(userList[index].displayNameWithCodeAndNumber);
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
                                            selectedUsers = [userList[index].displayNameWithCodeAndNumber!];
                                            Navigator.pop(
                                              context,
                                              FilterUserData(selectedIds, selectedUsers),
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
                                                    selectedUsers
                                                        .add('${userList[index].displayNameWithCodeAndNumber}');
                                                  } else {
                                                    selectedIds.remove(userList[index].userMasterID);
                                                    selectedUsers.remove(userList[index].displayNameWithCodeAndNumber);
                                                  }
                                                  setState(() {});
                                                },
                                              ),
                                            ],
                                            Expanded(
                                              child: ListTile(
                                                title: Text(
                                                  "${userList[index].displayNameWithCodeAndNumber} ",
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
        String name = "${item.displayNameWithCodeAndNumber}".toLowerCase();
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
