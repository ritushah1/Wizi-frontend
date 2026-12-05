import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/models/misc/dropdown_user_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';

class AttendanceUsers {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  AttendanceUsers(this.selectedIds, this.selectedUsers);
}

class UserReportFilterScreen extends StatefulWidget {
  final bool isMultiple;
  final String? cmpId;
  final String? projectID;
  final String? skillCategory;
  final String? salarytype;
  final String? employmentType;
  final String? userStatus;
  final List<int?> departmentIds;
  final List<int?> designationIds;
  final List<int?> divisionIds;
  final List<int?> workingAreaIds;
  final List<int?> workingLocationIds;
  final List<int?> branchIds;
  final List<String> employmentTypeIds;
  final List<int?> reportingUserMasterIds;

  const UserReportFilterScreen(
      {super.key,
      this.cmpId,
      required this.departmentIds,
      required this.branchIds,
      this.designationIds = const [],
      this.divisionIds = const [],
      this.workingAreaIds = const [],
      this.workingLocationIds = const [],
      this.reportingUserMasterIds = const [],
      this.employmentType,
      this.projectID,
      this.skillCategory,
      this.salarytype,
      this.isMultiple = true,
      this.userStatus,
      this.employmentTypeIds = const []});

  @override
  State<UserReportFilterScreen> createState() => _UserReportFilterScreenState();
}

class _UserReportFilterScreenState extends State<UserReportFilterScreen> {
  bool _loading = false;
  final List<Data> userList = [];
  List<Data> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  bool isMultiSelect = false;
  bool isFromExpense = false;

  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  loadUserData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      final args = ModalRoute.of(context)!.settings.arguments;
      if (args != null) {
        if (args.toString() == "FromExpense") {
          isFromExpense = true;
        } else {
          isMultiSelect = true;
          AttendanceUsers data = args as AttendanceUsers;
          selectedIds = data.selectedIds;
          selectedUsers = data.selectedUsers;
        }
      }
      String url = "${AppColors.baseURL}$allCompanyWiseUsersDropdownUrl";

      Map req = {
        paramCompanyMasterId: widget.cmpId,
        paramBranchMasterID: widget.branchIds.isEmpty || widget.branchIds.contains(null) ? "" : widget.branchIds,
      };
      if (widget.departmentIds.isNotEmpty && !widget.departmentIds.contains(null)) {
        req['departmentID'] = widget.departmentIds;
      }
      if (widget.employmentTypeIds.isNotEmpty && !widget.employmentTypeIds.contains(null)) {
        req['employmentType'] = widget.employmentTypeIds;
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
      if (widget.reportingUserMasterIds.isNotEmpty && !widget.reportingUserMasterIds.contains(null)) {
        req['repoteeUserMasterID'] = widget.reportingUserMasterIds;
      }
      if (widget.employmentType != null) {
        req["employmentType"] = widget.employmentType;
      }
      if (widget.projectID != null) {
        req["projectID"] = widget.projectID;
      }
      if (widget.salarytype != null) {
        req["salarytype"] = widget.salarytype;
      }
      if (widget.skillCategory != null) {
        req["skillCategory"] = widget.skillCategory;
      }
      if (widget.workingLocationIds.isNotEmpty && !widget.workingLocationIds.contains(null)) {
        if (widget.workingLocationIds.length == 1) {
          req["workingLocationID"] = widget.workingLocationIds.first;
        } else {
          req["workingLocationID"] = widget.workingLocationIds;
        }
      }
      if (widget.userStatus?.isNotEmpty == true) {
        final statusMap = {
          "Active": 1,
          "Deactive": 0,
        };

        final mappedStatus = statusMap[widget.userStatus];
        if (mappedStatus != null) {
          req['status'] = mappedStatus;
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
            visible: selectedIds.isNotEmpty,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  AttendanceUsers(selectedIds, selectedUsers),
                );
              },
            ),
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
                if (widget.isMultiple)
                  userList.isNotEmpty
                      ? Padding(
                          padding: const EdgeInsets.only(left: 15, top: 5),
                          child: Row(
                            children: [
                              Checkbox(
                                value: userList.length == selectedIds.length,
                                onChanged: (value) {
                                  setState(() {
                                    selectedIds.clear();
                                    selectedUsers.clear();
                                    if (value!) {
                                      userList.forEach((user) {
                                        user.isSelected = true;
                                        selectedIds.add(user.userMasterID);
                                        selectedUsers.add(user.displayNameWithCodeAndNumber.toString());
                                      });
                                    } else {
                                      userList.forEach((user) {
                                        user.isSelected = false;
                                      });
                                    }
                                  });
                                },
                              ),
                              Text(
                                "Select All",
                                style: setTitleStyle(context),
                              ),
                            ],
                          ),
                        )
                      : Container(),
                if (widget.isMultiple)
                  userList.isNotEmpty
                      ? const Divider(
                          thickness: 1.5,
                        )
                      : Container(),
                Expanded(
                  child: _loading
                      ? const Center(child: CircularProgressIndicator())
                      : userList.isEmpty
                          ? const EmptyWidget(msg: "Data not found!!")
                          : ListView.separated(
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
                                      setState(() {
                                        final isSelected = userList[index].isSelected;
                                        if (widget.isMultiple) {
                                          userList[index].isSelected = !isSelected;
                                          if (!isSelected) {
                                            selectedIds.add(userList[index].userMasterID);
                                            selectedUsers.add('${userList[index].displayNameWithCodeAndNumber}');
                                          } else {
                                            selectedIds.remove(userList[index].userMasterID);
                                            selectedUsers.remove(userList[index].displayNameWithCodeAndNumber);
                                          }
                                        } else {
                                          userList.forEach((element) => element.isSelected = false);
                                          selectedIds.clear();
                                          selectedUsers.clear();

                                          userList[index].isSelected = true;
                                          selectedIds.add(userList[index].userMasterID);
                                          selectedUsers.add('${userList[index].displayNameWithCodeAndNumber}');

                                          Navigator.pop(
                                            context,
                                            AttendanceUsers(selectedIds, selectedUsers),
                                          );
                                        }
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        if (widget.isMultiple)
                                          Checkbox(
                                            value: userList[index].isSelected,
                                            onChanged: (value) {
                                              if (value == true) {
                                                userList[index].isSelected = true;
                                                selectedIds.add(userList[index].userMasterID);
                                                selectedUsers.add('${userList[index].displayNameWithCodeAndNumber}');
                                              } else {
                                                userList[index].isSelected = false;
                                                selectedIds.remove(userList[index].userMasterID);
                                                selectedUsers.remove(userList[index].displayNameWithCodeAndNumber);
                                              }
                                              setState(() {});
                                            },
                                          ),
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
            ),
    );
  }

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
