import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_ui_methods.dart';

import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../main.dart';
import '../../../../../models/menu/attendance/short_leave/sl_auth_model.dart' as ta;
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import '../../../../../models/menu/attendance/short_leave/short_leave_list_model.dart';

class ViewShortLeaveScreen extends StatefulWidget {
  final Data data;
  final String AuthorizationCriteria;
  const ViewShortLeaveScreen({
    super.key,
    required this.data,
    required this.AuthorizationCriteria,
  });

  @override
  State<ViewShortLeaveScreen> createState() => _ViewShortLeaveScreenState();
}

class _ViewShortLeaveScreenState extends State<ViewShortLeaveScreen> {
  bool _loading = false;
  TextEditingController dateCtrl = TextEditingController();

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
        _loadAuthData();
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        connectionToast(context);
      }
    });
  }

  List<ta.Data> authList = [];

  Future<void> _loadAuthData() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String user_id = prefs.getString('userid')!;
    String url =
        "${AppColors.baseURL}shortLeaveAuthorization/v1/getAuthorizationRequestByReferenceId/${widget.data.userShortLeaveId}";
    await Network.getRequest<ta.ShortLeaveAuthModel>(
      url: url,
      fromJson: (json) => ta.ShortLeaveAuthModel.fromJson(json),
    ).then((response) {
      if (response.status == 200) {
        authList.clear();
        response.data!.forEach((element) {
          authList.add(element);
        });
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
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      customToast("Not able to Leave Auth Data list");
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Show Data",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: _loading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: primaryDecoration(),
                    margin: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.03,
                      vertical: MediaQuery.of(context).size.height * 0.02,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: MediaQuery.of(context).size.width * 0.04,
                      vertical: MediaQuery.of(context).size.height * 0.01,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Date :- ${DateFormat("dd-MM-yyyy").format(DateTime.parse("${widget.data.date}"))}",
                                    style: setTitleStyle(context),
                                  ),
                                  Container(
                                    padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5.0),
                                      color: getStatusLeave() == "Rejected" || getStatusLeave() == "Cancelled"
                                          ? const Color(0xFFFFC3BF)
                                          : getStatusLeave() == "Accepted" || getStatusLeave() == "Auto Approved"
                                              ? const Color(0xFFDBF9E8)
                                              : const Color(0xFFFFE5B7),
                                      border: Border.all(
                                        color: getStatusLeave() == "Rejected" || getStatusLeave() == "Cancelled"
                                            ? Color(0xFFF64D43)
                                            : getStatusLeave() == "Accepted" || getStatusLeave() == "Auto Approved"
                                                ? Color(0xFF4FA365)
                                                : Color(0xFFFCB63B),
                                      ),
                                    ),
                                    child: Text(
                                      getStatusLeave(),
                                      style: setLeaveApplicationTextStyle(
                                        context,
                                        getStatusLeave() == "Rejected" || getStatusLeave() == "Cancelled"
                                            ? const Color(0xFFF64D43)
                                            : getStatusLeave() == "Accepted" || getStatusLeave() == "Auto Approved"
                                                ? const Color(0xFF4FA365)
                                                : const Color(0xFFFCB63B),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                "Remarks : - ${widget.data.remarks}",
                                style: setTitleStyle(context),
                              ),
                            ],
                          ),
                        ),
                        const Divider(thickness: 1.5),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Authorizer List - ${authList.isNotEmpty ? widget.AuthorizationCriteria == 'null' ? '' : widget.AuthorizationCriteria : ''}",
                              style: setMenuTextStyle(context),
                            ),
                            const SizedBox(height: 10),
                            const Divider(),
                            ListView.builder(
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemCount: authList.length,
                              itemBuilder: (BuildContext context, int index) {
                                return ListTile(
                                  contentPadding: const EdgeInsets.all(0),
                                  leading: UserImageAlt(
                                    authList[index].userMaster?.displayName ?? "",
                                    MediaQuery.of(context).size.width * 0.04,
                                    radius: MediaQuery.of(context).size.width * 0.061,
                                  ),
                                  title: Row(
                                    children: [
                                      Flexible(
                                        child: Text(
                                          "${authList[index].userMaster?.displayName}",
                                          style: setTitleStyle(context),
                                        ),
                                      ),
                                    ],
                                  ),
                                  subtitle: getStatus(authList[index].authstatus) != "Pending"
                                      ? Padding(
                                          padding: const EdgeInsets.only(left: 2.0),
                                          child: Text(
                                            formatIndianDateAndTime(authList[index].updatedAt),
                                            style: setGreySub2TitleStyle(context),
                                          ),
                                        )
                                      : SizedBox(),
                                  trailing: Container(
                                    padding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.0),
                                      color: getStatus(authList[index].authstatus) == "Rejected"
                                          ? Colors.red
                                          : getStatus(authList[index].authstatus) == "Accepted"
                                              ? Colors.green
                                              : Colors.yellowAccent.shade700,
                                    ),
                                    child: Text(
                                        getStatus(authList[index].authstatus) == "Rejected"
                                            ? "Rejected"
                                            : getStatus(authList[index].authstatus) == "Accepted"
                                                ? "Approved"
                                                : "Pending",
                                        style: setButtonTextStyle(context)),
                                  ),
                                );
                              },
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  String getStatusLeave() {
    int? status = widget.data.authorizationStatus;
    bool isAutoApproved = widget.data.isAutoApproved ?? false;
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

  String getStatus(int? status) {
    if (status == 0) {
      return "Rejected";
    } else if (status == 2) {
      return "Pending";
    } else if (status == 1) {
      return "Accepted";
    } else {
      return "Accepted";
    }
  }
}
