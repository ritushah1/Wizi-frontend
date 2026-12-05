import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/models/misc/dropdown_user_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/main.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';

class SingleFilterUser {
  final int? selectedId;
  final String? selectedUser;

  SingleFilterUser(this.selectedId, this.selectedUser);
}

class GatePassSingleUserFilter extends StatefulWidget {
  final String? cmpid;
  final List<int?> departmentIds;
  final List<int?> branchIds;

  const GatePassSingleUserFilter({super.key, this.cmpid, required this.departmentIds, required this.branchIds});

  @override
  State<GatePassSingleUserFilter> createState() => _GatePassSingleUserFilterState();
}

class _GatePassSingleUserFilterState extends State<GatePassSingleUserFilter> {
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
      String url = "${AppColors.baseURL}$allCompanyWiseUsersDropdownUrl";

      Map req = {
        paramCompanyMasterId: widget.cmpid,
        paramBranchMasterID: widget.branchIds.isEmpty || widget.branchIds.contains(null) ? "" : widget.branchIds,
        "departmentID": widget.departmentIds.isEmpty || widget.departmentIds.contains(null) ? "" : widget.departmentIds,
      };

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
                                  Expanded(
                                    child: ListTile(
                                      onTap: () {
                                        selectedId = userList[index].userMasterID;
                                        selectedUser = userList[index].displayNameWithCodeAndNumber;
                                        Navigator.pop(
                                          context,
                                          SingleFilterUser(selectedId, selectedUser),
                                        );
                                      },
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
