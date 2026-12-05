import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/user_info/user_info_card.dart';
import 'package:hrms/custom_widgets/misc/no_internet_view.dart';
import 'package:hrms/screens/menu_screens/attendance/leave_auth_diloag.dart';
import 'package:hrms/screens/menu_screens/attendance/short_leave/short_leave_auth/show_short_leave_screen.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/image_constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../../custom_widgets/misc/user_image_alt.dart';
import '../../../../../main.dart';
import '../../../../../mixins/connectivity_mixin.dart';
import 'dart:convert';
import '../../../../../models/menu/attendance/short_leave/sl_auth_list_model.dart';
import '../../../../../models/menu/attendance/short_leave/sl_auth_list_model.dart' as sl;
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';

class ShortLeaveAuth extends StatefulWidget {
  final bool fromNotification;

  const ShortLeaveAuth({
    Key? key,
    this.fromNotification = false,
  }) : super(key: key);

  @override
  State<ShortLeaveAuth> createState() => _ShortLeaveAuthState();
}

class _ShortLeaveAuthState extends State<ShortLeaveAuth> with ConnectivityMixin {
  bool _loading = true;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  List<int?> userIds = [];
  var scrollController = ScrollController();
  var startDate = "", endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  int reqStatus = 2;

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
    setState(() {
      _loading = true;
    });
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      await _loadData();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    if (dataList.isEmpty) {
      _loadData();
    }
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
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String userId = prefs.getString("userid")!;
      String url = AppColors.baseURL + 'shortLeaveAuthorization/v1/listShortLeaveAuthRequest';
      Map req = {
        "page": _page,
        "limit": "10",
        "startdate": startDate,
        "enddate": endDate,
        "user": userIds,
        "status": reqStatus,
        paramUserMasterId: userId,
      };

      await Network.postRequest<ShortLeaveAuthListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ShortLeaveAuthListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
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
        setState(() {
          _loading = false;
        });
        customToast('authorizer not found');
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
    return WillPopScope(
      onWillPop: widget.fromNotification
          ? () async {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(navIndex: 0),
                  ),
                  (route) => false);
              return true;
            }
          : null,
      child: Scaffold(
        appBar: AppBar(
          leading: widget.fromNotification
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(navIndex: 0),
                        ),
                        (route) => false);
                  },
                )
              : null,
          title: Text(
            "Short Leave Authorization",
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
                      barrierDismissible: false,
                      context: context,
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
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                        content: const LeaveAuthFilter(),
                          ));
                  if (data != null) {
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
                      _loadData();
                    });
                  }
                } else {
                  customToast(AppColors.connectError);
                }
              },
            )
          ],
        ),
        body: Stack(
          children: [
            Visibility(
              visible: !_loading || dataList.isNotEmpty,
              child: wasOffline && dataList.isEmpty
                  ? const NoInternetView()
                  : dataList.isNotEmpty
                      ? Column(
                          children: [
                            startDateCtrl.text == "" || endDateCtrl.text == "" ? Container() : filterCard(),
                            Expanded(
                              child: ListView.builder(
                                shrinkWrap: true,
                                controller: scrollController,
                                itemCount: dataList.length,
                                scrollDirection: Axis.vertical,
                                itemBuilder: (BuildContext context, int index) {
                                  return Column(
                                    children: [
                                      countWidget(index, totalCount, context),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                        child: ListWidget(index),
                                      ),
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
                            startDateCtrl.text.isEmpty || endDateCtrl.text.isEmpty ? Container() : filterCard(),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.35,
                            ),
                            const EmptyWidget(msg: 'No data available!'),
                          ],
                        ),
            ),
            Visibility(visible: _loading, child: loadingProgressbar())
          ],
        ),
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

  String getStatus(int? status) {
    if (status == 0 || status == 1 || status == 2) {
      return "Pending";
    } else if (status == 3) {
      return "Accepted";
    } else if (status == 4) {
      return "Rejected";
    } else {
      return 'Cancelled';
    }
  }

  Widget headerItem(height, width, Data data) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        UserImageAlt(
          data.userShortLeave?.userMaster?.displayName ?? '',
          MediaQuery.of(context).size.width * 0.05,
          radius: MediaQuery.of(context).size.width * 0.07,
        ),
        const SizedBox(
          width: 5,
        ),
        Expanded(
          child: Wrap(
            alignment: WrapAlignment.start,
            crossAxisAlignment: WrapCrossAlignment.start,
            children: [
              Text(
                "${data.userShortLeave?.userMaster?.displayName ?? ''} ",
                style: setTitleStyle(context),
              ),
              Text(
                "${getEmployeeCode(data)}",
                style: setTitleStyle(context),
              ),
              InkWell(
                onTap: () async {
                  var result = await checkConnectivity();
                  if (result) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            UserInfoScreen(userId: int.parse(data.userShortLeave!.userMasterID.toString())),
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
                    color: AppColors.iconColor,
                    // size: MediaQuery.of(context).size.width * 0.05,
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(
            2.0,
          ),
          margin: const EdgeInsets.symmetric(
            vertical: 4.0,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5.0),
            color: getStatus(data.userShortLeave!.authorizationStatus) == "Rejected" ||
                    getStatus(data.userShortLeave!.authorizationStatus) == "Cancelled"
                ? const Color(0xFFFFC3BF)
                : getStatus(data.userShortLeave!.authorizationStatus) == "Accepted"
                    ? const Color(0xFFDBF9E8)
                    : const Color(0xFFFFE5B7),
          ),
          child: Text(
            getStatus(data.userShortLeave!.authorizationStatus),
            style: setLeaveApplicationTextStyle(
              context,
              getStatus(data.userShortLeave!.authorizationStatus) == "Rejected" ||
                      getStatus(data.userShortLeave!.authorizationStatus) == "Cancelled"
                  ? const Color(0xFFF64D43)
                  : getStatus(data.userShortLeave!.authorizationStatus) == "Accepted"
                      ? const Color(0xFF4FA365)
                      : const Color(0xFFFCB63B),
            ),
          ),
        ),
      ],
    );
  }

  String getEmployeeCode(Data details) {
    UserMaster? userMaster = details.userShortLeave!.userMaster;
    if (userMaster == null ||
        userMaster.employeeJoiningDetails == null ||
        userMaster.employeeJoiningDetails!.isEmpty ||
        userMaster.employeeJoiningDetails?.first.employeeCode == null ||
        userMaster.employeeJoiningDetails?.first.employeeCode.toString().trim() == '') {
      return '';
    } else {
      return "${userMaster.employeeJoiningDetails!.first.employeeCode!}";
    }
  }

  Widget ListWidget(int index) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    Data data = dataList[index];
    return Container(
      decoration: primaryDecoration(),
      padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
      child: Padding(
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.015,
          right: MediaQuery.of(context).size.width * 0.015,
          top: MediaQuery.of(context).size.height * 0.015,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // headerItem(height, width, data),
            //
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5.0),
                    color: getStatus(data.userShortLeave!.authorizationStatus) == "Rejected" ||
                            getStatus(data.userShortLeave!.authorizationStatus) == "Cancelled"
                        ? const Color(0xFFFFC3BF)
                        : getStatus(data.userShortLeave!.authorizationStatus) == "Accepted"
                            ? const Color(0xFFDBF9E8)
                            : const Color(0xFFFFE5B7),
                    border: Border.all(
                      color: getStatus(data.userShortLeave!.authorizationStatus) == "Rejected" ||
                              getStatus(data.userShortLeave!.authorizationStatus) == "Cancelled"
                          ? const Color(0xFFF64D43)
                          : getStatus(data.userShortLeave!.authorizationStatus) == "Accepted"
                              ? const Color(0xFF4FA365)
                              : const Color(0xFFFCB63B),
                    ),
                  ),
                  child: Text(
                    getStatus(data.userShortLeave!.authorizationStatus),
                    style: setLeaveApplicationTextStyle(
                      context,
                      getStatus(data.userShortLeave!.authorizationStatus) == "Rejected" ||
                              getStatus(data.userShortLeave!.authorizationStatus) == "Cancelled"
                          ? const Color(0xFFF64D43)
                          : getStatus(data.userShortLeave!.authorizationStatus) == "Accepted"
                              ? const Color(0xFF4FA365)
                              : const Color(0xFFFCB63B),
                    ),
                  ),
                ),
              ],
            ),
            EmployeeCard(
              width: width,
              profilePicUrl: data.userShortLeave?.userMaster?.photo,
              displayName: data.userShortLeave?.userMaster?.displayName ?? '',
              userMasterID: int.parse(data.userShortLeave!.userMasterID.toString()),
              code: getEmployeeCode(data),
              branch: getEmployeeBranch(dataList[index].userShortLeave?.userMaster),
              designation: getEmployeeDesignation(dataList[index].userShortLeave?.userMaster),
              department: getEmployeeDepartment(dataList[index].userShortLeave?.userMaster),
              context: context,
            ),
            Column(
              children: [
                _getField(icMobile, 'Mobile Number :',
                    dataList[index].userShortLeave?.userMaster?.userNumber.toString() ?? ''),
                // _getField(
                //   "assets/images/branch.png",
                //   "Branch :",
                //   "${getEmployeeBranch(dataList[index].userShortLeave?.userMaster)}",
                // ),
                // _getField(
                //   "assets/images/department.png",
                //   "Department :",
                //   "${getEmployeeDepartment(dataList[index].userShortLeave?.userMaster)}",
                // ),
                // _getField(
                //   "assets/images/designation.png",
                //   "Designation :",
                //   "${getEmployeeDesignation(dataList[index].userShortLeave?.userMaster)}",
                // ),
                _getField(icDate, 'Short Leave Date :', convertYYYYToDD(dataList[index].userShortLeave?.date ?? "")),
                _getField(icDate, 'Applied On :', formatIndianDate(data.userShortLeave?.createdAt)),
              ],
            ),
            //
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(shape: StadiumBorder()),
                  onPressed: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      var reLoadPage = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ShowShortLeaveData(
                            userShortLeaveId: data.userShortLeave!.userShortLeaveId.toString(),
                            referenceId: data.referenceId.toString(),
                            employeeCode: getEmployeeCode(data),
                            authType: data.userShortLeave?.userMaster != null &&
                                    data.userShortLeave?.userMaster?.authorizationDetails != null &&
                                    data.userShortLeave!.userMaster!.authorizationDetails!.isNotEmpty
                                ? data.userShortLeave?.userMaster?.authorizationDetails?.first
                                        .authorizationCriteriaMaster?.authorizationCriteria ??
                                    ''
                                : '',
                            branch: getEmployeeBranch(dataList[index].userShortLeave?.userMaster),
                            department: getEmployeeDepartment(dataList[index].userShortLeave?.userMaster),
                            designation: getEmployeeDesignation(dataList[index].userShortLeave?.userMaster),
                            workingArea: getEmployeeWorkingArea(dataList[index].userShortLeave?.userMaster),
                            division: getEmployeeDivision(dataList[index].userShortLeave?.userMaster),
                            data: data,
                          ),
                        ),
                      );

                      if (reLoadPage != null) {
                        setState(() {
                          _page = 1;
                          totalCount = 0;
                          _loading = true;
                        });
                        _loadData();
                      }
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
            const SizedBox(height: 10)
          ],
        ),
      ),
    );
  }

  getWidget(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: setSubTitleStyle(context),
        ),
        Text(
          value,
          style: setTitleStyle(context),
        ),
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

  String getEmployeeBranch(dynamic details) {
    sl.UserMaster? userMaster = details is sl.UserMaster? ? details : null;

    if (userMaster == null ||
        userMaster.employeeBranches == null ||
        userMaster.employeeBranches!.isEmpty ||
        userMaster.employeeBranches?.first.branchMaster == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeBranches!.first.branchMaster!.branchName!;
    }
  }

  String getEmployeeDepartment(dynamic details) {
    sl.UserMaster? userMaster = details is sl.UserMaster? ? details : null;

    if (userMaster == null ||
        userMaster.employeeDepartments == null ||
        userMaster.employeeDepartments!.isEmpty ||
        userMaster.employeeDepartments?.first.department == null ||
        userMaster.employeeDepartments?.first.department?.departmentName == null ||
        userMaster.employeeDepartments?.first.department?.departmentName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDepartments!.first.department!.departmentName!;
    }
  }

  String getEmployeeDesignation(dynamic details) {
    sl.UserMaster? userMaster = details is sl.UserMaster? ? details : null;

    if (userMaster == null ||
        userMaster.employeeDesignations == null ||
        userMaster.employeeDesignations!.isEmpty ||
        userMaster.employeeDesignations?.first.designation == null ||
        userMaster.employeeDesignations?.first.designation?.designationName == null ||
        userMaster.employeeDesignations?.first.designation?.designationName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDesignations!.first.designation!.designationName!;
    }
  }

  String getEmployeeWorkingArea(dynamic details) {
    sl.UserMaster? userMaster = details is sl.UserMaster? ? details : null;

    if (userMaster == null ||
        userMaster.employeeWorkingAreas == null ||
        userMaster.employeeWorkingAreas!.isEmpty ||
        userMaster.employeeWorkingAreas?.first.workingArea == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeWorkingAreas!.first.workingArea!.workingAreaName!;
    }
  }

  String getEmployeeDivision(dynamic details) {
    sl.UserMaster? userMaster = details is sl.UserMaster? ? details : null;

    if (userMaster == null ||
        userMaster.employeeDivisions == null ||
        userMaster.employeeDivisions!.isEmpty ||
        userMaster.employeeDivisions?.first.division == null ||
        userMaster.employeeDivisions?.first.division?.divisionName == null ||
        userMaster.employeeDivisions?.first.division?.divisionName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDivisions!.first.division!.divisionName!;
    }
  }
}
