import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/main.dart';
import 'package:intl/intl.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/common_ui_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/req_constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/misc_dialog/date_filter_dialog.dart';
import '../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../models/Outside Attendance/outside_attendance__list_model.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';

class MyOutsideAttendance extends StatefulWidget {
  const MyOutsideAttendance({super.key});

  @override
  State<MyOutsideAttendance> createState() => _MyOutsideAttendanceState();
}

class _MyOutsideAttendanceState extends State<MyOutsideAttendance> {
  bool _loading = true;
  var scrollController = ScrollController();
  List<Data> dataList = [];
  List<int?> users = [];
  var startDate = "";
  var endDate = "";
  int _page = 1;
  int totalCount = 0;

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _page += 1;
          totalCount = 0;
          _loading = true;
        });
        _loadData();
      } else {
        connectionToast(context);
      }
    }
  }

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
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      DateTime now = DateTime.now();
      DateTime startDt = DateTime(now.year, now.month, 1);
      DateTime endDt = DateTime(now.year, now.month + 1, 0);
      startDate = DateFormat('yyyy-MM-dd').format(startDt);
      endDate = DateFormat('yyyy-MM-dd').format(endDt);
      startDateCtrl.text = DateFormat('dd-MM-yyyy').format(startDt);
      endDateCtrl.text = DateFormat('dd-MM-yyyy').format(endDt);
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        connectionToast(context);
      }
    });
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt("companyId");
      String url = AppColors.baseURL + OutsideAttendanceDataUrl;
      String? userId = prefs.getString("userid");
      DateTime startDateParsed = DateFormat('dd-MM-yyyy').parse(startDateCtrl.text);
      DateTime endDateParsed = DateFormat('dd-MM-yyyy').parse(endDateCtrl.text);
      String startDateFormatted = DateFormat('yyyy-MM-dd').format(startDateParsed);
      String endDateFormatted = DateFormat('yyyy-MM-dd').format(endDateParsed);
      Map req;
      if (startDate.isNotEmpty) {
        req = {
          paramCompanyMasterId: companyId,
          "startdate": startDate,
          "enddate": endDate,
          "limit": "10",
          "page": _page,
          "searchQuery": "",
          paramUserMasterId: [userId]
        };
      } else {
        req = {
          paramCompanyMasterId: companyId,
          "startdate": startDateFormatted,
          "enddate": endDateFormatted,
          "limit": "10",
          "page": _page,
          "searchQuery": "",
          paramUserMasterId: [userId]
        };
      }

      await Network.postRequest<OutsideAttendanceListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => OutsideAttendanceListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0 && _page == 1) {
            dataList.clear();
          }
          totalCount = resp.totalcount??0;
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
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text("My Outside Attendance", style: setAppBarStyle(context)),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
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
                              borderRadius: BorderRadius.all(Radius.circular(15.0))),
                          content: const DateFilterDialog(),
                        ));
                if (data != null) {
                  startDate = data[paramStartDate];
                  endDate = data[paramEndDate];
                  startDateCtrl.text = DateFormat("dd-MM-yyyy")
                      .format(DateTime.parse(startDate.toString()).toLocal());
                  endDateCtrl.text =
                      DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                  setState(() {
                    _loading = true;
                    dataList.clear();
                  });
                  await _loadData();
                }
              } else {
                connectionToast(context);
              }
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || dataList.isNotEmpty,
            child: dataList.isNotEmpty
                ? Column(
                    children: [
                      startDate == '' || endDate == '' ? Container() : filterCard(),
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
                                paddingWidget(index,totalCount)

                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  )
                : Column(
                    children: [
                      startDate == '' || endDate == '' ? Container() : filterCard(),
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.3,
                      ),
                      const EmptyWidget(msg: 'No data available!'),
                    ],
                  ),
          ),
          Visibility(visible: _loading, child: loadingProgressbar())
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
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 55,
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
                        MediaQuery.of(context).size.height >= 1000 ? 90 : 55,
                      )),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget outsideAttendanceCard(int index) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.001,
        horizontal: MediaQuery.of(context).size.width * 0.01,
      ),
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
                _getField("assets/images/customer.png", "Employee Name",
                    dataList[index].userMaster!.displayName.toString()),
                _getField("assets/images/calendar.png", "From Date",
                    '${DateFormat('dd-MM-yyyy').format(DateTime.parse(dataList[index].fromDate.toString()))}'),
                _getField("assets/images/calendar.png", "To Date",
                    '${DateFormat('dd-MM-yyyy').format(DateTime.parse(dataList[index].toDate.toString()))}'),
              ],
            )
          ],
        ),
      ),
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
}
