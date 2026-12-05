import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_simple_treeview/flutter_simple_treeview.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/immediate_my_team/immediate_my_team.dart' as Immediate;
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../custom_widgets/user_info/user_calendar_details.dart';

class MyTeamScreen extends StatefulWidget {
  final ValueNotifier<String?>? dateNotifier;
  const MyTeamScreen({Key? key, this.dateNotifier}) : super(key: key);

  @override
  _MyTeamScreenState createState() => _MyTeamScreenState();
}

class _MyTeamScreenState extends State<MyTeamScreen> {
  bool loading = false;
  Immediate.Data? teamDataList;
  List<Immediate.Child> teamChildList = [];
  var scrollController = ScrollController();
  var selected_date = "Today";
  String? attedanceInForm = "";
  List<empName> _selectedUser = [];
  String? userId;
  String? teamAttendancedate;
  String? userMasterId;
  static const String _myTeamCacheKey = 'my_team_data';

  void _onDateChanged() {
    if (mounted) {
      setState(() {
        teamAttendancedate = widget.dateNotifier?.value;
      });
      loadMyTeam(userMasterId == null ? userId : userMasterId);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      userId = prefs.getString('userid') ?? '';
      attedanceInForm = prefs.getString("attendanceInForm");
      widget.dateNotifier?.addListener(_onDateChanged);
      teamAttendancedate = widget.dateNotifier?.value;
      await loadMyTeam(userId);
    });
  }

  @override
  void dispose() {
    widget.dateNotifier?.removeListener(_onDateChanged);
    super.dispose();
  }

  loadMyTeam(userid) async {
    if (!mounted) return;
    setState(() {
      loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL +
          'reportTo/v1/reportstoImmediateChild?$paramUserMasterId=${userid.toString()}&date=${teamAttendancedate}';

      try {
        var resp = await Network.getRequest<Immediate.ImmediateMyTeamModel>(
          url: url,
          fromJson: (json) => Immediate.ImmediateMyTeamModel.fromJson(json),
        );

        if (!mounted) return;

        if (resp.status == 200) {
          teamChildList.clear();
          teamDataList = resp.data;
          if (_selectedUser.isEmpty) {
            _selectedUser.add(
              empName(
                  displayName: teamDataList?.currentUser?.displayName.toString() ?? "",
                  userMasterId: teamDataList?.currentUser?.userMasterID.toString() ?? ""),
            );
          }

          List<String> id = [];

          _selectedUser.forEach((element) {
            id.add(element.userMasterId);
          });

          if (!id.contains(teamDataList?.currentUser?.userMasterID.toString())) {
            _selectedUser.add(
              empName(
                  displayName: teamDataList?.currentUser?.displayName.toString() ?? "",
                  userMasterId: teamDataList?.currentUser?.userMasterID.toString() ?? ""),
            );
          }

          teamChildList.addAll(resp.data?.child ?? []);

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
      } catch (e) {
        if (mounted) {
          setState(() {
            loading = false;
          });
          customToast(AppColors.baseError);
        }
      }
    } else {
      if (mounted) {
        setState(() {
          loading = false;
        });
        connectionToast(context);
      }
    }
  }

  String getAttendanceStatus(List<Immediate.AttendanceTransactions>? attendanceTransactions) {
    if (attendanceTransactions == null || attendanceTransactions.isEmpty) {
      return "Attendance Not Found";
    }

    var transaction = attendanceTransactions[0];
    var fullDayHalfDay = transaction.fulldayhalfday;
    var inDatetime = transaction.inDatetime;

    switch (fullDayHalfDay) {
      case "1":
        return "Present";
      case "0.5":
        return "Half Day";
      case "0":
        return "Absent";
      default:
        if (inDatetime == null || inDatetime.isEmpty) {
          return "Attendance Not Found";
        } else {
          return "Not Punchout";
        }
    }
  }

  String getEmployeeWithBracesCode(dynamic details) {
    Immediate.CurrentUser? userMaster = details is Immediate.CurrentUser ? details : null;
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

  String getEmployeeWithBracesCodeChild(dynamic details) {
    Immediate.Employee? userMaster = details is Immediate.Employee ? details : null;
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

  Widget _buildStatusChips({
    bool? isHoliday,
    String? holidayName,
    bool? isWeekoff,
    String? weekoffName,
    bool? isLeave,
    String? leaveNames,
    bool? isWorkFromHome,
    String? workFromHomeName,
    List<Immediate.AttendanceTransactions>? attendanceTransactions,
  }) {
    List<Widget> chips = [];

    // Check for punch in/out status FIRST
    if (attendanceTransactions != null && attendanceTransactions.isNotEmpty) {
      var transaction = attendanceTransactions[0];

      bool hasPunchIn = transaction.inDatetime != null && transaction.inDatetime!.isNotEmpty;
      bool hasPunchOut = transaction.outDateTime != null && transaction.outDateTime!.isNotEmpty;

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
      // No attendance transactions at all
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
      child: Text(
        label,
        textAlign: TextAlign.left,
        style: setGreySub2TitleStyle(context).copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    return Scaffold(
      body: Stack(
        children: [
          !loading
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _selectedUser.isNotEmpty
                        ? SizedBox(
                            width: MediaQuery.of(context).size.width,
                            height: MediaQuery.of(context).size.width * 0.14,
                            child: ListView.builder(
                              itemCount: _selectedUser.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                  child: InkWell(
                                    onTap: () async {
                                      if (index != 0) {
                                        await loadMyTeam(_selectedUser[index].userMasterId);
                                        userMasterId = _selectedUser[index].userMasterId;
                                      } else {
                                        empName temp = _selectedUser[index];
                                        _selectedUser.clear();
                                        _selectedUser.add(temp);
                                        userMasterId = _selectedUser[index].userMasterId;
                                        await loadMyTeam(_selectedUser[index].userMasterId);
                                      }
                                    },
                                    child: Material(
                                      borderRadius: BorderRadius.circular(10),
                                      elevation: 3,
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: const BoxDecoration(),
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              _selectedUser[index].displayName,
                                              style: setTitleStyle(context),
                                            ),
                                            if (index > 0)
                                              const SizedBox(
                                                width: 10,
                                              ),
                                            if (index > 0)
                                              InkWell(
                                                onTap: () async {
                                                  // if (index != 0) {
                                                  _selectedUser.removeAt(index);
                                                  await loadMyTeam(
                                                    _selectedUser[index - 1].userMasterId,
                                                  );
                                                  // }
                                                  // else {
                                                  //   empName temp =
                                                  //       _selectedUser.first;
                                                  //   _selectedUser.clear();
                                                  //   _selectedUser.add(temp);
                                                  //   await loadMyTeam(
                                                  //     _selectedUser
                                                  //         .first.userMasterId,
                                                  //   );
                                                  // }
                                                  setState(() {});
                                                },
                                                child: const Icon(
                                                  Icons.close,
                                                  color: Colors.black,
                                                  size: 20,
                                                ),
                                              )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          )
                        : Container(),
                    Padding(
                      padding: const EdgeInsets.all(10),
                      child: Container(
                        decoration: primaryDecoration(),
                        child: Column(
                          children: [
                            ListTile(
                              title: Wrap(
                                // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Name : ${teamDataList?.currentUser?.displayName ?? ""}",
                                  ),
                                  Text(
                                    " ${getEmployeeWithBracesCode(teamDataList?.currentUser)} ",
                                  ),
                                  InkWell(
                                    onTap: () async {
                                      var result = await checkConnectivity();
                                      if (result) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => UserInfoScreen(
                                              userId: teamDataList?.currentUser?.userMasterID,
                                            ),
                                          ),
                                        );
                                      } else {
                                        connectionToast(context);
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
                              subtitle: profileFields.shouldShow(ProfileFieldKeys.contact)
                                  ? Text("Contact Number : ${teamDataList?.currentUser?.userNumber ?? ""}")
                                  : null,
                              leading: teamDataList?.currentUser?.photo == null ||
                                      teamDataList?.currentUser?.photo == 'null' ||
                                      teamDataList?.currentUser?.photo == ''
                                  ? UserImageAlt(teamDataList?.currentUser?.displayName ?? '',
                                      MediaQuery.of(context).size.width * 0.04)
                                  : CircleAvatar(
                                      radius: MediaQuery.of(context).size.width * 0.06,
                                      backgroundImage: NetworkImage(
                                        "${AppColors.baseURL}uploads/user/photo/" +
                                            teamDataList!.currentUser!.photo.toString(),
                                      ),
                                    ),
                            ),
                            const Divider(
                              indent: 10,
                              endIndent: 10,
                              height: 1,
                            ),
                            _buildStatusChips(
                              isHoliday: teamDataList?.currentUser?.isHoliday,
                              holidayName: teamDataList?.currentUser?.holidayName,
                              isWeekoff: teamDataList?.currentUser?.isWeekoff,
                              weekoffName: teamDataList?.currentUser?.weekoffName,
                              isLeave: teamDataList?.currentUser?.isLeave,
                              leaveNames: teamDataList?.currentUser?.leaveNames,
                              isWorkFromHome: teamDataList?.currentUser?.isWorkFromHome,
                              workFromHomeName: teamDataList?.currentUser?.workFromHomeName,
                              attendanceTransactions: teamDataList?.currentUser?.attendanceTransactions,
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
                                                teamDataList?.currentUser?.attendanceTransactions == null ||
                                                        teamDataList?.currentUser?.attendanceTransactions == ""
                                                    ? Text(
                                                        "-- : --",
                                                        style: setHomePunchInPunchOut(context),
                                                      )
                                                    : teamDataList!.currentUser == null ||
                                                            teamDataList!
                                                                .currentUser!.attendanceTransactions!.isEmpty ||
                                                            teamDataList?.currentUser?.attendanceTransactions?[0]
                                                                    .inDatetime ==
                                                                null ||
                                                            teamDataList?.currentUser?.attendanceTransactions?[0]
                                                                    .inDatetime ==
                                                                ""
                                                        ? Text(
                                                            "-- : --",
                                                            style: setHomePunchInPunchOut(context),
                                                          )
                                                        : Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Text(
                                                              '${DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.parse(teamDataList!.currentUser!.attendanceTransactions![0].inDatetime.toString()).toLocal())}',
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
                                                teamDataList?.currentUser?.attendanceTransactions == null ||
                                                        teamDataList?.currentUser?.attendanceTransactions == ""
                                                    ? Text(
                                                        "-- : --",
                                                        style: setHomePunchInPunchOut(context),
                                                      )
                                                    : teamDataList?.currentUser == null ||
                                                            teamDataList!
                                                                .currentUser!.attendanceTransactions!.isEmpty ||
                                                            teamDataList?.currentUser?.attendanceTransactions?[0]
                                                                    .outDateTime ==
                                                                null ||
                                                            teamDataList?.currentUser?.attendanceTransactions?[0]
                                                                    .outDateTime ==
                                                                ""
                                                        ? Text(
                                                            "-- : --",
                                                            style: setHomePunchInPunchOut(context),
                                                          )
                                                        : Padding(
                                                            padding: const EdgeInsets.all(5),
                                                            child: Text(
                                                              '${DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.parse(teamDataList!.currentUser!.attendanceTransactions![0].outDateTime.toString()).toLocal())}',
                                                              style: setHomePunchInPunchOut(context),
                                                            ),
                                                          ),
                                              ],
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
                                              getAttendanceStatus(teamDataList?.currentUser?.attendanceTransactions),
                                              style: setHomePunchInPunchOut(context),
                                            ),
                                          ],
                                        ),

                                        //
                                      ],
                                    ),
                                  ),
                            const Divider(
                              indent: 10,
                              endIndent: 10,
                              height: 1,
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  _iconButton(
                                    context,
                                    onTap: () async {
                                      var result = await checkConnectivity();
                                      if (result) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => UserCalendarDetailsWidget(
                                              userId: teamDataList!.currentUser!.userMasterID.toString(),
                                              isFromMyTeam: true,
                                            ),
                                          ),
                                        );
                                      } else {
                                        customToast(AppColors.connectError);
                                      }
                                    },
                                    icon: Icons.calendar_month,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: SingleChildScrollView(
                        child: TreeView(
                          indent: 0,
                          treeController: TreeController(allNodesExpanded: true),
                          nodes: _buildTreeNodes(teamChildList, profileFields),
                        ),
                      ),
                    ),
                  ],
                )
              : const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }

  List<TreeNode> _buildTreeNodes(List<Immediate.Child> children, ProfileFieldsProvider profileFields) {
    return children.map((child) {
      return TreeNode(
        content: Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: primaryDecoration(),
              child: InkWell(
                onTap: () async {
                  await loadMyTeam(child.userMasterID);
                },
                child: Column(
                  children: [
                    ListTile(
                      title: Wrap(
                        // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Name : ${child.employee?.displayName ?? ''}"),
                          Text(
                            " ${getEmployeeWithBracesCodeChild(child.employee)} ",
                          ),
                          InkWell(
                            onTap: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => UserInfoScreen(
                                      userId: child.userMasterID,
                                    ),
                                  ),
                                );
                              } else {
                                connectionToast(context);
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
                      subtitle: profileFields.shouldShow(ProfileFieldKeys.contact)
                          ? Text("Contact Number : ${child.employee?.userNumber ?? ''}")
                          : null,
                      leading: child.employee?.photo == null ||
                              child.employee?.photo == 'null' ||
                              child.employee?.photo == ''
                          ? UserImageAlt(child.employee?.displayName ?? '', MediaQuery.of(context).size.width * 0.04)
                          : CircleAvatar(
                              radius: MediaQuery.of(context).size.width * 0.06,
                              backgroundImage: NetworkImage(
                                "${AppColors.baseURL}uploads/user/photo/" + child.employee!.photo.toString(),
                              ),
                            ),
                    ),
                    const Divider(
                      indent: 10,
                      endIndent: 10,
                      height: 1,
                    ),
                    _buildStatusChips(
                      isHoliday: child.isHoliday,
                      holidayName: child.holidayName,
                      isWeekoff: child.isWeekoff,
                      weekoffName: child.weekoffName,
                      isLeave: child.isLeave,
                      leaveNames: child.leaveNames,
                      isWorkFromHome: child.isWorkFromHome,
                      workFromHomeName: child.workFromHomeName,
                      attendanceTransactions: child.employee?.attendanceTransactions,
                    ),
                    const Divider(
                      indent: 10,
                      endIndent: 10,
                      height: 1,
                    ),
                    attedanceInForm == "InOut" || attedanceInForm == "" || attedanceInForm == null
                        ? Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 15,
                            ),
                            child: Row(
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
                                        child.employee?.attendanceTransactions == null ||
                                                child.employee!.attendanceTransactions!.isEmpty ||
                                                child.employee?.attendanceTransactions == ""
                                            ? Text(
                                                "-- : --",
                                                style: setHomePunchInPunchOut(context),
                                              )
                                            : child.employee!.attendanceTransactions!.isEmpty ||
                                                    child.employee?.attendanceTransactions![0].inDatetime == null ||
                                                    child.employee?.attendanceTransactions![0].inDatetime == ""
                                                ? Text(
                                                    "-- : --",
                                                    style: setHomePunchInPunchOut(context),
                                                  )
                                                : Padding(
                                                    padding: const EdgeInsets.all(5),
                                                    child: Text(
                                                      '${DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.parse(child.employee!.attendanceTransactions![0].inDatetime.toString()).toLocal())}',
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
                                        child.employee?.attendanceTransactions == null ||
                                                child.employee?.attendanceTransactions == ""
                                            ? Text(
                                                "-- : --",
                                                style: setHomePunchInPunchOut(context),
                                              )
                                            : child.employee?.attendanceTransactions == null ||
                                                    child.employee!.attendanceTransactions!.isEmpty ||
                                                    child.employee?.attendanceTransactions![0].outDateTime == null ||
                                                    child.employee?.attendanceTransactions![0].outDateTime == ""
                                                ? Text(
                                                    "-- : --",
                                                    style: setHomePunchInPunchOut(context),
                                                  )
                                                : Padding(
                                                    padding: const EdgeInsets.all(5),
                                                    child: Text(
                                                      '${DateFormat('dd-MM-yyyy hh:mm a').format(DateTime.parse(child.employee!.attendanceTransactions![0].outDateTime.toString()).toLocal())}',
                                                      style: setHomePunchInPunchOut(context),
                                                    ),
                                                  ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      "Attendance : ",
                                      style: setTeamTextStyle(context),
                                    ),
                                    Text(
                                      getAttendanceStatus(child.employee?.attendanceTransactions),
                                      style: setGreyTitleStyle(context).copyWith(color: AppColors.primaryBtnColor),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                    const Divider(
                      indent: 10,
                      endIndent: 10,
                      height: 1,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          _iconButton(
                            context,
                            onTap: () async {
                              var result = await checkConnectivity();
                              if (result) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => UserCalendarDetailsWidget(
                                      userId: child.userMasterID.toString(),
                                      isFromMyTeam: true,
                                    ),
                                  ),
                                );
                              } else {
                                customToast(AppColors.connectError);
                              }
                            },
                            icon: Icons.calendar_month,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }).toList();
  }

  Widget _iconButton(context, {IconData? icon, VoidCallback? onTap}) {
    if (MediaQuery.of(context).size.width >= 600) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.02,
          vertical: MediaQuery.of(context).size.height * 0.002,
        ),
        child: CircleAvatar(
          backgroundColor: AppColors.primaryColor,
          radius: 25,
          child: IconButton(
            padding: EdgeInsets.only(
              right: MediaQuery.of(context).size.width * 0.01,
            ),
            icon: Icon(
              icon,
              color: Colors.white,
              size: MediaQuery.of(context).size.width / 15,
            ),
            onPressed: onTap,
          ),
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.02,
          vertical: MediaQuery.of(context).size.height * 0.01,
        ),
        child: CircleAvatar(
          backgroundColor: AppColors.primaryColor,
          radius: 18,
          child: IconButton(
            padding: EdgeInsets.only(
              right: MediaQuery.of(context).size.width * 0.00,
            ),
            icon: Icon(
              icon,
              color: Colors.white,
              size: MediaQuery.of(context).size.width / 20,
            ),
            onPressed: onTap,
          ),
        ),
      );
    }
  }
}

class empName {
  final String displayName;
  final String userMasterId;

  empName({required this.displayName, required this.userMasterId});
}
