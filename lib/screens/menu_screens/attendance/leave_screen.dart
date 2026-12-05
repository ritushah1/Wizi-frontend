import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/models/LeaveList.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/view_image_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/view_leave_application.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../base/app_colors.dart';
import '../../../base/common_methods.dart';
import '../../../base/common_ui_methods.dart';
import '../../../base/constants.dart';
import '../../../base/req_constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../../custom_widgets/misc_dialog/date_filter_dialog.dart';
import '../../../custom_widgets/misc/empty_widget.dart';
import '../../../main.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';
import 'add_leave_screen.dart';

class LeaveScreen extends StatefulWidget {
  final bool fromNotification;

  const LeaveScreen({Key? key, this.fromNotification = false}) : super(key: key);

  @override
  State<LeaveScreen> createState() => _LeaveScreenState();
}

class _LeaveScreenState extends State<LeaveScreen> {
  bool _loading = false;

  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  bool loadMore = false;
  var scrollController = ScrollController();

  bool isAdd = false;
  bool isEdit = false;
  bool isDelete = false;
  bool isView = false;

  var startDate;
  var endDate;
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    endDateCtrl.dispose();
    startDateCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      _loading = true;
    });
    DateTime current = DateTime.now();
    startDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month, 1));
    endDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month + 1, 0));
    startDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
    endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      var result = await checkConnectivity();
      if (result) {
        await _loadPermissionData();
        await getList();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((value) {
          if (value.formName == "LeaveApplication") {
            if (value.operationName!.contains(createPermission)) {
              isAdd = true;
            }
            if (value.operationName!.contains(editPermission)) {
              isEdit = true;
            }
            if (value.operationName!.contains(viewPermission)) {
              isView = true;
            }
            if (value.operationName!.contains(deletePermission)) {
              isDelete = true;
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
      setState(() {
        _loading = false;
      });
      customToast(e.toString());
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      setState(() {
        loadMore = true;
      });
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          loadMore = true;
          _page += 1;
        });
        await getList();
        setState(() {
          loadMore = false;
        });
      } else {
        setState(() {
          loadMore = false;
        });
        connectionToast(context);
      }
    }
  }

  getList() async {
    if (totalCount == 0 && _page == 1) {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
    }
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String userId = prefs.getString('userid')!;

    String url = AppColors.baseURL + "userleave/v2/LeaveByUser";

    Map req = {
      paramUserMasterId: userId,
      "limit": 10,
      "page": _page,
      "startdate": startDate.toString(),
      "enddate": endDate.toString(),
      "searchQuery": ""
    };

    await Network.postRequest<LeaveModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => LeaveModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        if (totalCount == 0 && _page == 1) {
          dataList.clear();
        }

        totalCount = resp.totalcount ?? 0;

        resp.data?.forEach((element) {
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
      if (mounted)
        setState(() {
          _loading = false;
        });
      if (mounted) customToast(e.toString());
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return WillPopScope(
      onWillPop: widget.fromNotification
          ? () async {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(navIndex: 0),
                  ),
                  (route) => false);
              return true;
            }
          : null,
      child: Scaffold(
        appBar: AppBar(
          leading: widget.fromNotification
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(navIndex: 0),
                        ),
                        (route) => false);
                  },
                )
              : null,
          title: Text(
            "Leave Application",
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
          actions: [
            Visibility(
              visible: isAdd,
              child: setActionIconStyle(
                context,
                icon: Icons.add,
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddLeavePage(),
                      settings: const RouteSettings(
                        arguments: {"isEdit": false},
                      ),
                    ),
                  );
                  setState(() {
                    dataList.clear();
                    _page = 1;
                    totalCount = 0;
                    getList();
                  });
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
                      context: context,
                      barrierDismissible: false,
                      builder: (BuildContext context) => AlertDialog(
                            title: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Date Filter",
                                  style: setFilterTextStyle(context),
                                  textAlign: TextAlign.start,
                                ),
                                setCloseIconStyle(context),
                              ],
                            ),
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                            content: const DateFilterDialog(),
                          ));
                  if (data != null) {
                    setState(() {
                      startDate = data[paramStartDate];
                      endDate = data[paramEndDate];
                      startDateCtrl.text =
                          DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                      endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                      _page = 1;
                      totalCount = 0;
                      _loading = true;
                    });
                    await getList();
                  }
                } else {
                  customToast(AppColors.connectError);
                }
              },
            ),
          ],
        ),
        body: Stack(
          children: <Widget>[
            Visibility(
              visible: !_loading && isView,
              child: dataList.isNotEmpty
                  ? Column(
                      children: [
                        startDateCtrl.text == "" || endDateCtrl.text == "" ? Container() : filterCard(),
                        Expanded(
                          child: ListView.builder(
                            controller: scrollController,
                            itemCount: dataList.length,
                            physics: const ClampingScrollPhysics(),
                            shrinkWrap: true,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  countWidget(index, totalCount, context),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: MediaQuery.of(context).size.width * 0.02,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: MediaQuery.of(context).size.width * 0.04,
                                        vertical: 10,
                                      ),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(8),
                                        color: Colors.white,
                                        border: Border.all(color: Colors.grey.shade300),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black12,
                                            blurRadius: 6.0,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                        gradient: LinearGradient(
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                          stops: [0.02, 0.02], // Thin left border
                                          colors: [
                                            AppColors.primaryColor,
                                            Colors.white,
                                          ],
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: <Widget>[
                                          /// Header - Leave Type & Status
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  "${dataList[index].dayType} Leave Application",
                                                  style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w600),
                                                ),
                                              ),
                                              if (dataList[index].attachment != null &&
                                                  dataList[index].attachment!.isNotEmpty)
                                                GestureDetector(
                                                    onTap: dataList[index].attachmentLoading
                                                        ? null
                                                        : () async {
                                                            setState(() {
                                                              dataList[index].attachmentLoading = true;
                                                            });
                                                            var file = await PDFApi.loadNetwork(
                                                                "${AppColors.baseURL}uploads/employee-leave-attachment/${dataList[index].attachment}");
                                                            dataList[index].attachmentLoading = false;
                                                            Navigator.of(context)
                                                                .push(
                                                                  MaterialPageRoute(
                                                                    builder: (context) => ViewImageScreen(
                                                                      file: file,
                                                                      doc: dataList[index].attachment,
                                                                      title: dataList[index].attachment,
                                                                    ),
                                                                  ),
                                                                )
                                                                .then((value) => setState(() {
                                                                      dataList[index].attachmentLoading = false;
                                                                    }));
                                                          },
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(8.0),
                                                      child: Skeletonizer(
                                                        effect: ShimmerEffect(),
                                                        enabled: dataList[index].attachmentLoading,
                                                        child: Skeleton.replace(
                                                          replacement: Bone.square(
                                                            size: 22,
                                                            borderRadius: BorderRadius.circular(5),
                                                          ),
                                                          child: Icon(
                                                            Icons.photo,
                                                            color: AppColors.primaryBtnColor,
                                                          ),
                                                        ),
                                                      ),
                                                    )),
                                              Container(
                                                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(5),
                                                  color: getStatus(index) == "Rejected"
                                                      ? Color(0xFFFFC3BF)
                                                      : getStatus(index) == "Approved" ||
                                                              getStatus(index) == "Auto Approved"
                                                          ? Color(0xFFDBF9E8)
                                                          : Color(0xFFFFE5B7),
                                                  border: Border.all(
                                                    color: getStatus(index) == "Rejected"
                                                        ? Color(0xFFF64D43)
                                                        : getStatus(index) == "Approved" ||
                                                                getStatus(index) == "Auto Approved"
                                                            ? Color(0xFF4FA365)
                                                            : Color(0xFFFCB63B),
                                                  ),
                                                ),
                                                child: Text(
                                                  getStatus(index).toUpperCase(),
                                                  style: setLeaveApplicationTextStyle(
                                                    context,
                                                    getStatus(index) == "Rejected"
                                                        ? Color(0xFFF64D43)
                                                        : getStatus(index) == "Approved" ||
                                                                getStatus(index) == "Auto Approved"
                                                            ? Color(0xFF4FA365)
                                                            : Color(0xFFFCB63B),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 6),

                                          /// Remarks
                                          if (dataList[index].remark != null && dataList[index].remark!.isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(bottom: 6),
                                              child: Text(
                                                dataList[index].remark!,
                                                style: setTitleStyle(context),
                                              ),
                                            ),

                                          /// Leave Type
                                          Text(
                                            dataList[index].hrLeaveType?.leaveMaster?.leaveDesc ?? "Leave Type",
                                            style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w500),
                                          ),
                                          SizedBox(height: 4),

                                          /// Leave Duration (Showing Only "To Date" if Leave > 1 Day)
                                          Text(
                                            double.parse(dataList[index].leaveDays!) > 1.0
                                                ? "From: ${DateFormat("dd-MMM-yyyy").format(DateTime.parse(dataList[index].fromDate.toString()))} | "
                                                    "To: ${DateFormat("dd-MMM-yyyy").format(DateTime.parse(dataList[index].toDate.toString()))}"
                                                : "From: ${DateFormat("dd-MMM-yyyy").format(DateTime.parse(dataList[index].fromDate.toString()))}",
                                            style: setTitleStyle(context).copyWith(color: Colors.grey.shade700),
                                          ),
                                          SizedBox(height: 4),

                                          /// Total Leave Days (Moved to Bottom)
                                          Text(
                                            "Total Days: ${dataList[index].leaveDays}",
                                            style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w600),
                                          ),
                                          SizedBox(height: 8),

                                          /// Buttons
                                          if (getStatus(index) == "Pending") ...[
                                            SizedBox(height: 10),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.end,
                                              children: [
                                                if (isDelete)
                                                  ElevatedButton(
                                                    child: Text("Delete"),
                                                    onPressed: () => deleteCallback(index),
                                                  ),
                                                if (isEdit) SizedBox(width: 6),
                                                if (isEdit)
                                                  ElevatedButton(
                                                    child: Text("Edit"),
                                                    onPressed: () => editCallback(index),
                                                  ),
                                                SizedBox(width: 6),
                                                viewButton(index),
                                              ],
                                            ),
                                          ] else ...[
                                            SizedBox(height: 8),
                                            Align(
                                              alignment: Alignment.centerRight,
                                              child: viewButton(index),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                  paddingWidget(index, totalCount)
                                ],
                              );
                            },
                          ),
                        )
                      ],
                    )
                  : Column(
                      children: [
                        filterCard(),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.35,
                        ),
                        const EmptyWidget(msg: 'No data available!'),
                      ],
                    ),
            ),
            Visibility(
                visible: !isView && !_loading,
                child: const EmptyWidget(msg: 'You have no permission to access the Leave data!')),
            Visibility(visible: loadMore || _loading, child: loadingProgressbar())
          ],
        ),
      ),
    );
  }

  editCallback(int index) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddLeavePage(),
        settings: RouteSettings(
          arguments: {"isEdit": true, "id": dataList[index].userLeaveApplicationID},
        ),
      ),
    );
    setState(() {
      dataList.clear();
      _page = 1;
      totalCount = 0;
      getList();
    });
  }

  deleteCallback(int index) async {
    var result = await checkConnectivity();
    if (result) {
      showDialog(
          barrierDismissible: false,
          context: context,
          builder: (context) => WillPopScope(
                onWillPop: () async => false,
                child: AlertDialog(
                  title: const Text("Are you sure you want to Delete?"),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  actions: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        MaterialButton(
                            color: AppColors.primaryColor,
                            elevation: 5.0,
                            onPressed: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.pop(context);
                                await deleteLeave(index);
                              } else {
                                Navigator.pop(context);
                                customToast(AppColors.connectError);
                              }
                            },
                            child: const Text(
                              "Yes",
                              style: TextStyle(
                                fontSize: 18.0,
                                color: Colors.white,
                              ),
                            )),
                        const SizedBox(
                          width: 20,
                        ),
                        MaterialButton(
                            color: AppColors.primaryColor,
                            elevation: 5.0,
                            onPressed: () async {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              "No",
                              style: TextStyle(
                                fontSize: 18.0,
                                color: Colors.white,
                              ),
                            )),
                      ],
                    ),
                  ],
                ),
              ));
    } else {
      customToast(AppColors.connectError);
    }
  }

  Widget filterCard() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        width: double.infinity,
        decoration: primaryDecoration(),
        padding: const EdgeInsets.all(5),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextFormField(
                    readOnly: true,
                    controller: startDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'From Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                  const SizedBox(width: 10),
                  TextFormField(
                    readOnly: true,
                    controller: endDateCtrl,
                    style: setTitleStyle(context),
                    decoration: InputDecoration(
                      isDense: true,
                      labelText: 'To Date',
                      labelStyle: setTitleStyle(context),
                      constraints: BoxConstraints.tight(Size(
                        MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                      )),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.01,
              ),
            ],
          ),
        ),
      ),
    );
  }

  deleteLeave(int index) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      String url = AppColors.baseURL + deleteLeaveUrl + dataList[index].userLeaveApplicationID!;

      await Network().getBaseApiCall(url).then((resp) {
        if (resp.status == 200) {
          setState(() {
            dataList.removeAt(index);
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
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        setState(() {
          _loading = false;
        });

        customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  String getStatus(int index) {
    int? status = dataList[index].authorizationStatus;
    bool isAutoApproved = dataList[index].isAutoApproved ?? false;
    if (status == null) {
      return '';
    }
    if (status == 0) {
      return "Pending";
    } else if (status == 1) {
      return "Pending";
    } else if (status == 2) {
      return "Pending";
    } else if (status == 3 && isAutoApproved) {
      return "Auto Approved";
    } else if (status == 3) {
      return "Approved";
    } else {
      return "Rejected";
    }
  }

  Widget viewButton(int index) {
    return ElevatedButton(
      onPressed: () async {
        final hasConnection = await checkConnectivity();
        if (!hasConnection) {
          customToast(AppColors.connectError);
          return;
        }

        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ViewLeaveApplication(
              leaveListData: dataList[index],
            ),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 2.0,
          horizontal: 8.0,
        ),
        child: Text(
          " View",
          style: setButtonTextStyle(context),
        ),
      ),
    );
  }
}
