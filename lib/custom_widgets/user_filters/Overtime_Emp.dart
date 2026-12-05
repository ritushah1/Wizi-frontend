import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import '../../../base/app_colors.dart';
import '../../../base/constants.dart';
import '../../../network/network.dart';
import '../../base/common_methods.dart';
import '../../base/session_expire_alert.dart';
import '../../main.dart';
import '../../models/menu/overtime/OverTimeEMP_Model.dart';
import '../../responsive_ui/responsive_ui.dart';

class Overtimeuser {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  Overtimeuser(this.selectedIds, this.selectedUsers);
}

class OvertimeEmp extends StatefulWidget {
  final String? cmpid;
  final String? branchId;
  final bool? isMultiple;

  const OvertimeEmp({super.key, this.cmpid, this.branchId, this.isMultiple});

  @override
  State<OvertimeEmp> createState() => _OvertimeEmpState();
}

class _OvertimeEmpState extends State<OvertimeEmp> {
  bool _loading = false;
  final List<OverTimeEmpName> userList = [];
  List<OverTimeEmpName> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  bool isMultiSelect = false;
  bool isFromExpense = false;
  bool selectAllUser = false;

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
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? UserId = prefs.getString("userid");

      final args = ModalRoute.of(context)!.settings.arguments;
      if (args != null) {
        if (args.toString() == "FromExpense") {
          isFromExpense = true;
        } else {
          isMultiSelect = true;
          Overtimeuser data = args as Overtimeuser;
          selectedIds = data.selectedIds;
          selectedUsers = data.selectedUsers;
        }
      }
      String url = AppColors.baseURL + "authorizationRequest/v1/overtimeAuthoriedUser";

      Map req = {
        "companyMasterID": widget.cmpid,
        "branchMasterID": widget.branchId,
        "userMasterID": UserId
      };


      await Network().OvertimeEMP(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          print(args.runtimeType); // Add this line to check the type of args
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
          customToast(resp.message!);
        }
      }).catchError((e) {
        debugPrint(e.toString());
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
          setActionIconStyle(
            context,
            icon: Icons.check,
            onTap: () {
              Navigator.pop(
                context,
                Overtimeuser(selectedIds, selectedUsers),
              );
            },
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
                    : userList.isEmpty
                        ? const EmptyWidget(msg: "Data not found!!")
                        : Column(
                            children: [
                              Visibility(
                                visible: widget.isMultiple!,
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
                                                  selectedUsers.add('${userList[index].userName}');
                                                } else {
                                                  userList[index].isSelected = false;
                                                  selectedIds.remove(userList[index].userMasterID);
                                                  selectedUsers.remove(userList[index].userName);
                                                }
                                                setState(() {});
                                              },
                                            ),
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
    List<OverTimeEmpName> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<OverTimeEmpName> dummyListData = <OverTimeEmpName>[];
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
