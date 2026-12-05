import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/overtime/my_overtime/my_overtime_model.dart';
import 'package:hrms/models/menu/overtime/ShowOverTimeData_Model.dart' as auth;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class ViewMyOvertimeScreen extends StatefulWidget {
  final Data data;

  const ViewMyOvertimeScreen({
    super.key,
    required this.data,
  });

  @override
  State<ViewMyOvertimeScreen> createState() => _ViewMyOvertimeScreenState();
}

class _ViewMyOvertimeScreenState extends State<ViewMyOvertimeScreen> {
  bool _loading = false;
  List<auth.ShowDataOverTime> authList = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
      var result = await checkConnectivity();
      if (result) {
        await _loadAuthData();
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) connectionToast(context);
      }
    });
  }

  Future<void> _loadAuthData() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    String url =
        "${AppColors.baseURL}authorizationRequest/v1/getAuthorizationRequestByReferanceIdOvertime/${widget.data.overTimeID}";

    await Network().ShowOvertime(url).then((response) {
      if (response.status == 200) {
        authList.clear();
        if (response.data != null) {
          for (var element in response.data!) {
            authList.add(element);
          }
        }
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      } else if (response.status == sessionTimeout) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        }
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      }
    }).catchError((e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        customToast("Not able to fetch data");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Overtime Details",
          style: setAppBarStyle(context),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  Material(
                    elevation: 5,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: width,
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
                        padding: const EdgeInsets.only(left: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _getField("assets/images/date.png", "Overtime Date ",
                                DateFormat("dd-MM-yyyy").format(DateTime.parse(widget.data.overTimeDate!))),
                            _getField("assets/images/track_employee.png", "Punch In ",
                                formatIndianDateAndTime(widget.data.attendanceTransactionInDatetime ?? '')),
                            _getField("assets/images/track_employee.png", "Punch Out",
                                formatIndianDateAndTime(widget.data.attendanceTransactionOutDateTime ?? '')),
                            _getField("assets/images/overtime.png", "Overtime In ",
                                formatIndianDateAndTime(widget.data.overTimeInDateTime ?? '')),
                            _getField("assets/images/overtime.png", "Overtime Out",
                                formatIndianDateAndTime(widget.data.overTimeOutDateTime ?? '')),
                            _getField("assets/images/clock.png", "Overtime Min", widget.data.overTimeHourAndMin ?? ''),
                            if (widget.data.updateTimeInDateTime != null && widget.data.updateTimeInDateTime != "")
                              _getField(
                                  "assets/images/overtime.png",
                                  "Actual Overtime In",
                                  widget.data.updateTimeInDateTime == null || widget.data.updateTimeInDateTime == ""
                                      ? ""
                                      : formatIndianDateAndTime(widget.data.updateTimeInDateTime!)),
                            if (widget.data.updateTimeOutDateTime != null && widget.data.updateTimeOutDateTime != "")
                              _getField(
                                  "assets/images/overtime.png",
                                  "Actual Overtime Out",
                                  widget.data.updateTimeOutDateTime == null || widget.data.updateTimeOutDateTime == ""
                                      ? ""
                                      : formatIndianDateAndTime(widget.data.updateTimeOutDateTime!)),
                            if (widget.data.updateOverTimeHourAndMin != null &&
                                widget.data.updateOverTimeHourAndMin != "")
                              _getField("assets/images/clock.png", "Actual Overtime Min",
                                  widget.data.updateOverTimeHourAndMin ?? ''),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                  Material(
                    borderRadius: BorderRadius.circular(10),
                    elevation: 5,
                    child: Container(
                      width: width,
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
                        padding: const EdgeInsets.only(left: 20),
                        child: Column(
                          children: [
                            SizedBox(height: height * 0.01),
                            Text(
                              "Auth Criteria : ${widget.data.authCriteria ?? ''}",
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                            const Divider(thickness: 1.5, endIndent: 10),
                            ListView.builder(
                                itemCount: authList.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Name : ${authList[index].username}",
                                              style: setTitleStyle(context),
                                            ),
                                            authList[index].authstatus == 0
                                                ? Container(
                                                    alignment: Alignment.center,
                                                    width: width * 0.2,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(10.0),
                                                      color: Colors.red,
                                                    ),
                                                    child: const Padding(
                                                      padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                                      child: Text(
                                                        "Rejected",
                                                        style: TextStyle(fontSize: 13, color: Colors.white),
                                                      ),
                                                    ),
                                                  )
                                                : authList[index].authstatus == 1
                                                    ? Container(
                                                        alignment: Alignment.center,
                                                        width: width * 0.2,
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(10.0),
                                                          color: Colors.green,
                                                        ),
                                                        child: const Padding(
                                                          padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                                          child: Text(
                                                            "Approved",
                                                            style: TextStyle(fontSize: 13, color: Colors.white),
                                                          ),
                                                        ),
                                                      )
                                                    : authList[index].authstatus == 2
                                                        ? Container(
                                                            alignment: Alignment.center,
                                                            width: width * 0.2,
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(10.0),
                                                              color: AppColors.primaryColor,
                                                            ),
                                                            child: const Padding(
                                                              padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                                              child: Text(
                                                                "Pending",
                                                                style: TextStyle(fontSize: 13, color: Colors.white),
                                                              ),
                                                            ),
                                                          )
                                                        : Container()
                                          ],
                                        ),
                                        if (authList[index].remarks.toString().isNotEmpty)
                                          Text(
                                            "Remarks : ${authList[index].remarks == null || authList[index].remarks == "" ? "" : authList[index].remarks}",
                                            style: setTitleStyle(context),
                                          )
                                      ],
                                    ),
                                  );
                                }),
                            SizedBox(
                              height: height * 0.03,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Visibility(visible: _loading, child: const CircularProgressIndicator())
            ],
          ),
        ),
      ),
    );
  }

  Widget _getField(String image, String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.015,
        vertical: MediaQuery.of(context).size.height * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: MediaQuery.of(context).size.width * 0.05,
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
            ),
          ),
        ],
      ),
    );
  }
}
