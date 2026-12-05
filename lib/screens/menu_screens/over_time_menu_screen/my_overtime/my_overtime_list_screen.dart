import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc_dialog/date_filter_dialog.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/overtime/my_overtime/my_overtime_model.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'view_my_overtime_screen.dart';

class MyOvertimeScreen extends StatefulWidget {
  const MyOvertimeScreen({super.key});

  @override
  State<MyOvertimeScreen> createState() => _MyOvertimeScreenState();
}

class _MyOvertimeScreenState extends State<MyOvertimeScreen> {
  var startDate;
  var endDate;
  bool _loading = true;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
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
      _loadData();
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
        await _loadData();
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

  Future<void> _loadData() async {
    if (totalCount == 0 && _page == 1) {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
    }

    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}attendanceTransaction/v1/getovertimeuserwise/";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      String usId = prefs.getString('userid')!;

      Map req = {
        "page": _page,
        "limit": 10,
        "userMasterID": usId,
        "startdate": startDate ?? '',
        "enddate": endDate ?? '',
      };

      await Network.postRequest<MyOverTimeModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => MyOverTimeModel.fromJson(json),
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) customToast(e.toString());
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
    double width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Overtime",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: width * 0.10,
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
                          "Filter",
                          style: setFilterTextStyle(context),
                          textAlign: TextAlign.start,
                        ),
                        setCloseIconStyle(context),
                      ],
                    ),
                    insetPadding: setPaddingStyle(context),
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(15.0)),
                    ),
                    content: const DateFilterDialog(),
                  ),
                );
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
                  await _loadData();
                }
              } else {
                customToast(AppColors.connectError);
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading,
            child: dataList.isNotEmpty
                ? Column(
                    children: [
                      if (startDateCtrl.text.isNotEmpty || endDateCtrl.text.isNotEmpty) filterCard(),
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
                                overtimeWidget(index),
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
                      if (startDateCtrl.text.isNotEmpty || endDateCtrl.text.isNotEmpty) filterCard(),
                      SizedBox(height: MediaQuery.of(context).size.height * 0.35),
                      const EmptyWidget(msg: 'No data available!'),
                    ],
                  ),
          ),
          Visibility(visible: loadMore || _loading, child: loadingProgressbar())
        ],
      ),
    );
  }

  Widget overtimeWidget(int index) {
    Data data = dataList[index];
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.width * 0.02,
          horizontal: MediaQuery.of(context).size.width * 0.04,
        ),
        decoration: primaryDecoration(),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5.0),
                    color: _getStatusColor(data.authorizationRequired),
                    border: Border.all(
                      color: _getStatusBorderColor(data.authorizationRequired),
                    ),
                  ),
                  child: Text(
                    _getAuthStatus(index),
                    style: setLeaveApplicationTextStyle(
                      context,
                      _getStatusBorderColor(data.authorizationRequired),
                    ),
                  ),
                ),
              ],
            ),
            _getField("assets/images/date.png", "Date", formatIndianDate(data.overTimeDate)),
            _getField("assets/images/track_employee.png", "Punch In",
                formatIndianDateAndTime(data.attendanceTransactionInDatetime)),
            _getField("assets/images/track_employee.png", "Punch Out",
                formatIndianDateAndTime(data.attendanceTransactionOutDateTime)),
            _getField("assets/images/overtime.png", "Overtime In", formatIndianDateAndTime(data.overTimeInDateTime)),
            _getField("assets/images/overtime.png", "Overtime Out", formatIndianDateAndTime(data.overTimeOutDateTime)),
            _getField("assets/images/clock.png", "Overtime Min", data.overTimeHourAndMin ?? '-'),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(shape: const StadiumBorder()),
                  onPressed: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ViewMyOvertimeScreen(data: data),
                        ),
                      );
                    } else {
                      customToast(AppColors.connectError);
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
              SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            ],
          ),
        ),
      ),
    );
  }

  String _getAuthStatus(int index) {
    int? status = dataList[index].authorizationRequired;
    bool isAutoApproved = dataList[index].autoApprove == true;
    if (status == null) {
      return '';
    }
    if (status == 0 || status == 1 || status == 2) {
      return "Pending";
    } else if (status == 3 && isAutoApproved) {
      return "Auto Approved";
    } else if (status == 3) {
      return "Accepted";
    } else if (status == 4) {
      return "Rejected";
    } else {
      return 'Cancelled';
    }
  }

  Color _getStatusColor(int? status) {
    if (status == null) return const Color(0xFFE0E0E0);
    switch (status) {
      case 0:
      case 1:
      case 2:
        return const Color(0xFFFFE5B7);
      case 3:
        return const Color(0xFFDBF9E8);
      case 4:
        return const Color(0xFFFFC3BF);
      default:
        return const Color(0xFFE0E0E0);
    }
  }

  Color _getStatusBorderColor(int? status) {
    if (status == null) return const Color(0xFF9E9E9E);
    switch (status) {
      case 0:
      case 1:
      case 2:
        return const Color(0xFFFCB63B);
      case 3:
        return const Color(0xFF4FA365);
      case 4:
        return const Color(0xFFF64D43);
      default:
        return const Color(0xFF9E9E9E);
    }
  }
}
