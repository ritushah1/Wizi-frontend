import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:hrms/custom_widgets/common_filter/common_filter_with_date_and_auth.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/roles/view_role.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/org/user_permission/user_permission_list_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';

import 'add_user_permission.dart';

class UserPermissionListScreen extends StatefulWidget {
  @override
  State<UserPermissionListScreen> createState() => _UserPermissionListScreenState();
}

class _UserPermissionListScreenState extends State<UserPermissionListScreen> {
  bool _loading = false;
  List<Data> dataList = [];
  var scrollController = ScrollController();
  int totalCount = 0;
  int _page = 1;
  bool isAdd = false;
  bool isEdit = false;
  bool isDelete = false;
  bool isView = false;
  List<int?> userIds = [];
  var companyId;

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await checkConnection();
      } else {
        connectionToast(context);
      }
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          _page += 1;
        });
        await loadData();
      } else {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  checkConnection() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      companyId = preferences.getInt('companyId');
      await _loadPermissionData();
      await loadData();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        scrollController = ScrollController()..addListener(pagination);
      });
    } else {
      setState(() {
        _loading = false;
      });
      customToast(AppColors.connectError);
    }
  }

  _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((value) {
          if (value.formName == "UserPermission") {
            if (value.operationName!.contains(createPermission)) {
              setState(() {
                isAdd = true;
              });
            }
            if (value.operationName!.contains(editPermission)) {
              setState(() {
                isEdit = true;
              });
            }
            if (value.operationName!.contains(viewPermission)) {
              setState(() {
                isView = true;
              });
            }
            if (value.operationName!.contains(deletePermission)) {
              setState(() {
                isDelete = true;
              });
            }
          }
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
      if (mounted)
        setState(() {
          _loading = false;
        });
      if (mounted) customToast(e.toString());
    });
  }

  loadData() async {
    setState(() {
      _loading = true;
    });
    String url = AppColors.baseURL + 'roleMaster/v1/listUserPermission';

    Map req = {paramCompanyMasterId: companyId, "limit": 10, "page": _page, "userMasterID": userIds};

    Network().userPermissionList(url, jsonEncode(req)).then(
      (response) {
        if (response.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }
          totalCount = response.totalcount!;
          response.data!.forEach((element) {
            dataList.add(element);
          });

          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
        }
      },
    ).catchError((e) {
      if (mounted)
        setState(() {
          _loading = false;
        });
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'User Permission',
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: IconThemeData(
          size: responsiveUi().adjustWidth(width) * 0.060,
          color: Colors.white,
        ),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.filter_alt_sharp,
            onTap: () async {
              var result = await checkConnectivity();
              if (result) {
                var data = await showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (BuildContext context) => AlertDialog(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  "User Permission Filter",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                          content: const CommonFilterWithDateAndAuth(
                            showPayrollFreq: false,
                          ),
                        ));
                print(data);
                if (data != null) {
                  companyId = data['company'];
                  userIds = data['user'];
                  if (mounted)
                    setState(() {
                      _loading = true;
                      _page = 1;
                    });
                  dataList.clear();
                  await loadData();
                }
              } else {
                setState(() {
                  _loading = false;
                });
                customToast(AppColors.connectError);
              }
            },
          ),
          Visibility(
            visible: isAdd,
            child: setActionIconStyle(
              context,
              icon: Icons.add,
              onTap: () async {
                var data = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddUserPermission(),
                    ));
                if (data == true) {
                  _page = 1;
                  totalCount = 0;
                  setState(() {
                    _loading = true;
                  });
                  await loadData();
                }
              },
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          dataList.isEmpty && !_loading && isView
              ? const EmptyWidget(msg: "data not found")
              : Visibility(
                  visible: isView,
                  child: Column(
                    children: [
                      Expanded(
                          child: ListView.builder(
                        controller: scrollController,
                        shrinkWrap: true,
                        itemCount: dataList.length,
                        itemBuilder: (context, index) {
                          return userPermission(index);
                        },
                      ))
                    ],
                  ),
                ),
          Visibility(
              visible: !isView && !_loading,
              child: const EmptyWidget(msg: 'You have no permission to access the user permission data!')),
          Visibility(
              visible: _loading,
              child: const Center(
                child: CircularProgressIndicator(),
              )),
        ],
      ),
    );
  }

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: responsiveUi().adjustHeight(height) * 0.01,
        horizontal: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        children: [
          Image.asset(
            image,
            width: responsiveUi().IncreaseWidth(width) * 0.05,
            fit: BoxFit.cover,
            errorBuilder: (context, obj, stacktrace) {
              return const Icon(Icons.error);
            },
          ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: MediaQuery.of(context).size.width * 0.015,
            ),
            child: Text(
              "$title :",
              style: setTitleStyle(context),
            ),
          ),
          Expanded(
              child: Text(
            "$value",
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          )),
        ],
      ),
    );
  }

  Widget userPermission(int index) {
    double width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        countWidget(index, totalCount, context),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Container(
            decoration: primaryDecoration(),
            padding: EdgeInsets.only(
              top: width * 0.01,
              left: width * 0.02,
              bottom: width * 0.01,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Image.asset(
                        'assets/images/customer.png',
                        width: responsiveUi().IncreaseWidth(width) * 0.08,
                        fit: BoxFit.cover,
                        errorBuilder: (context, obj, stacktrace) {
                          return const Icon(Icons.error);
                        },
                      ),
                    ),
                    Flexible(
                      child: Wrap(
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(dataList[index].displayName ?? "", style: setTitleStyle(context)),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => UserInfoScreen(
                                        userId: dataList[index].userMasterID,
                                      ),
                                    ),
                                  );
                                },
                                child: const Icon(
                                  Icons.info_outline,
                                  color: AppColors.infoIconColor,
                                ),
                              ),
                            ],
                          ),
                          Text(dataList[index].userNumber ?? "", style: setTitleStyle(context)),
                        ],
                      ),
                    ),
                  ],
                ),
                const Divider(
                  thickness: 1,
                ),
                _getField('assets/images/project.png', 'Role', getEmployeeRole(dataList[index])),
                _getField('assets/images/businessman.png', 'Assigned By', getEmployeeCreateBy(dataList[index])),
                Visibility(
                  visible: isView,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        KElevatedBtn(
                          onPressed: () async {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ViewRoleScreen(
                                    getRoleMasterId(dataList[index]),
                                    fromUserPermission: true,
                                  ),
                                ));
                          },
                          btnText: 'View Permission',
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        paddingWidget(index, totalCount)
      ],
    );
  }

  String getEmployeeRole(Data details) {
    Data? userMaster = details;

    if (userMaster.userRoles == null ||
        userMaster.userRoles!.isEmpty ||
        userMaster.userRoles?.first.roleMaster == null ||
        userMaster.userRoles?.first.roleMaster?.roleName == null ||
        userMaster.userRoles?.first.roleMaster?.roleName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.userRoles!.first.roleMaster!.roleName!;
    }
  }

  String getEmployeeCreateBy(Data details) {
    Data? userMaster = details;

    if (userMaster.userRoles == null ||
        userMaster.userRoles!.isEmpty ||
        userMaster.userRoles?.first.createByUser == null ||
        userMaster.userRoles?.first.createByUser?.displayName == null ||
        userMaster.userRoles?.first.createByUser?.displayName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.userRoles!.first.createByUser!.displayName!;
    }
  }

  int? getRoleMasterId(Data details) {
    Data? userMaster = details;

    if (userMaster.userRoles == null ||
        userMaster.userRoles!.isEmpty ||
        userMaster.userRoles?.first.roleMasterID == null) {
      return null;
    } else {
      return userMaster.userRoles?.first.roleMasterID;
    }
  }
}
