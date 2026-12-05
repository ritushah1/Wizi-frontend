import 'dart:convert';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/leave_cancellation_model/leave_cancellation_list_model.dart' as te;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_cancellation/leave_cancel_screen.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:provider/provider.dart';

class LeaveCancellationListScreen extends StatefulWidget {
  final List userIds;

  const LeaveCancellationListScreen({super.key, required this.userIds});

  @override
  State<LeaveCancellationListScreen> createState() => _LeaveCancellationListScreenState();
}

class _LeaveCancellationListScreenState extends State<LeaveCancellationListScreen> {
  bool _loading = false;
  int _page = 1;
  int totalCount = 0;
  List<te.Data> dataList = [];
  var scrollController = ScrollController();

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      var result = await checkConnectivity();
      if (result) {
        await _loadLeave();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (dataList.length < totalCount)) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          _loading = true;
          _page += 1;
        });
        _loadLeave();
      } else {
        connectionToast(context);
      }
    }
  }

  _loadLeave() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + "leaveauthorizationRequest/v1/leavecancellist";

      Map req = {
        "limit": 10,
        "page": _page,
        paramUserMasterId: widget.userIds,
      };

      await Network().leaveCancellationList(url, jsonEncode(req)).then((resp) {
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
          SessionExpireAlert().show(context);
        } else {
          setState(() {
            _loading = false;
          });
          customToast("Error");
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

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Leave Cancellation",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || dataList.isNotEmpty,
            child: Column(
              children: [
                dataList.isNotEmpty
                    ? Expanded(
                        child: ListView.builder(
                          controller: scrollController,
                          shrinkWrap: true,
                          itemCount: dataList.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.all(10),
                              child: Container(
                                decoration: primaryDecoration(),
                                padding: const EdgeInsets.all(10),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    _getField("assets/images/customer.png", "Name",
                                        dataList[index].userLeave?.userMaster?.displayName.toString() ?? "",
                                        isInfo: true, id: int.parse(dataList[index].userLeave!.userMasterID!)),
                                    if (profileFields.shouldShow(ProfileFieldKeys.contact))
                                      _getField("assets/images/phone.png", "Number",
                                          dataList[index].userLeave?.userMaster?.userNumber.toString() ?? ""),
                                    _getField(
                                      "assets/images/date.png",
                                      "Days",
                                      dataList[index].days.toString(),
                                    ),
                                    _getField(
                                      "assets/images/active_employee.png",
                                      "Leave Name",
                                      dataList[index].hrLeaveType?.leaveMaster?.leaveName.toString() ?? "",
                                    ),
                                    _getField(
                                      "assets/images/date.png",
                                      "Date",
                                      DateFormat("dd-MM-yyyy").format(
                                        DateTime.parse(
                                          dataList[index].date.toString(),
                                        ),
                                      ),
                                    ),
                                    _getField(
                                      "assets/images/exit.png",
                                      "Sandwich Leave",
                                      dataList[index].issandwichleave.toString(),
                                    ),
                                    const Divider(
                                      color: Colors.grey,
                                      thickness: 1,
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => LeaveCancelScreen(
                                              date: dataList[index].date!,
                                              fullName:
                                                  dataList[index].userLeave?.userMaster?.displayName.toString() ?? "",
                                              leaveType:
                                                  dataList[index].hrLeaveType?.leaveMaster?.leaveName.toString() ?? "",
                                              userLeaveTransactionID: dataList[index].userLeaveTransactionID!,
                                              userMasterId: dataList[index].userLeave!.userMasterID!,
                                            ),
                                          ),
                                        ).then((data) {
                                          if (data == true) {
                                            setState(() {
                                              _loading = true;
                                            });
                                            totalCount = 0;
                                            _page = 1;
                                            _loadLeave();
                                          } else {
                                            return null;
                                          }
                                        });
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: height * 0.01,
                                          horizontal: width * 0.065,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.red,
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                        child: Text(
                                          "Cancel",
                                          style: setButtonTextStyle(context),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    : const Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            EmptyWidget(msg: "Data not found !!"),
                          ],
                        ),
                      ),
              ],
            ),
          ),
          Visibility(
            visible: _loading,
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getField(String image, String title, String value, {bool isInfo = false, int? id}) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.start,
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
          Flexible(
            child: Text(
              value,
              style: setTitleStyle(context),
              overflow: TextOverflow.fade,
            ),
          ),
          isInfo
              ? InkWell(
                  onTap: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserInfoScreen(
                            userId: id,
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
                )
              : Container()
        ],
      ),
    );
  }
}
