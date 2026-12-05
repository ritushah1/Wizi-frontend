import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/main.dart';
import 'package:intl/intl.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../models/Outside Attendance/DateWiseAttendancePolicyModel.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'Filter/team_outside_filtter.dart';
import 'add_team_outside_attendance.dart';
import 'edit_team_outside_attendance.dart';

class TeamOutsideAttendance extends StatefulWidget {
  const TeamOutsideAttendance({super.key});

  @override
  State<TeamOutsideAttendance> createState() => _TeamOutsideAttendanceState();
}

class _TeamOutsideAttendanceState extends State<TeamOutsideAttendance> {
  bool _loading = true;
  var scrollController = ScrollController();
  List<Data> dataList = [];
  List filteredUsers = [];
  var startDate = "";
  var endDate = "";
  int _page = 1;
  int totalCount = 0;

  bool isAddAttendance = false;
  bool isEditAttendance = false;
  bool isDeleteAttendance = false;
  bool isViewAttendance = false;

  void pagination() async {
    if ((scrollController.offset == scrollController.position.maxScrollExtent) &&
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
        await _loadData();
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

  _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((value) {
          if (value.formName == "TeamOutsideAttendancePermission") {
            if (value.operationName!.contains(createPermission)) {
              setState(() {
                isAddAttendance = true;
              });
            }
            if (value.operationName!.contains(editPermission)) {
              setState(() {
                isEditAttendance = true;
              });
            }
            if (value.operationName!.contains(viewPermission)) {
              setState(() {
                isViewAttendance = true;
              });
            }
            if (value.operationName!.contains(deletePermission)) {
              setState(() {
                isDeleteAttendance = true;
              });
            }
          }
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
      setState(() {
        _loading = false;
      });
      customToast(e.toString());
    });
  }

  bool hasNextPage = true;
  bool loadMore = false;
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    startDateCtrl.dispose();
    endDateCtrl.dispose();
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
        await _loadPermissionData();
        await filterInitialUsers();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  filterInitialUsers() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = "${AppColors.baseURL}reportTo/v2/reportstowithoutchild";

      await Network().getuserListteam(url).then((resp) async {
        if (resp.status == 200) {
          filteredUsers.clear();
          resp.data!.forEach((element) {
            filteredUsers.add(element.userMasterID!);
          });
          await _loadData();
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

  _loadData() async {
    if (totalCount == 0 && _page == 1) {
      setState(() {
        _loading = true;
      });
    }

    String url = AppColors.baseURL + "datewiseattendancepolicy/v1/getalldatabyid";
    SharedPreferences prefs = await SharedPreferences.getInstance();
    int? companyId = prefs.getInt("companyId");

    Map req;
    if (startDate.isNotEmpty && endDate.isNotEmpty) {
      req = {
        paramCompanyMasterId: companyId,
        "startdate": startDate,
        "enddate": endDate,
        "limit": "10",
        "page": _page,
        "searchQuery": "",
        paramUserMasterId: filteredUsers
      };
    } else {
      req = {
        paramCompanyMasterId: companyId,
        "startdate": "",
        "enddate": "",
        "limit": "10",
        "page": _page,
        "searchQuery": "",
        paramUserMasterId: filteredUsers
      };
    }

    await Network.postRequest<DateWiseAttendancePolicyModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => DateWiseAttendancePolicyModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        if (totalCount == 0 && _page == 1) {
          dataList.clear();
        }

        totalCount = resp.totalcount ?? 0;

        resp.data!.forEach((element) {
          dataList.add(element);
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
      setState(() {
        _loading = false;
      });
      customToast(e.toString());
    });
  }

  _delete(String employeeOutsideAttendanceID) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + deleteOutsideAttendanceUrl;

      Map req = {"id": employeeOutsideAttendanceID};

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          setState(() {
            _loading = false;
          });
          _page = 1;
          totalCount = 0;
          await _loadData();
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
        customToast(e.toString());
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
        title: Text("Team Outside Attendance", style: setAppBarStyle(context)),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: isAddAttendance,
            child: setActionIconStyle(
              context,
              icon: Icons.add,
              onTap: () async {
                var result = await checkConnectivity();
                if (result) {
                  var data = await Navigator.push(
                      context, MaterialPageRoute(builder: (context) => const AddTeamOutsideAttendanceScreen()));
                  if (data == true) {
                    _page = 1;
                    totalCount = 0;
                    setState(() {
                      _loading = true;
                    });
                    var result = await checkConnectivity();
                    if (result) {
                      await _loadData();
                    } else {
                      connectionToast(context);
                    }
                  }
                } else {
                  connectionToast(context);
                }
              },
            ),
          ),
          setActionIconStyle(
            context,
            icon: Icons.filter_alt_sharp,
            onTap: () async {
              var result = await checkConnectivity();
              if (result) {
                var data = await showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Flexible(
                                child: Text(
                                  "Team Outside Attendance",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              setCloseIconStyle(context),
                            ],
                          ),
                          insetPadding: setPaddingStyle(context),
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15.0),
                            ),
                          ),
                          content: const TeamUserFilter(),
                        ));
                if (data != null) {
                  startDate = data['startDate'];
                  endDate = data['endDate'];
                  filteredUsers = data['userid'];
                  startDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                  endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                  print("${startDate}");
                  print("${endDate}");
                  _page = 1;
                  totalCount = 0;
                  setState(() {
                    _loading = true;
                    hasNextPage = true;
                    loadMore = false;
                  });
                  await _loadData();
                }
              } else {
                connectionToast(context);
              }
            },
          )
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading && isViewAttendance,
            child: dataList.isNotEmpty
                ? Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          controller: scrollController,
                          itemCount: dataList.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                countWidget(index, totalCount, context),
                                Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: MediaQuery.of(context).size.width * 0.02,
                                  ),
                                  child: outsideAttendanceCard(index),
                                ),
                                paddingWidget(index, totalCount)
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.3,
                      ),
                      const EmptyWidget(msg: 'No data available!'),
                    ],
                  ),
          ),
          Visibility(
              visible: !isViewAttendance && !_loading,
              child: const Padding(
                padding: EdgeInsets.only(left: 8.0),
                child: EmptyWidget(msg: 'You have no permission to access the Team Outside Attendance data!'),
              )),
          Visibility(visible: loadMore || _loading, child: loadingProgressbar())
        ],
      ),
    );
  }

  Widget outsideAttendanceCard(int index) {
    double width = MediaQuery.of(context).size.width;
    return Dismissible(
      key: Key(dataList[index].toString()),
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
      confirmDismiss: (direction) async {
        var result = await checkConnectivity();
        if (result) {
          if (direction == DismissDirection.startToEnd) {
            if (isDeleteAttendance) {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text(AppColors.appName),
                  content: const Text("Are you want to delete?"),
                  actions: <Widget>[
                    TextButton(
                      child: const Text("Cancel"),
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                    ),
                    TextButton(
                      child: const Text("OK"),
                      onPressed: () {
                        Navigator.of(context).pop();
                        _delete(dataList[index].datewiseAttendancepolicyID.toString());
                      },
                    ),
                  ],
                ),
              );
            } else {
              customToast("You have no permission to delete the Team Outside Attendance");
            }
          } else if (direction == DismissDirection.endToStart) {
            if (isEditAttendance) {
              var data = await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => EditTeamOutsideAttendanceScreen(
                    id: dataList[index].datewiseAttendancepolicyID,
                  ),
                ),
              );
              if (data == true) {
                _page = 1;
                totalCount = 0;
                setState(() {
                  _loading = true;
                });
                _loadData();
              }
            } else {
              customToast("You have no permission to Edit the Team Outside Attendance");
            }
          }
          return null;
        } else {
          connectionToast(context);
        }
        return null;
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: AppColors.primaryColor),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8.0,
              offset: Offset(
                0.0,
                5.0,
              ),
            ),
          ],
          borderRadius: BorderRadius.circular(
            10,
          ),
        ),
        child: Wrap(
          children: [
            Wrap(
              children: [
                _getField(
                  "assets/images/customer.png",
                  "Employee Name",
                  dataList[index].userMaster!.displayName.toString(),
                  isInfo: true,
                  id: int.parse(dataList[index].userMasterID!),
                ),
                _getField("assets/images/calendar.png", "From Date",
                    '${DateFormat('dd-MM-yyyy').format(DateTime.parse(dataList[index].fromDate.toString()))}'),
                _getField("assets/images/calendar.png", "To Date",
                    '${DateFormat('dd-MM-yyyy').format(DateTime.parse(dataList[index].toDate.toString()))}'),
                if (dataList[index].createdByUserDetails != null)
                  _getField("assets/images/Admin.png", "Created By",
                      "${dataList[index].createdByUserDetails?.displayName} ${formatIndianDateAndTime(dataList[index].createdAt)}"),
                if (dataList[index].updatedByUserDetails != null)
                  _getField("assets/images/Admin.png", "Update By",
                      "${dataList[index].updatedByUserDetails?.displayName} ${formatIndianDateAndTime(dataList[index].updatedAt)}"),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _getField(String image, String title, String value, {bool isInfo = false, int? id}) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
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
          Flexible(
            child: Text(
              value,
              style: setTitleStyle(context),
              overflow: TextOverflow.fade,
              textAlign: TextAlign.left,
            ),
          ),
          isInfo
              ? InkWell(
                  onTap: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserInfoScreen(
                            userId: id,
                          ),
                        ),
                      );
                    } else {
                      connectionToast(context);
                    }
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                    child: const Icon(
                      Icons.info_outline,
                      color: AppColors.infoIconColor,
                      // size: MediaQuery.of(context).size.width * 0.05,
                    ),
                  ),
                )
              : Container()
        ],
      ),
    );
  }
}
