import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../custom_widgets/custom_form_field.dart';
import '../../../../../models/menu/attendance/short_leave/sl_show_data.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/image_constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../main.dart';
import '../../../../../network/network.dart';
import '../../../../../models/menu/attendance/short_leave/sl_auth_list_model.dart' as ae;

class ShowShortLeaveData extends StatefulWidget {
  final String employeeCode;
  final String branch;
  final String department;
  final String designation;
  final String division;
  final String workingArea;
  final String referenceId;
  final String userShortLeaveId;
  final String authType;
  final ae.Data data;

  const ShowShortLeaveData({
    Key? key,
    required this.referenceId,
    required this.userShortLeaveId,
    required this.employeeCode,
    required this.authType,
    required this.data,
    required this.branch,
    required this.department,
    required this.designation,
    required this.division,
    required this.workingArea,
  }) : super(key: key);

  @override
  State<ShowShortLeaveData> createState() => _ShowShortLeaveDataState();
}

class _ShowShortLeaveDataState extends State<ShowShortLeaveData> {
  bool _loading = false;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadData();
    });
  }

  List<Data> AuthDataList = [];

  _loadData() async {
    if (mounted)
      setState(() {
        _loading = true;
      });

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String user_id = prefs.getString('userid')!;
    String url = AppColors.baseURL +
        'shortLeaveAuthorization/v1/getAuthorizationRequestByReferenceId/' +
        "${widget.referenceId}";

    await Network.getRequest<ShortLeaveShowDataModel>(
      url: url,
      fromJson: (json) => ShortLeaveShowDataModel.fromJson(json),
    ).then((response) {
      if (response.status == 200) {
        AuthDataList.clear();
        response.data!.forEach((element) {
          AuthDataList.add(element);
        });
        for (int i = 0; i < AuthDataList.length; i++) {
          if (user_id.toString() == AuthDataList[i].userMasterID.toString()) {
            authstatus = AuthDataList[i].authstatus;
          }
        }
        setState(() {
          _loading = false;
        });
      } else if (response.status == sessionTimeout) {
        setState(() {
          _loading = false;
        });
        SessionExpireAlert().show(context);
      }
    }).catchError((e) {
      if (mounted)
        setState(() {
          _loading = false;
        });
      customToast(AppColors.baseError);
    });
  }

  var authstatus;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Show Data",
          style: setAppBarStyle(context),
        ),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context, true);
          },
          icon: const Icon(Icons.arrow_back_ios),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
              visible: !_loading,
              child: AuthDataList.isNotEmpty
                  ? SingleChildScrollView(
                      physics: const ScrollPhysics(),
                      child: Column(
                        children: [
                          leaveShowData(),
                          leaveauthstatus(),
                        ],
                      ),
                    )
                  : Center(child: Container(child: loadingProgressbar()))),
          Visibility(
              visible: _loading,
              child: const Center(
                child: CircularProgressIndicator(),
              ))
        ],
      ),
      bottomNavigationBar: authstatus != 2
          ? null
          : Container(
              height: MediaQuery.of(context).size.height > 1000
                  ? MediaQuery.of(context).size.height * 0.12
                  : MediaQuery.of(context).size.height * 0.10,
              width: double.infinity,
              color: Colors.transparent,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.05,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(shape: StadiumBorder(), backgroundColor: AppColors.approveBtnColor),
                      onPressed: _loading
                          ? null
                          : () async {
                              var result = await checkConnectivity();
                              if (result) {
                                await _acceptDialog();
                              } else {
                                connectionToast(context);
                              }
                            },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                        child: Text(
                          "Approve",
                          style: setButtonTextStyle(context),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(shape: StadiumBorder(), backgroundColor: AppColors.rejectBtnColor),
                      onPressed: _loading
                          ? null
                          : () async {
                              _rejectDialog();
                            },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                        child: Text(
                          "Reject",
                          style: setButtonTextStyle(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  String getAttendanceStatus(String? value) {
    if (value == null) {
      return "-";
    }
    switch (value) {
      case "1":
        return "Present";
      case "0.5":
        return "Half Day";
      case "0":
        return "Absent";
      default:
        return "-";
    }
  }

// leave show data
  Widget leaveShowData() {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    ae.Data data = widget.data;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.015,
      ),
      child: Container(
        padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
        decoration: primaryDecoration(),
        child: Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.015,
            right: MediaQuery.of(context).size.width * 0.015,
            top: MediaQuery.of(context).size.height * 0.015,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    "Applied On : ",
                    style: setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  Row(
                    children: [
                      Text(
                        formatIndianDateAndTime(data.userShortLeave!.createdAt.toString()),
                        style: setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Divider(
                color: Colors.grey.shade400,
                thickness: 1.5,
              ),
              const SizedBox(height: 3),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Employee Name : ",
                    style: setTitleStyle(context),
                  ),
                  Flexible(
                    child: Text(
                      data.userShortLeave?.userMaster?.displayName ?? '',
                      style: setTitleStyle(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Employee Code : ",
                    style: setTitleStyle(context),
                  ),
                  Flexible(
                    child: Text(
                      widget.employeeCode ?? "",
                      style: setTitleStyle(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              if (profileFields.shouldShow(ProfileFieldKeys.branch))
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Branch : ",
                      style: setTitleStyle(context),
                    ),
                    Flexible(
                      child: Text(
                        widget.branch ?? "",
                        style: setTitleStyle(context),
                      ),
                    ),
                  ],
                ),
              if (profileFields.shouldShow(ProfileFieldKeys.department))
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Department : ",
                        style: setTitleStyle(context),
                      ),
                      Flexible(
                        child: Text(
                          widget.department ?? "",
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              if (profileFields.shouldShow(ProfileFieldKeys.designation))
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Designation : ",
                        style: setTitleStyle(context),
                      ),
                      Flexible(
                        child: Text(
                          widget.designation ?? "",
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              if (widget.division.toString().trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Division : ",
                        style: setTitleStyle(context),
                      ),
                      Flexible(
                        child: Text(
                          widget.division ?? "",
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              if (widget.workingArea.toString().trim().isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Working Area : ",
                        style: setTitleStyle(context),
                      ),
                      Flexible(
                        child: Text(
                          widget.workingArea ?? "",
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              const SizedBox(height: 3),
              Divider(
                thickness: 1.5,
                color: Colors.grey.shade400,
              ),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Short Leave Date",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            formatIndianDate(data.userShortLeave?.date),
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                    VerticalDivider(
                      thickness: 1.5,
                      color: Colors.grey.shade400,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "Remark",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            data.userShortLeave?.remarks ?? '',
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                thickness: 1.5,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 3),
              Text(
                "Attendance",
                style: setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black),
              ),
              const SizedBox(height: 3),
              Divider(
                thickness: 1.5,
                color: Colors.grey.shade400,
              ),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "In Date-Time",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            formatIndianDateAndTime(data.userShortLeave?.attendanceTransaction?.inDatetime),
                            style: setTitleStyle(context),
                          ),
                          Text(
                            "Out Date-Time",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            formatIndianDateAndTime(data.userShortLeave?.attendanceTransaction?.outDateTime),
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                    VerticalDivider(
                      thickness: 1.5,
                      color: Colors.grey.shade400,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "Status",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            getAttendanceStatus(data.userShortLeave?.attendanceTransaction?.fulldayhalfday),
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                thickness: 1.5,
                color: Colors.grey.shade400,
              ),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Shift",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${data.userShortLeave?.attendanceTransaction?.shift?.shiftName ?? ""}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                    VerticalDivider(
                      thickness: 1.5,
                      color: Colors.grey.shade400,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "Shift Hours",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${data.userShortLeave?.attendanceTransaction?.shifthrs ?? ""}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                thickness: 1.5,
                color: Colors.grey.shade400,
              ),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Shift In-Time",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${data.userShortLeave?.attendanceTransaction?.shiftIntime ?? ""}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                    VerticalDivider(
                      thickness: 1.5,
                      color: Colors.grey.shade400,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "Shift Out-Time",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${data.userShortLeave?.attendanceTransaction?.shiftoutTime ?? ""}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

// auth status
  Widget leaveauthstatus() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.015,
      ),
      child: Container(
        decoration: primaryDecoration(),
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.03,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.015,
            right: MediaQuery.of(context).size.width * 0.03,
            top: MediaQuery.of(context).size.height * 0.015,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Authorizer List", style: setMenuTextStyle(context)),
                  Container(
                    child: Text(widget.authType),
                  )
                ],
              ),
              const Divider(
                thickness: 1.5,
              ),
              Visibility(
                  visible: !_loading,
                  child: AuthDataList.isNotEmpty
                      ? ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: AuthDataList.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              contentPadding: const EdgeInsets.all(0),
                              leading: UserImageAlt(
                                AuthDataList[index].userMaster?.displayName ?? "",
                                MediaQuery.of(context).size.width * 0.04,
                                radius: MediaQuery.of(context).size.width * 0.061,
                              ),
                              title: Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      "${AuthDataList[index].userMaster?.displayName}",
                                      style: setTitleStyle(context),
                                    ),
                                  ),
                                ],
                              ),
                              subtitle: AuthDataList[index].remarks != null &&
                                      AuthDataList[index].remarks.toString().trim().isNotEmpty
                                  ? Text("Remark -: ${AuthDataList[index].remarks ?? ''}",
                                      style: setGreySubTitleStyle(context))
                                  : SizedBox(),
                              trailing: Container(
                                padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.0),
                                  color: AuthDataList[index].authstatus.toString() == "1"
                                      ? Colors.green
                                      : AuthDataList[index].authstatus.toString() == "2"
                                          ? Colors.yellowAccent.shade700
                                          : Colors.red,
                                ),
                                child: Text(
                                    AuthDataList[index].authstatus.toString() == "1"
                                        ? "Approved"
                                        : AuthDataList[index].authstatus.toString() == "2"
                                            ? "Pending"
                                            : "Rejected",
                                    style: setButtonTextStyle(context)),
                              ),
                            );
                          })
                      : Container()),
              const Divider(
                thickness: 1.5,
              ),
              if (widget.data.userShortLeave?.authorizer != null)
                Text(
                  "Last Authorized By: ${widget.data.userShortLeave?.authorizer?.displayName} ",
                  style: setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                ),
              Visibility(visible: _loading, child: loadingProgressbar()),
              const SizedBox(height: 10)
            ],
          ),
        ),
      ),
    );
  }

// 6
  Widget getWidget(String image, String title, String value) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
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
              "$title",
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

  TextEditingController remakrCtrl = TextEditingController();

  Future<void> _acceptDialog() {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Accept Short Leave"),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Are you sure you want to accept this?"),
              const SizedBox(
                height: 15,
              ),
              KFormField(
                controller: remakrCtrl,
                minLines: 1,
                maxLines: 3,
                label: 'Remark',
              ),
            ],
          ),
          actions: <Widget>[
            // No Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () async {
                Navigator.of(context).pop();
                remakrCtrl.clear();
              },
            ),
            // Yes Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                var result = await checkConnectivity();
                if (result) {
                  Navigator.of(context).pop();
                  await getVerifyReject(true);
                } else {
                  Navigator.of(context).pop();
                  connectionToast(context);
                }
                remakrCtrl.clear();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _rejectDialog() {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Reject Short Leave"),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Are you sure you want to reject this?"),
              const SizedBox(
                height: 15,
              ),
              KFormField(
                controller: remakrCtrl,
                minLines: 1,
                maxLines: 3,
                label: 'Remark',
              ),
            ],
          ),
          actions: <Widget>[
            // No Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () async {
                Navigator.of(context).pop();
                remakrCtrl.clear();
              },
            ),
            // Yes Button
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                var result = await checkConnectivity();
                if (result) {
                  Navigator.of(context).pop();
                  await getVerifyReject(false);
                } else {
                  Navigator.of(context).pop();
                  connectionToast(context);
                }
                remakrCtrl.clear();
              },
            ),
          ],
        );
      },
    );
  }

  getVerifyReject(bool isVerify) async {
    var result = await checkConnectivity();
    if (result) {
      if (mounted)
        setState(() {
          _loading = true;
        });

      String url = AppColors.baseURL + 'shortLeaveAuthorization/v1/shortLeaveAcceptReject';

      Map req;
      if (isVerify) {
        req = {"id": widget.data.id, "authstatus": "1", "remarks": remakrCtrl.text};
      } else {
        req = {"id": widget.data.id, "authstatus": "0", "remarks": remakrCtrl.text};
      }

      print(req);
      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          setState(() {
            _loading = true;
          });
          customToast(resp.message.toString());
          Navigator.pop(context, true);
        } else if (resp.status == sessionTimeout) {
          if (mounted)
            setState(() {
              _loading = false;
            });
          SessionExpireAlert().show(context);
        } else {
          if (mounted)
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
}
