import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/EmployeeListModel.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../base/app_colors.dart';
import '../../base/constants.dart';
import '../../network/network.dart';

class FilterRegisterUserData {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  FilterRegisterUserData(this.selectedIds, this.selectedUsers);
}

class RegisterUserFilter extends StatefulWidget {
  final String? cmpId;
  final bool isMultiple;
  final String? branchId;

  const RegisterUserFilter(
      {super.key,
      this.cmpId,
      this.isMultiple = true,
      this.branchId,});

  @override
  State<RegisterUserFilter> createState() => _RegisterUserFilterState();
}

class _RegisterUserFilterState extends State<RegisterUserFilter> {
  bool _loading = false;
  final List<Data> userList = [];
  List<Data> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  bool isMultiSelect = false;
  bool selectAllUser = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await loadUserData();
    });
  }

  loadUserData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userid') ?? '';
      String url = AppColors.baseURL + resignationUserUrl;

      Map req = {
        paramCompanyMasterId: int.parse(widget.cmpId!),
        paramBranchMasterID: widget.branchId == null ? "" : widget.branchId,
        "authPersonid": userId
      };

      await Network.postRequest<EmployeeListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => EmployeeListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          userList.clear();
          duplicateList.clear();

          resp.data?.forEach((element) {
            userList.add(element);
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
        if (mounted) debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        customToast(e.toString());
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
            visible: userList.isNotEmpty && widget.isMultiple,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  FilterRegisterUserData(selectedIds, selectedUsers),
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
                          borderRadius: BorderRadius.all(Radius.circular(15.0)))),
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
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5.0, horizontal: 15.0),
                                      child: Row(
                                        children: [
                                          Checkbox(
                                            value: selectAllUser,
                                            onChanged: (value) {
                                              if (value == true) {
                                                userList.forEach((element) {
                                                  element.isSelected = true;
                                                  selectedIds.add(element.userMasterID);
                                                  selectedUsers.add('${element.userName}');

                                                });
                                              } else {
                                                userList.forEach((element) {
                                                  element.isSelected = false;
                                                  selectedIds.remove(element.userMasterID);
                                                    selectedUsers.remove('${element.userName}');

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
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5.0, horizontal: 15.0),
                                      child: GestureDetector(
                                        onTap: () {
                                          if (widget.isMultiple == true) {
                                            userList[index].isSelected =
                                                !userList[index].isSelected;
                                            if (userList[index].isSelected) {
                                              selectedIds.add(userList[index].userMasterID);
                                                selectedUsers.add('${userList[index].userName}');

                                            } else {
                                              selectedIds.remove(userList[index].userMasterID);
                                                selectedUsers.remove(userList[index].userName);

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
                                              selectedUsers = [userList[index].userName!];

                                            Navigator.pop(
                                              context,
                                              FilterRegisterUserData(selectedIds, selectedUsers),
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
                                                          .add('${userList[index].userName}');

                                                  } else {
                                                    selectedIds
                                                        .remove(userList[index].userMasterID);
                                                      selectedUsers
                                                          .remove(userList[index].userName);

                                                  }
                                                  setState(() {});
                                                },
                                              ),
                                            ],
                                            Expanded(
                                              child: ListTile(
                                                title: Text(
                                                  "${userList[index].userName} ",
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
                        : Visibility(
                            visible: !_loading, child: const EmptyWidget(msg: "No user available")),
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
        String name = "${item.userName}".toLowerCase();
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
