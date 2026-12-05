import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/dashboardteam_model.dart' as dashboardmyteam;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../custom_widgets/user_info/user_calendar_details.dart';
import '../../../custom_widgets/user_info/user_info_screen.dart';
import '../../../provider/permission/field_visibility_provider.dart';

class TeamAttendanceScreen extends StatefulWidget {
  final ValueNotifier<String?>? dateNotifier;
  const TeamAttendanceScreen({super.key, this.dateNotifier});

  @override
  State<TeamAttendanceScreen> createState() => _TeamAttendanceScreenState();
}

class _TeamAttendanceScreenState extends State<TeamAttendanceScreen> {
  bool loading = false;
  List<dashboardmyteam.Data> teamDataList = [];
  List<dashboardmyteam.Data> duplicateList = [];
  var scrollController = ScrollController();
  String? teamAttendancedate;
  var selected_date = "Today";
  String? attedanceInForm = "";

  void _onDateChanged() {
    if (mounted) {
      setState(() {
        teamAttendancedate = widget.dateNotifier?.value;
      });
      _loadData();
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      widget.dateNotifier?.addListener(_onDateChanged);
      teamAttendancedate = widget.dateNotifier?.value;
      await _loadData();
    });
  }

  @override
  void dispose() {
    widget.dateNotifier?.removeListener(_onDateChanged);
    super.dispose();
  }

  Widget _buildStatusChips({
    bool? isHoliday,
    String? holidayName,
    bool? isWeekoff,
    String? weekoffName,
    bool? isLeave,
    String? leaveNames,
    bool? isWorkFromHome,
    String? workFromHomeName,
    dashboardmyteam.AttendanceData? attendanceData,
  }) {
    List<Widget> chips = [];

    // Check for punch in/out status FIRST
    if (attendanceData != null) {
      bool hasPunchIn = attendanceData.inDatetime != null && attendanceData.inDatetime!.isNotEmpty;
      bool hasPunchOut = attendanceData.outDateTime != null && attendanceData.outDateTime!.isNotEmpty;

      // If both punched in and out, show only punched out
      if (hasPunchOut) {
        chips.add(_statusChip("Punched Out", Colors.red.shade300));
      }
      // If only punched in, show punched in
      else if (hasPunchIn) {
        chips.add(_statusChip("Punched In", Colors.green.shade300));
      }
      // If no punch in or out, show not punched in
      else {
        chips.add(_statusChip("Not Punched In", Colors.blue.shade300));
      }
    } else {
      // No attendance data at all
      chips.add(_statusChip("Not Punched In", Colors.blue.shade300));
    }

    if (isHoliday == true && holidayName != null && holidayName.isNotEmpty) {
      chips.add(_statusChip(holidayName, Colors.blue.shade300));
    }

    if (isWeekoff == true && weekoffName != null && weekoffName.isNotEmpty) {
      chips.add(_statusChip(weekoffName, Colors.blue));
    }

    if (isLeave == true && leaveNames != null && leaveNames.isNotEmpty) {
      chips.add(_statusChip(leaveNames, Colors.red));
    }

    if (isWorkFromHome == true && workFromHomeName != null && workFromHomeName.isNotEmpty) {
      chips.add(_statusChip(workFromHomeName, Colors.pink.shade200));
    }

    if (chips.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Wrap(
              alignment: WrapAlignment.start,
              spacing: 8,
              runSpacing: 8,
              children: chips,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusChip(String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: color, width: 1),
      ),
      child: Text(label,
          textAlign: TextAlign.left,
          style: setGreySub2TitleStyle(context).copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          )),
    );
  }

  String getEmployeeWithBracesCode(dynamic details) {
    dashboardmyteam.Employee? userMaster = details is dashboardmyteam.Employee ? details : null;
    if (userMaster == null ||
        userMaster.employeeJoiningDetails == null ||
        userMaster.employeeJoiningDetails!.isEmpty ||
        userMaster.employeeJoiningDetails?.first.employeeCode == null ||
        userMaster.employeeJoiningDetails?.first.employeeCode.toString().trim() == '') {
      return '';
    } else {
      return "( ${userMaster.employeeJoiningDetails!.first.employeeCode!} )";
    }
  }

  _loadData() async {
    if (!mounted) return;
    setState(() {
      loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");
      attedanceInForm = prefs.getString("attendanceInForm");

      String url = AppColors.baseURL + teamattendance;
      Map req = {
        paramUserMasterId: "$userId",
        "AttendanceDate": teamAttendancedate,
      };

      await Network.postRequest<dashboardmyteam.DashboardTeam>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => dashboardmyteam.DashboardTeam.fromJson(json),
      ).then((resp) {
        if (!mounted) return;
        if (resp.status == 200) {
          teamDataList.clear();
          duplicateList.clear();

          resp.data?.forEach((element) {
            teamDataList.add(element);
            duplicateList.add(element);
          });

          setState(() {
            loading = false;
          });
        } else if (resp.status == sessionTimeout) {
          setState(() {
            loading = false;
          });
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            loading = false;
          });
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            loading = false;
          });
          customToast(e.toString());
          print(e.toString());
        }
      });
    } else {
      if (mounted) {
        setState(() {
          loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      body: Stack(
        children: [
          !loading
              ? Column(
                  children: [
                    Container(
                      color: Colors.grey,
                      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
                      child: TextField(
                        onTapOutside: (event) {
                          FocusManager.instance.primaryFocus?.unfocus();
                        },
                        onChanged: (value) {
                          filterSearchResults(value);
                        },
                        style: setTitleStyle(context),
                        decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            hintText: "Search here",
                            hintStyle: setTitleStyle(context),
                            contentPadding: const EdgeInsets.only(left: 10.0),
                            prefixIcon: const Icon(Icons.search),
                            border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(15.0)))),
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.01),
                    Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: teamDataList.length,
                        itemBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.02),
                            child: TeamList(index, profileFields),
                          );
                        },
                      ),
                    ),
                  ],
                )
              : Visibility(visible: loading, child: loadingProgressbar()),
        ],
      ),
    );
  }

  Widget TeamList(index, ProfileFieldsProvider profileFields) {
    return Container(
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
          Row(
            children: [
              Container(
                margin: EdgeInsets.only(
                  left: MediaQuery.of(context).size.width * 0.045,
                  top: MediaQuery.of(context).size.width * 0.030,
                ),
                width: MediaQuery.of(context).size.width * 0.13,
                height: MediaQuery.of(context).size.width * 0.13,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.grey),
                ),
                child: Center(
                  child: teamDataList[index].employee?.photo == null ||
                          teamDataList[index].employee?.photo == 'null' ||
                          teamDataList[index].employee?.photo == ''
                      ? UserImageAlt(
                          teamDataList[index].employee?.displayName ?? '', MediaQuery.of(context).size.width * 0.04)
                      : CircleAvatar(
                          radius: MediaQuery.of(context).size.width * 0.06,
                          backgroundImage: NetworkImage(
                            "${AppColors.baseURL}uploads/user/photo/" + teamDataList[index].employee!.photo.toString(),
                          ),
                        ),
                ),
              ),
              //
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.045,
                    top: MediaQuery.of(context).size.width * 0.030,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Wrap(
                        alignment: WrapAlignment.start,
                        runSpacing: 0,
                        spacing: 0,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        // mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            "Name : ${teamDataList[index].employee?.displayName ?? ''}",
                            style: setTeamTextStyle(context),
                          ),
                          Text(
                            " ${getEmployeeWithBracesCode(teamDataList[index].employee)} ",
                          ),
                          const SizedBox(width: 5),
                          GestureDetector(
                            onTap: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => UserInfoScreen(userId: teamDataList[index].userMasterID),
                                  ),
                                );
                              } else {
                                customToast(AppColors.connectError);
                              }
                            },
                            child: Icon(
                              Icons.info_outline,
                              size: MediaQuery.of(context).size.width * 0.06,
                              color: AppColors.infoIconColor,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: (profileFields.shouldShow(ProfileFieldKeys.contact))
                                ? RichText(
                                    textAlign: TextAlign.start,
                                    text: TextSpan(
                                      text: "Contact Number : ${teamDataList[index].employee?.userNumber}",
                                      style: setTeamTextStyle(context),
                                    ),
                                  )
                                : SizedBox(),
                          ),
                          IconButton(
                            onPressed: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => UserCalendarDetailsWidget(
                                        userId: teamDataList[index].userMasterID.toString(),
                                        isFromMyTeam: true,
                                      ),
                                    ));
                              } else {
                                customToast(AppColors.connectError);
                              }
                            },
                            icon: Icon(
                              Icons.calendar_month,
                              size: MediaQuery.of(context).size.width * 0.07,
                            ),
                            color: AppColors.iconColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Divider(thickness: 1),
          _buildStatusChips(
            isHoliday: teamDataList[index].isHoliday,
            holidayName: teamDataList[index].holidayName,
            isWeekoff: teamDataList[index].isWeekoff,
            weekoffName: teamDataList[index].weekoffName,
            isLeave: teamDataList[index].isLeave,
            leaveNames: teamDataList[index].leaveNames,
            isWorkFromHome: teamDataList[index].isWorkFromHome,
            workFromHomeName: teamDataList[index].workFromHomeName,
            attendanceData: teamDataList[index].attendanceData,
          ),
          attedanceInForm == "InOut" || attedanceInForm == "" || attedanceInForm == null
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Row(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Punch In : ",
                                style: setTeamTextStyle(context),
                              ),
                              teamDataList[index].attendanceData == null || teamDataList[index].attendanceData == ""
                                  ? Text(
                                      "-- : --",
                                      style: setHomePunchInPunchOut(context),
                                    )
                                  : teamDataList[index].attendanceData?.inDatetime == null ||
                                          teamDataList[index].attendanceData?.inDatetime == ""
                                      ? Text(
                                          "-- : --",
                                          style: setHomePunchInPunchOut(context),
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: Text(
                                            '${DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.parse(teamDataList[index].attendanceData!.inDatetime.toString()).toLocal())}',
                                            style: setHomePunchInPunchOut(context),
                                          ),
                                        ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                "Punch Out : ",
                                style: setTeamTextStyle(context),
                              ),
                              teamDataList[index].attendanceData == null || teamDataList[index].attendanceData == ""
                                  ? Text(
                                      "-- : --",
                                      style: setHomePunchInPunchOut(context),
                                    )
                                  : teamDataList[index].attendanceData?.outDateTime == null ||
                                          teamDataList[index].attendanceData?.outDateTime == ""
                                      ? Text(
                                          "-- : --",
                                          style: setHomePunchInPunchOut(context),
                                        )
                                      : Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: Text(
                                            '${DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.parse(teamDataList[index].attendanceData!.outDateTime.toString()).toLocal())}',
                                            style: setHomePunchInPunchOut(context),
                                          ),
                                        ),
                            ],
                          ),
                          const SizedBox(
                            height: 5,
                          ),
                        ],
                      ),
                      //
                    ],
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                  child: Row(
                    // crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "Attendance : ",
                            style: setTeamTextStyle(context),
                          ),
                          Text(
                            teamDataList[index].attendanceData?.fulldayhalfday == "1"
                                ? "Present"
                                : teamDataList[index].attendanceData?.fulldayhalfday == "0.5"
                                    ? "Half Day"
                                    : teamDataList[index].attendanceData?.fulldayhalfday == "0"
                                        ? "Absent"
                                        : teamDataList[index].attendanceData?.inDatetime == null ||
                                                teamDataList[index].attendanceData?.inDatetime == ""
                                            ? "Attendance Not Found"
                                            : "Not Punchout",
                            style: setHomePunchInPunchOut(context),
                          ),
                        ],
                      ),

                      //
                    ],
                  ),
                ),
        ],
      ),
    );
  }

// search field
  void filterSearchResults(String query) {
    List<dashboardmyteam.Data> dummySearchList = [];
    dummySearchList.addAll(duplicateList);
    if (query.length > 0) {
      List<dashboardmyteam.Data> dummyListData = <dashboardmyteam.Data>[];
      dummySearchList.forEach((item) {
        String name = '${"${item.employee!.displayName}"}'.toLowerCase();
        if (name.contains(query.toLowerCase())) {
          dummyListData.add(item);
        }
      });
      setState(() {
        teamDataList.clear();
        teamDataList.addAll(dummyListData);
      });
      return;
    } else {
      teamDataList.clear();
      teamDataList.addAll(duplicateList);
      setState(() {});
    }
  }
}
