import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/dialog_utils.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc_dialog/date_filter_dialog.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/attendance/attendance_correction/attendance_correction_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_correction/add_attendance_correction_req.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_correction/attendance_correction_detail.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';

import 'component/correctionFilter.dart';

class AttendanceCorrectionScreen extends StatefulWidget {
  const AttendanceCorrectionScreen({super.key});

  @override
  State<AttendanceCorrectionScreen> createState() => _AttendanceCorrectionScreenState();
}

class _AttendanceCorrectionScreenState extends State<AttendanceCorrectionScreen> {
  bool _loading = false;
  var startDate, endDate, selectedReason;
  List<Data> dataList = [];
  int page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  bool isEdit = false;
  bool isAdd = false;
  bool isDelete = false;
  bool isView = false;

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
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) async {
      scrollController.addListener(pagination);
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadPermissionData();
        await _loadData();
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          connectionToast(context);
        }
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
          if (value.formName == "AttendanceCorrectionRequest") {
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

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          page += 1;
        });
        _loadData();
      } else {
        connectionToast(context);
      }
    }
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences pref = await SharedPreferences.getInstance();
      String? userId = pref.getString("userid");

      String url = AppColors.baseURL + "attendanceCorrectionRequest/v1/getByUserId";

      Map req = {"page": page, "limit": 10, paramUserMasterId: userId};

      if (startDate != null) {
        req["startDate"] = startDate;
      }
      if (endDate != null) {
        req["endDate"] = endDate;
      }
      if (selectedReason != null) {
        req["attendanceCorrectionReasonID"] = selectedReason;
      }

      await Network.postRequest<AttendanceCorrectionModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AttendanceCorrectionModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }

          totalCount = resp.totalcount!;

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
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.serverError);
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  _delete(attendanceCorrectionId) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url =
          AppColors.baseURL + "attendanceCorrectionRequest/v1/delete/${attendanceCorrectionId}";

      await Network().deleteBaseApiCall(url).then((resp) async {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          page = 1;
          totalCount = 0;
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.serverError);
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Attendance Correction Request",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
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
                                "Date Filter",
                                style: setFilterTextStyle(context),
                                textAlign: TextAlign.start,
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
                          content: const CorrectionRequestFilter(),
                        ));
                if (data != null) {
                  if (data[paramStartDate] != null) {
                    startDate = data[paramStartDate];
                    startDateCtrl.text = DateFormat("dd-MM-yyyy")
                        .format(DateTime.parse(startDate.toString()).toLocal());
                  }
                  if (data[paramEndDate] != null) {
                    endDate = data[paramEndDate];

                    endDateCtrl.text = DateFormat("dd-MM-yyyy")
                        .format(DateTime.parse(endDate.toString()).toLocal());
                  }
                  selectedReason = data['reason'];
                  page = 1;
                  totalCount = 0;
                  await _loadData();
                }
              } else {
                connectionToast(context);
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
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AddAttendanceCorrectionReq(),
                    ),
                  ).then((data) async {
                    if (data == true) {
                      setState(() {
                        _loading = true;
                      });
                      page = 1;
                      totalCount = 0;
                      await _loadData();
                    }
                  });
                } else {
                  connectionToast(context);
                }
              },
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          isView
              ? Visibility(
                  visible: !_loading || dataList.isNotEmpty,
                  child: dataList.isNotEmpty
                      ? Column(
                          children: [
                            startDateCtrl.text.isEmpty ||
                                    startDateCtrl.text == "" ||
                                    endDateCtrl.text.isEmpty ||
                                    endDateCtrl.text == ""
                                ? Container()
                                : filterCard(),
                            Expanded(
                              child: ListView.builder(
                                shrinkWrap: true,
                                controller: scrollController,
                                itemCount: dataList.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                    ),
                                    child: AttendanceCorrection(index),
                                  );
                                },
                              ),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            startDateCtrl.text.isEmpty ||
                                    startDateCtrl.text == "" ||
                                    endDateCtrl.text.isEmpty ||
                                    endDateCtrl.text == ""
                                ? Container()
                                : filterCard(),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.35,
                            ),
                            const EmptyWidget(msg: 'No data available!'),
                          ],
                        ),
                )
              : Visibility(
                  visible: !isView && !_loading,
                  child: const EmptyWidget(
                      msg: 'You have no permission to access the Attendance correction data!')),
          Visibility(visible: _loading, child: loadingProgressbar()),
        ],
      ),
    );
  }

  AttendanceCorrection(index) {
    double width = MediaQuery.of(context).size.width;
    bool isAuthorizationValid = true;
    if (dataList[index].attendanceCorrectionAuthorizations!.isNotEmpty) {
      isAuthorizationValid =
          dataList[index].attendanceCorrectionAuthorizations!.every((auth) => auth.authStatus == 2);
    }
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        countWidget(index, totalCount, context),
        Dismissible(
          key: Key("$index"),
          direction: (dataList[index].authorizationStatus == 0 ||
                      dataList[index].authorizationStatus == 1 ||
                      dataList[index].authorizationStatus == 2) &&
                  isAuthorizationValid
              ? DismissDirection.horizontal
              : DismissDirection.none,
          confirmDismiss: (direction) async {
            if (direction == DismissDirection.endToStart) {
              if (isEdit) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => AddAttendanceCorrectionReq(
                      attendanceCorrectionId: dataList[index].attendanceCorrectionRequestId,
                      isEdit: true,
                    ),
                  ),
                ).then((data) {
                  if (data == true) {
                    setState(() {
                      _loading = true;
                    });
                    page = 1;
                    totalCount = 0;
                    _loadData();
                  }
                });
              } else {
                customToast("You have no permission to edit");
              }
            }
            if (direction == DismissDirection.startToEnd) {
              if (isDelete) {
                showOkCancelAlertDialog(
                  context: context,
                  message: "Are you sure you want to delete this Attendance Correction Request ?",
                  okButtonTitle: 'Yes',
                  okButtonAction: () {
                    _delete(dataList[index].attendanceCorrectionRequestId);
                  },
                  cancelButtonAction: () {},
                );
              } else {
                customToast(
                  "You have no permission to delete",
                );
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
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: primaryDecoration(),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Attendance Date",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${dataList[index].attendanceDate == null || dataList[index].attendanceDate == "" ? "-" : DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].attendanceDate.toString()))}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                    Container(
                        padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5.0),
                            color: dataList[index].authorizationStatus == 4
                                ? Color(0xFFFFC3BF)
                                : dataList[index].authorizationStatus == 3
                                    ? Color(0xFFDBF9E8)
                                    : Color(0xFFFFE5B7),
                            border: Border.all(
                              color: dataList[index].authorizationStatus == 4
                                  ? Color(0xFFF64D43)
                                  : dataList[index].authorizationStatus == 3
                                      ? Color(0xFF4FA365)
                                      : Color(0xFFFCB63B),
                            )),
                        child: Text(
                          "${dataList[index].authorizationStatus == 4 ? "REJECTED" : dataList[index].authorizationStatus == 3 ? "APPROVED" : "PENDING"}",
                          style: setLeaveApplicationTextStyle(
                            context,
                            dataList[index].authorizationStatus == 4
                                ? Color(0xFFF64D43)
                                : dataList[index].authorizationStatus == 3
                                    ? Color(0xFF4FA365)
                                    : Color(0xFFFCB63B),
                          ),
                        ))
                  ],
                ),
                const Divider(),
                _getField(
                  "assets/images/date.png",
                  "Created Date",
                  "${dataList[index].createdAt == null || dataList[index].createdAt == "" ? "-" : DateFormat("dd-MM-yyyy").format(DateTime.parse(dataList[index].createdAt.toString()))}",
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: StadiumBorder(),
                      ),
                      onPressed: () async {
                        var result = await checkConnectivity();
                        if (result) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => DetailAttendanceCorrection(
                                createdAt: dataList[index].createdAt.toString(),
                                id: dataList[index].attendanceCorrectionRequestId ?? 0,
                                userId: dataList[index].userMasterID.toString(),
                                attendanceDate: dataList[index].attendanceDate.toString(),
                              ),
                            ),
                          );
                        } else {
                          connectionToast(context);
                        }
                      },
                      child: Text(
                        "Show Data",
                        style: setButtonTextStyle(context),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        paddingWidget(index, totalCount)
      ],
    );
  }

  Widget _getField(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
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
}
