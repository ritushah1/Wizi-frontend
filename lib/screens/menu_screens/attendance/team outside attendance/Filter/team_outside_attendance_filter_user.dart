import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/dashboardteam_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class SelectTeamOutsideEmployeeScreen extends StatefulWidget {
  final String? cmpid;
  const SelectTeamOutsideEmployeeScreen({Key? key, this.cmpid}) : super(key: key);

  @override
  _SelectTeamOutsideEmployeeScreenState createState() => _SelectTeamOutsideEmployeeScreenState();
}

class _SelectTeamOutsideEmployeeScreenState extends State<SelectTeamOutsideEmployeeScreen> {
  bool _loading = false;
  final List<Data> _userList = [];
  List<Data> duplicateList = [];
  List<int?> selectedIds = [];
  List<String> selectedUsers = [];
  String? compnyid;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });

      await loadmyteam();
    });
  }

  loadmyteam() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userid') ?? '';
      String url = AppColors.baseURL + 'reportTo/v2/reportstowithoutchild';

      await Network().getDashboardTeam(url).then((resp) {
        if (resp.status == 200) {
          _userList.clear();
          duplicateList.clear();
          resp.data?.forEach((element) {
            if (element.userMasterID.toString() != userId.toString()) {
              _userList.add(element);
              duplicateList.add(element);
            }
          });

          for (int i = 0; i < _userList.length; i++) {
            selectedIds.forEach((element) {
              if (_userList[i].employee?.displayName == element) {
                _userList[i].isSelected = true;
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
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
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
            "Select Employee",
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
        ),
        body: Stack(
          children: <Widget>[
            Column(
              children: <Widget>[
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
                  child: _userList.isNotEmpty
                      ? ListView.separated(
                          shrinkWrap: true,
                          itemCount: _userList.length,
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
                              child: ListTile(
                                  onTap: () {
                                    Map data = {
                                      "userId": _userList[index].userMasterID,
                                      "userName": "${_userList[index].employee?.displayName} "
                                    };
                                    Navigator.pop(context, data);
                                  },
                                  title: Text(
                                    "${_userList[index].employee?.displayName} ${_userList[index].employee!.userNumber!.isNotEmpty ? "(${_userList[index].employee?.userNumber})" : ""}",
                                    style: setTitleStyle(context),
                                  )),
                            );
                          },
                        )
                      : _loading
                          ? Visibility(visible: _loading, child: loadingProgressbar())
                          : const EmptyWidget(msg: "Employee not found"),
                )
              ],
            ),
          ],
        ));
  }

  void filterSearchResults(String query) {
    List<Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);
    if (query.length > 0) {
      List<Data> dummyListData = <Data>[];
      dummySearchList.forEach((item) {
        String name = "${item.employee?.displayName}".toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        _userList.clear();
        _userList.addAll(dummyListData);
      });
      return;
    } else {
      _userList.clear();
      _userList.addAll(duplicateList);
      setState(() {});
    }
  }
}
