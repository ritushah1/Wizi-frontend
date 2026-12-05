import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/models/misc/dropdown_user_model.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../main.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';

class MultipleUserData {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  MultipleUserData(this.selectedIds, this.selectedUsers);
}

class MultipleUserFilter extends StatefulWidget {
  final String? cmpid;
  final List<int?> departmentIds;
  final List<int?> branchIds;
  const MultipleUserFilter({super.key, this.cmpid, this.departmentIds = const [], this.branchIds = const []});

  @override
  State<MultipleUserFilter> createState() => _MultipleUserFilterState();
}

class _MultipleUserFilterState extends State<MultipleUserFilter> {
  bool _loading = false;

  List<Data> userLists = [];
  List<Data> duplicateList = [];

  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  bool isFromExpense = false;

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
      String url = "${AppColors.baseURL}$allCompanyWiseUsersDropdownUrl";

      Map req = {
        "companyMasterID": widget.cmpid,
        "branchMasterID": widget.branchIds.isEmpty || widget.branchIds.contains(null) ? "" : widget.branchIds,
        "departmentID": widget.departmentIds.isEmpty || widget.departmentIds.contains(null) ? "" : widget.departmentIds,
      };

      await Network.postRequest<DropDownUserModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => DropDownUserModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          userLists.clear();
          duplicateList.clear();

          resp.data?.forEach((element) {
            userLists.add(element);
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
      connectionToast(context);
    }
  }

  bool selectAllUser = false;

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
            visible: userLists.isNotEmpty,
            child: setActionIconStyle(
              context,
              icon: Icons.check,
              onTap: () {
                Navigator.pop(
                  context,
                  MultipleUserData(selectedIds, selectedUsers),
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
                    : userLists.isEmpty
                        ? const EmptyWidget(msg: 'No users found')
                        : Column(
                            children: [
                              Visibility(
                                visible: userLists.isNotEmpty,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 5.0, horizontal: 15.0),
                                  child: Row(
                                    children: [
                                      Checkbox(
                                        value: selectAllUser,
                                        onChanged: (value) {
                                          if (value == true) {
                                            userLists.forEach((element) {
                                              element.isSelected = true;
                                              selectedIds.add(element.userMasterID);
                                              selectedUsers.add('${element.displayNameWithCodeAndNumber}');
                                            });
                                          } else {
                                            userLists.forEach((element) {
                                              element.isSelected = false;
                                              selectedIds.remove(element.userMasterID);
                                              selectedUsers.remove('${element.displayNameWithCodeAndNumber}');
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
                              ),
                              Visibility(
                                visible: userLists.isNotEmpty,
                                child: const Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20.0),
                                  child: Divider(
                                    thickness: 2,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: ListView.separated(
                                  shrinkWrap: true,
                                  itemCount: userLists.length,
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
                                            userLists[index].isSelected = !(userLists[index].isSelected);
                                            if (userLists[index].isSelected) {
                                              selectedIds.add(userLists[index].userMasterID);
                                              selectedUsers.add('${userLists[index].displayNameWithCodeAndNumber}');
                                            } else {
                                              selectedIds.remove(userLists[index].userMasterID);
                                              selectedUsers.remove(userLists[index].displayNameWithCodeAndNumber);
                                            }

                                            setState(() {});
                                          },
                                          child: Row(
                                            children: [
                                              Checkbox(
                                                value: userLists[index].isSelected,
                                                onChanged: (value) {
                                                  userLists[index].isSelected = value ?? false;
                                                  if (userLists[index].isSelected) {
                                                    selectedIds.add(userLists[index].userMasterID);
                                                    selectedUsers
                                                        .add('${userLists[index].displayNameWithCodeAndNumber}');
                                                  } else {
                                                    selectedIds.remove(userLists[index].userMasterID);
                                                    selectedUsers.remove(userLists[index].displayNameWithCodeAndNumber);
                                                  }
                                                  setState(() {});
                                                },
                                              ),
                                              Expanded(
                                                child: ListTile(
                                                  title: Text(
                                                    "${userLists[index].displayNameWithCodeAndNumber} ",
                                                    style: setTitleStyle(context),
                                                  ),
                                                ),
                                              )
                                            ],
                                          )),
                                    );
                                  },
                                ),
                              ),
                            ],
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
        String name = "${item.displayNameWithCodeAndNumber}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        userLists.clear();
        userLists.addAll(dummyListData);
      });
      return;
    } else {
      userLists.clear();
      userLists.addAll(duplicateList);
      setState(() {});
    }
  }
}
