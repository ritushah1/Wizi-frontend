import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/env_var.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_auth_diloag.dart';
import 'package:provider/provider.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/network/network.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/overtime/OvertimeReqList_Model.dart' as overtime;
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'show_over_time_data_screen.dart';

class OverTimeReqScreen extends StatefulWidget {
  const OverTimeReqScreen({super.key});

  @override
  State<OverTimeReqScreen> createState() => _OverTimeReqScreenState();
}

class _OverTimeReqScreenState extends State<OverTimeReqScreen> {
  int _page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
  bool _loading = false;
  var startDate = "", endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  List<overtime.Data> datalist = [];
  List<int?> userIds = [];
  int? companyMasterID;
  int? reqStatus = 2;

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
        await _loadData();
      } else {
        connectionToast(context);
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (datalist.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          _page += 1;
        });
        await _loadData();
      } else {
        connectionToast(context);
        setState(() {
          _loading = false;
        });
      }
    }
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}authorizationRequest/v1/viewauthorizationrequestbyuseridforovertime";

      Map req = {
        paramBranchMasterID: "",
        paramCompanyMasterId: companyMasterID ?? "",
        "startdate": startDate,
        "enddate": endDate,
        "limit": 10,
        "page": _page,
        "userMasterID": userIds,
        "status": reqStatus ?? "",
      };

      await Network().Overtimereq(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0 && _page == 1) {
            datalist.clear();
          }
          totalCount = resp.totalcount ?? 0;
          resp.data?.forEach((element) {
            datalist.add(element);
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
      connectionToast(context);
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: AppBar(
          title: Text(
            "Overtime Request",
            style: setAppBarStyle(context),
          ),
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
          toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
          iconTheme: setIconThemeStyle(context),
          centerTitle: true,
          actions: [
            setActionIconStyle(
              context,
              icon: Icons.filter_alt_sharp,
              onTap: () async {
                var data = await showDialog(
                    barrierDismissible: false,
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                          title: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Overtime Req Filter",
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
                          content: const LeaveAuthFilter(
                            authorizationMasterTypeId: AuthorizationMasterTypes.overtime,
                          ),
                        ));
                if (data != null) {
                  companyMasterID = data["companyId"];
                  userIds = data['userid'];
                  reqStatus = data['status'];
                  if (data['startdate'] != null && data['startdate'] != '') {
                    startDate = data['startdate'];
                    startDateCtrl.text =
                        DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                  }
                  if (data['enddate'] != null && data['enddate'] != '') {
                    endDate = data['enddate'];
                    endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                  }

                  _page = 1;
                  totalCount = 0;
                  setState(() {
                    _loading = true;
                  });
                  await _loadData();
                }
              },
            )
          ],
        ),
        body: Stack(
          children: [
            Visibility(
                visible: !_loading || datalist.isNotEmpty,
                child: datalist.isNotEmpty
                    ? Column(
                        children: [
                          startDate == null || endDate == null || startDate == '' || endDate == ''
                              ? Container()
                              : filterCard(),
                          Expanded(
                            child: _overtime(),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          startDate == null || endDate == null || startDate == '' || endDate == ''
                              ? Container()
                              : filterCard(),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.3,
                          ),
                          const EmptyWidget(msg: 'Data Not Found!'),
                        ],
                      )),
            Visibility(visible: _loading, child: loadingProgressbar()),
          ],
        ));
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
          Expanded(
            child: Text(
              "$value",
              style: setTitleStyle(context),
              overflow: TextOverflow.fade,
            ),
          ),
        ],
      ),
    );
  }

  Widget _overtime() {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return ListView.builder(
      shrinkWrap: true,
      controller: scrollController,
      itemCount: datalist.length,
      itemBuilder: (context, index) {
        final dataList = datalist[index];
        return Column(
          children: [
            countWidget(index, totalCount, context),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: MediaQuery.of(context).size.width * 0.03,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 2.0,
                          offset: Offset(0.0, 5.0),
                        ),
                      ],
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        headerItem(height, width, dataList, profileFields),
                        const Divider(
                          thickness: 1,
                        ),
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      "Punch In Time",
                                      style: setSubTitleStyle(context),
                                    ),
                                    Text(
                                      "${dataList.overTimeCalculation!.attendanceTransaction?.inDatetime == null || dataList.overTimeCalculation!.attendanceTransaction!.inDatetime == "" ? '' : formatDateTime(dataList.overTimeCalculation!.attendanceTransaction!.inDatetime.toString())}",
                                      style: setTitleStyle(context),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              const VerticalDivider(thickness: 1.5),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      "Punch Out Time",
                                      style: setSubTitleStyle(context),
                                    ),
                                    Text(
                                      "${dataList.overTimeCalculation?.attendanceTransaction?.outDateTime == null || dataList.overTimeCalculation?.attendanceTransaction?.outDateTime == "" ? '' : formatDateTime(dataList.overTimeCalculation!.attendanceTransaction!.outDateTime.toString())}",
                                      style: setTitleStyle(context),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          thickness: 1,
                        ),
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      "OverTime In Date",
                                      style: setSubTitleStyle(context),
                                    ),
                                    Text(
                                      "${dataList.overTimeCalculation!.overTimeInDateTime == null || dataList.overTimeCalculation!.overTimeInDateTime == "" ? '' : formatDateTime(dataList.overTimeCalculation!.overTimeInDateTime.toString())}",
                                      style: setTitleStyle(context),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                              const VerticalDivider(thickness: 1.5),
                              Expanded(
                                child: Column(
                                  children: [
                                    Text(
                                      "OverTime Out Date",
                                      style: setSubTitleStyle(context),
                                    ),
                                    Text(
                                      "${dataList.overTimeCalculation!.overTimeOutDateTime == null || dataList.overTimeCalculation!.overTimeOutDateTime == "" ? '' : formatDateTime(dataList.overTimeCalculation!.overTimeOutDateTime.toString())}",
                                      style: setTitleStyle(context),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Divider(
                          thickness: 1,
                        ),
                        if (dataList.overTimeCalculation?.overTimeHourAndMin != null)
                          _getField(
                            "assets/images/minute.png",
                            "OverTime Min",
                            "${dataList.overTimeCalculation?.overTimeHourAndMin! == null || dataList.overTimeCalculation?.overTimeHourAndMin! == "" ? '' : dataList.overTimeCalculation?.overTimeHourAndMin!}",
                          ),
                        const Divider(
                          thickness: 1,
                        ),
                        showDataButton(width, dataList),
                        SizedBox(
                          height: height * 0.01,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            paddingWidget(index, totalCount)
          ],
        );
      },
    );
  }

  Widget headerItem(height, width, overtime.Data dataList, ProfileFieldsProvider profileFields) => Row(
        children: [
          Container(
            height: height * 0.065,
            padding: const EdgeInsets.only(right: 10, left: 5),
            child: Image.asset(
              "assets/images/customer.png",
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text(
                //   "${dataList.user == null || dataList.user == "" ? '' : dataList.user}\n(${dataList.userNumber})",
                //   overflow: TextOverflow.clip,
                //   style: setTitleStyle(context),
                // ),
                // InkWell(
                //             onTap: () async {
                //               var result = await checkConnectivity();
                //               if (result) {
                //                 Navigator.push(
                //                   context,
                //                   MaterialPageRoute(
                //                     builder: (context) => UserInfoScreen(
                //                       userId: dataList.userMasterId,
                //                     ),
                //                   ),
                //                 );
                //               } else {
                //                 connectionToast(context);
                //               }
                //             },
                //             child: Padding(
                //               padding: EdgeInsets.symmetric(horizontal: width * 0.01),
                //               child: Icon(
                //                 Icons.info_outline,
                //                 color: AppColors.secondaryColor,
                //                 // size: MediaQuery.of(context).size.width * 0.05,
                //               ),
                //             ),
                //           ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            "${dataList.user == null || dataList.user == "" ? '' : dataList.user}",
                            style: setTitleStyle(context),
                            overflow: TextOverflow.fade,
                          ),
                        ),
                        InkWell(
                          onTap: () async {
                            var result = await checkConnectivity();
                            if (result) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => UserInfoScreen(
                                    userId: int.parse(dataList.overTimeCalculation!.userMasterID!),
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
                        ),
                      ],
                    ),
                    if (profileFields.shouldShow(ProfileFieldKeys.contact))
                      Text(
                        "${dataList.userNumber != null && dataList.userNumber != '' ? '(${dataList.userNumber})' : ''}",
                        style: setTitleStyle(context),
                        overflow: TextOverflow.fade,
                      ),
                  ],
                ),

                SizedBox(
                  height: height * 0.01,
                ),
                Text(
                  "Date : ${dataList.overTimeCalculation?.overTimeDate != null ? DateFormat("dd-MM-yyyy").format(
                      DateTime.parse(dataList.overTimeCalculation!.overTimeDate.toString()),
                    ) : ''}",
                  style: setTitleStyle(context),
                ),
                SizedBox(
                  height: height * 0.01,
                )
              ],
            ),
          ),
          if (dataList.authstatus == 0)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: const Color(0xFFFFC3BF)),
                child: const Text(
                  "Rejected",
                  style: TextStyle(color: Color(0xFFF64D43), fontSize: 13),
                ),
              ),
            ),
          if (dataList.authstatus == 1)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: const Color(0xFFDBF9E8)),
                child: const Text(
                  "Approved",
                  style: const TextStyle(color: Color(0xFF4FA365), fontSize: 13),
                ),
              ),
            ),
          if (dataList.authstatus == 2)
            Padding(
              padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), color: const Color(0xFFFFE5B7)),
                child: const Text(
                  "Pending",
                  style: TextStyle(color: Color(0xFFFCB63B), fontSize: 13),
                ),
              ),
            ),
        ],
      );

  Widget showDataButton(width, dataList) => Align(
        alignment: Alignment.centerRight,
        child: Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: ElevatedButton(
            onPressed: () async {
              var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ShowOverTimeData(data: dataList),
                ),
              );
              if (data != null) {
                if (mounted)
                  setState(() {
                    _loading = true;
                    datalist.clear();

                    _page = 1;
                    totalCount = 0;
                  });
                await _loadData();
              }
            },
            child: Text(
              "Show Data",
              style: setTitleStyle(context),
            ),
          ),
        ),
      );

  Widget filterCard() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        height: MediaQuery.of(context).size.height * 0.1,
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
            ],
          ),
        ),
      ),
    );
  }

  String formatDateTime(String dateTimeString) {
    DateTime dateTime = DateTime.parse(dateTimeString);
    dateTime = dateTime.add(const Duration(hours: 5, minutes: 30));

    // Format the time with AM/PM
    String formattedDateTime = DateFormat('dd-MM-yyyy hh:mm a').format(dateTime);

    return formattedDateTime;
  }
}
