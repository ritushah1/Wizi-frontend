import 'package:flutter/material.dart';
import 'package:hrms/models/dashboardteam_model.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../main.dart';

import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';

class TeamUsers {
  final List<int?> selectedIds;
  final List<String> selectedUsers;

  TeamUsers(this.selectedIds, this.selectedUsers);
}

class TeamEmpBox extends StatefulWidget {
  final List<int?>? excludeIds;
  final bool showCurrentUser;
  const TeamEmpBox({super.key, this.excludeIds, this.showCurrentUser = false});

  @override
  State<TeamEmpBox> createState() => _TeamEmpBoxState();
}

class _TeamEmpBoxState extends State<TeamEmpBox> {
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
          TeamUsers data = args as TeamUsers;
          selectedIds = data.selectedIds;
          selectedUsers = data.selectedUsers;
        }
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = AppColors.baseURL + "reportTo/v2/reportstowithoutchild";
      await Network().getuserListteam(url).then((resp) {
        if (resp.status == 200) {
          userList.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            if (widget.showCurrentUser || element.userMasterID.toString() != userId.toString()) {
              if (widget.excludeIds == null || !widget.excludeIds!.contains(element.userMasterID)) {
                userList.add(element);
                duplicateList.add(element);
              }
            }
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
                TeamUsers(selectedIds, selectedUsers),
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
                  border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15.0)))),
            ),
          ),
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
                                        selectedUsers.add('${userList[index].employee!.displayName}');
                                      } else {
                                        userList[index].isSelected = false;
                                        selectedIds.remove(userList[index].userMasterID);
                                        selectedUsers.remove(userList[index].employee!.displayName);
                                      }
                                      setState(() {});
                                    },
                                  ),
                                  Expanded(
                                    child: ListTile(
                                      title: Text(
                                        "${userList[index].employee!.displayName} ",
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
    List<Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);

    if (query.length > 0) {
      List<Data> dummyListData = <Data>[];
      dummySearchList.forEach((item) {
        String name = "${item.employee!.displayName}".toLowerCase();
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
