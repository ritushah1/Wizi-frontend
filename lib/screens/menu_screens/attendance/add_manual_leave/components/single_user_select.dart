import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/models/EmployeeListModel.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:intl/intl.dart';

class SingleUser {
  final int? selectedId;
  final String? selectedUser;

  SingleUser(this.selectedId, this.selectedUser);
}

class SingleUserSelectScreen extends StatefulWidget {
  final int? branchId;

  SingleUserSelectScreen({Key? key, required this.branchId}) : super(key: key);

  @override
  State<SingleUserSelectScreen> createState() => _SingleUserSelectScreenState();
}

class _SingleUserSelectScreenState extends State<SingleUserSelectScreen> {
  bool _loading = false;
  final List<Data> userList = [];
  List<Data> duplicateList = [];
  int? selectedId;
  String? selectedUser;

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
      String url = AppColors.baseURL + getEmployeeListApi;
      DateTime now = DateTime.now();

      // Format the date and time
      String formattedDate = DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'").format(now);

      Map req = {
        "date": formattedDate,
        paramBranchMasterID: widget.branchId ?? '',
      };

      await Network().getEmployeeListModel(url, jsonEncode(req)).then((resp) {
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
                                  Expanded(
                                    child: ListTile(
                                      onTap: () {
                                        selectedId = userList[index].userMasterID;
                                        selectedUser = userList[index].displayName;
                                        Navigator.pop(
                                          context,
                                          SingleUser(selectedId, selectedUser),
                                        );
                                      },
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
