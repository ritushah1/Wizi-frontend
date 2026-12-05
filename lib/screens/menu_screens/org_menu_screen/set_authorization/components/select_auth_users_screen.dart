import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';

import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/models/penalty/penalty_user_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';

class AuthUsers {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  AuthUsers(this.selectedIds, this.selectedUsers);
}

class SelectAuthUsersScreen extends StatefulWidget {
  final String? cmpid;
  final int authorizationMasterID;
  final String branchId;

  const SelectAuthUsersScreen(
      {super.key, this.cmpid, required this.authorizationMasterID, required this.branchId});

  @override
  State<SelectAuthUsersScreen> createState() => _SelectAuthUsersScreenState();
}

class _SelectAuthUsersScreenState extends State<SelectAuthUsersScreen> {
  bool _loading = false;
  final List<PenaltyUser> userList = [];
  List<PenaltyUser> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  bool isMultiSelect = false;
  bool isFromExpense = false;
  bool selectAll = false;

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
          AuthUsers data = args as AuthUsers;
          selectedIds = data.selectedIds;
          selectedUsers = data.selectedUsers;
        }
      }

      String url = AppColors.baseURL + "AuthorizationDetails/v1/nonauthorizeduser";

      Map req = {
        paramCompanyMasterId: widget.cmpid,
        paramBranchMasterID: widget.branchId,
        "authorizationMasterID": widget.authorizationMasterID,
      };

      await Network.postRequest<PenaltyUserModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => PenaltyUserModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          print(args.runtimeType);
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
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast();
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
          setActionIconStyle(
            context,
            icon: Icons.check,
            onTap: () {
              Navigator.pop(
                context,
                AuthUsers(selectedIds, selectedUsers),
              );
            },
          ),
        ],
      ),
      body: Column(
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
          userList.isNotEmpty
              ? Padding(
                  padding: const EdgeInsets.only(left: 15, top: 5),
                  child: Row(
                    children: [
                      Checkbox(
                        value: selectAll,
                        onChanged: (value) {
                          setState(() {
                            selectAll = value!;
                            if (selectAll) {
                              selectedIds.clear();
                              selectedUsers.clear();
                              userList.forEach((user) {
                                user.isSelected = true;
                                selectedIds.add(user.userMasterID);
                                selectedUsers.add(user.displayName.toString());
                              });
                            } else {
                              userList.forEach((user) {
                                user.isSelected = false;
                              });
                              selectedIds.clear();
                              selectedUsers.clear();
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
                                userList[index].isSelected;
                              },
                              child: Row(
                                children: [
                                  Checkbox(
                                    value: userList[index].isSelected,
                                    onChanged: (value) {
                                      if (value == true) {
                                        userList[index].isSelected = true;
                                        selectedIds.add(userList[index].userMasterID);
                                        selectedUsers.add('${userList[index].displayName}');
                                      } else {
                                        userList[index].isSelected = false;
                                        selectedIds.remove(userList[index].userMasterID);
                                        selectedUsers.remove(userList[index].displayName);
                                      }
                                      setState(() {});
                                    },
                                  ),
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
                      ),
          ),
        ],
      ),
    );
  }

  //
  void filterSearchResults(String query) {
    List<PenaltyUser> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<PenaltyUser> dummyListData = <PenaltyUser>[];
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
