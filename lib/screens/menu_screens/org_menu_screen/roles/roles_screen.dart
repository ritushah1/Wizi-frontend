import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/roles/roles_master_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import 'package:hrms/screens/menu_screens/org_menu_screen/roles/view_role.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../custom_widgets/company_filter/singleCompanyFilter.dart';
import 'edit_role.dart';

class RolesMasterScreen extends StatefulWidget {
  @override
  State<RolesMasterScreen> createState() => _RolesMasterScreenState();
}

class _RolesMasterScreenState extends State<RolesMasterScreen> {
  bool _loading = true;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  bool hasNextPage = true;
  bool loadMore = false;
  ScrollController? scrollController;
  var FilterUrl;
  bool isAdd = false;
  bool isEdit = false;
  bool isView = false;
  @override
  void initState() {
    checkConnection();
    super.initState();
  }

  void pagination() async {
    if ((scrollController!.offset == scrollController!.position.maxScrollExtent) &&
        dataList.length < totalCount &&
        _loading == false &&
        loadMore == false &&
        hasNextPage == true) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          loadMore = true;
          _page += 1;
        });
        await loadData();
        setState(() {
          loadMore = false;
        });
      } else {
        connectionToast(context);
      }
    } else {
      if (dataList.length == totalCount) {
        setState(() {
          hasNextPage = false;
        });
      }
    }
  }

  @override
  void dispose() {
    scrollController?.removeListener(pagination);
    scrollController?.dispose();
    super.dispose();
  }

  int? companyId;
  checkConnection() async {
    scrollController = ScrollController()..addListener(pagination);

    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      companyId = prefs.getInt("companyId");
      await _loadPermissionData();
      await loadData();
      WidgetsBinding.instance.addPostFrameCallback((_) {});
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
          if (value.formName == "RoleMaster") {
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

  Future<RolesMasterModel>? Obj;
  Future<void> loadData() async {
    try {
      if (totalCount == 0) {
        if (mounted)
          setState(() {
            _loading = true;
          });
      }

      String url = AppColors.baseURL + 'roleMaster/v1/listRoleMaster';
      Map req = {paramCompanyMasterId: companyId, "page": _page, "limit": 10};

      Obj = Network().getRolesMaster(
        url,
        jsonEncode(req),
      );

      await Obj?.then((resp) async {
        if (resp.data == null && resp.data!.isEmpty) {
          setState(() {
            _loading = false;
          });
          return;
        }
        if (totalCount == 0) {
          dataList.clear();
          totalCount = resp.totalcount!;
        }
        resp.data?.forEach((data) async {
          dataList.add(data);
        });
        if (mounted)
          setState(() {
            _loading = false;
          });
      }).whenComplete(() {
        if (mounted)
          setState(() {
            _loading = false;
          });
      });
    } on SocketException {
      if (mounted)
        setState(() {
          _loading = false;
        });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Check Your Internet Connection',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    } catch (e) {
      if (mounted)
        setState(() {
          _loading = false;
        });
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Error occur while loading data!',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    }
  }

  Future refresh() async {
    var result = await checkConnectivity();
    if (result) {
      if (mounted)
        setState(() {
          loadMore = false;
          hasNextPage = true;
          _loading = true;
          _page = 1;
        });
      dataList.clear();
      await loadData();
    } else {
      setState(() {
        _loading = false;
      });
      customToast(AppColors.connectError);
    }
  }

  String formatIndianDate(String inputString) {
    // Parse the input string into a DateTime object
    DateTime dateTime = DateTime.parse(inputString);

    // Convert to Indian time zone
    DateTime indianDateTime = dateTime.toLocal();

    // Format the DateTime object to the desired string format
    String formattedDateTime = DateFormat('dd-MM-yyyy').format(indianDateTime);

    return formattedDateTime;
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Roles",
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
                              Text(
                                "Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                          content: const SingleCompanyFilter(),
                        ));

                if (data != null) {
                  companyId = data['id'];
                  if (mounted)
                    setState(() {
                      loadMore = false;
                      hasNextPage = true;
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
                var result = await checkConnectivity();
                if (result) {
                  var data = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => EditRolesMasterScreen(isAddRole: true, -1),
                      ));
                  if (data == true) {
                    _page = 1;
                    totalCount = 0;
                    setState(() {
                      _loading = true;
                      hasNextPage = true;
                      loadMore = false;
                    });
                    await loadData();
                  }
                } else {
                  connectionToast(context);
                }
              },
            ),
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : Stack(
              children: [
                dataList.isEmpty && !_loading && isView
                    ? const EmptyWidget(msg: "data not found")
                    : Visibility(
                        visible: isView,
                        child: Column(
                          children: [
                            Expanded(
                                child: RefreshIndicator(
                              onRefresh: refresh,
                              child: ListView.builder(
                                controller: scrollController,
                                shrinkWrap: true,
                                itemCount: dataList.length + 1,
                                itemBuilder: (context, index) {
                                  if (index == dataList.length) {
                                    return loadMore == true
                                        ? const Padding(
                                            padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                            child: Center(
                                              child: CircularProgressIndicator(),
                                            ),
                                          )
                                        : Column(
                                            crossAxisAlignment: CrossAxisAlignment.stretch,
                                            children: [
                                              if (dataList.length == totalCount)
                                                Container(
                                                  padding: const EdgeInsets.only(top: 10, bottom: 10),
                                                  child: const Center(
                                                    child: Text('You have fetched all the data',
                                                        style: TextStyle(color: Colors.grey)),
                                                  ),
                                                ),
                                            ],
                                          );
                                  }
                                  return Column(
                                    children: [
                                      countWidget(index, totalCount, context),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                        child: Dismissible(
                                          key: Key(dataList[index].toString()),
                                          direction: DismissDirection.endToStart,
                                          confirmDismiss: (direction) async {
                                            if (direction == DismissDirection.startToEnd) {
                                            } else if (direction == DismissDirection.endToStart) {
                                              if (isEdit) {
                                                var result = await checkConnectivity();
                                                if (result) {
                                                  final data = await Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) => EditRolesMasterScreen(
                                                                dataList[index].roleMasterID!,
                                                              )));
                                                  if (data != null) {
                                                    refresh();
                                                  }
                                                } else {
                                                  customToast(AppColors.connectError);
                                                }
                                              } else {
                                                customToast("You have no permission to Edit this data");
                                              }
                                            }
                                            return null;
                                          },
                                          background: Container(
                                            color: Colors.red,
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  SizedBox(
                                                    width: responsiveUi().IncreaseWidth(width) * 0.09,
                                                    child: Center(
                                                      child: Icon(
                                                        Icons.delete,
                                                        size: responsiveUi().adjustWidth(width) * 0.07,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                                                  SizedBox(
                                                    width: responsiveUi().IncreaseWidth(width) * 0.09,
                                                    child: Center(
                                                      child: Text(
                                                        'Delete',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: responsiveUi().adjustWidth(width) * 0.030,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                          secondaryBackground: Container(
                                            color: Colors.green,
                                            child: Padding(
                                              padding: const EdgeInsets.all(8.0),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                crossAxisAlignment: CrossAxisAlignment.end,
                                                children: [
                                                  SizedBox(
                                                    width: responsiveUi().IncreaseWidth(width) * 0.09,
                                                    child: Center(
                                                      child: Icon(
                                                        Icons.edit,
                                                        size: responsiveUi().adjustWidth(width) * 0.07,
                                                        color: Colors.white,
                                                      ),
                                                    ),
                                                  ),
                                                  SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                                                  SizedBox(
                                                    width: responsiveUi().IncreaseWidth(width) * 0.09,
                                                    child: Center(
                                                      child: Text(
                                                        'Edit',
                                                        style: TextStyle(
                                                          color: Colors.white,
                                                          fontSize: responsiveUi().adjustWidth(width) * 0.030,
                                                        ),
                                                        overflow: TextOverflow.ellipsis,
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                          child: Container(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: MediaQuery.of(context).size.width * 0.04,
                                            ),
                                            decoration: BoxDecoration(
                                              gradient: const LinearGradient(
                                                stops: [0.03, 0.02],
                                                colors: [
                                                  AppColors.primaryColor,
                                                  Colors.white,
                                                ],
                                              ),
                                              color: Colors.white,
                                              boxShadow: const [
                                                BoxShadow(
                                                  color: Colors.black26,
                                                  blurRadius: 8.0,
                                                  offset: Offset(0.0, 5.0),
                                                ),
                                              ],
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4),
                                              child: Column(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                    children: [
                                                      Flexible(
                                                        child: Row(
                                                          children: [
                                                            Padding(
                                                              padding:
                                                                  const EdgeInsets.only(top: 8.0, bottom: 8, right: 8),
                                                              child: Image.asset(
                                                                'assets/images/user_permission.png',
                                                                width: responsiveUi().IncreaseWidth(width) * 0.08,
                                                                fit: BoxFit.cover,
                                                                errorBuilder: (context, obj, stacktrace) {
                                                                  return const Icon(Icons.error);
                                                                },
                                                              ),
                                                            ),
                                                            Flexible(
                                                              child: Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: [
                                                                  Text(dataList[index].roleName ?? "",
                                                                      style: setTitleStyle(
                                                                        context,
                                                                      )),
                                                                  Text(
                                                                      '(${dataList[index].companyMasterCompanyName ?? ""})',
                                                                      style: setTitleStyle(
                                                                        context,
                                                                      )),
                                                                ],
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      Visibility(
                                                        visible: isAdd,
                                                        child: GestureDetector(
                                                          onTap: () async {
                                                            var result = await checkConnectivity();
                                                            if (result) {
                                                              var data = await Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                    builder: (context) => EditRolesMasterScreen(
                                                                      dataList[index].roleMasterID!,
                                                                      isClone: true,
                                                                    ),
                                                                  ));
                                                              if (data == true) {
                                                                _page = 1;
                                                                totalCount = 0;
                                                                setState(() {
                                                                  _loading = true;
                                                                  hasNextPage = true;
                                                                  loadMore = false;
                                                                });
                                                                await loadData();
                                                              }
                                                            } else {
                                                              connectionToast(context);
                                                            }
                                                          },
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                                borderRadius: BorderRadius.circular(15),
                                                                border: Border.all(color: Colors.blue)),
                                                            child: Padding(
                                                              padding: const EdgeInsets.symmetric(
                                                                  horizontal: 8.0, vertical: 4.0),
                                                              child: Text(
                                                                'Clone Role',
                                                                style:
                                                                    setTitleStyle(context).copyWith(color: Colors.blue),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const Divider(
                                                    thickness: 1,
                                                  ),
                                                  _getDoubleField(
                                                    "assets/images/roles_icon.png",
                                                    "Role Type",
                                                    dataList[index].roleType ?? '',
                                                    dataList[index].companyAccessType ?? '',
                                                  ),
                                                  _getField(
                                                    "assets/images/officer.png",
                                                    "Created by ",
                                                    dataList[index].createdByDisplayName!,
                                                  ),
                                                  _getField(
                                                    'assets/images/me.png',
                                                    "Updated  by ",
                                                    dataList[index].updatedByDisplayName!,
                                                  ),
                                                  Row(
                                                    mainAxisAlignment: MainAxisAlignment.end,
                                                    children: [
                                                      KElevatedBtn(
                                                        onPressed: () async {
                                                          if (isView) {
                                                            var result = await checkConnectivity();
                                                            if (result) {
                                                              final data = await Navigator.push(
                                                                  context,
                                                                  MaterialPageRoute(
                                                                      builder: (context) => ViewRoleScreen(
                                                                            dataList[index].roleMasterID!,
                                                                          )));
                                                              if (data != null) {
                                                                refresh();
                                                              }
                                                            } else {
                                                              customToast(AppColors.connectError);
                                                            }
                                                          } else {
                                                            customToast("You have no permission to view this role");
                                                          }
                                                        },
                                                        btnText: "View Permission",
                                                      ),
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      paddingWidget(index, totalCount)
                                    ],
                                  );
                                },
                              ),
                            ))
                          ],
                        ),
                      ),
                Visibility(
                    visible: !isView && !_loading,
                    child: const EmptyWidget(msg: 'You have no permission to access the role data!')),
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

  Widget _getDoubleField(String image, String title, String value, String value2) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: responsiveUi().adjustHeight(height) * 0.005,
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$value",
                    style: setTitleStyle(context),
                    overflow: TextOverflow.fade,
                  ),
                  if (value == 'companyWise')
                    Text(
                      "$value2",
                      style: setTitleStyle(context),
                      overflow: TextOverflow.fade,
                    ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
