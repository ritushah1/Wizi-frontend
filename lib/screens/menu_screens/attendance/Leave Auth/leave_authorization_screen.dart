import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/user_info/user_info_card.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave%20Auth/leave_auth_detail_container.dart';
import 'package:hrms/screens/menu_screens/attendance/view_image_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../main.dart';
import '../../../../mixins/connectivity_mixin.dart';
import '../../../../custom_widgets/misc/no_internet_view.dart';
import '../../../../models/leave_auth_model.dart' as ta;
import 'dart:convert';
import '../../../../base/common_ui_methods.dart';
import '../../../../base/image_constants.dart';
import '../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import '../leave_auth_diloag.dart';

class Leave_Authorization extends StatefulWidget {
  final bool fromNotification;
  final String id;

  const Leave_Authorization({Key? key, this.fromNotification = false, this.id = ""}) : super(key: key);

  @override
  State<Leave_Authorization> createState() => _Leave_AuthorizationState();
}

class _Leave_AuthorizationState extends State<Leave_Authorization> with ConnectivityMixin {
  bool _loading = true;
  List<ta.Data> dataList = [];
  String? reqStatus = "2";
  int? companyMasterID;
  int _page = 1;
  int totalCount = 0;
  List<int?>? userIds;
  var scrollController = ScrollController();
  var startDate = "", endDate = "";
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
    setState(() {
      _loading = true;
    });
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      await _loadData();
      if (widget.id.trim().isNotEmpty) {
        dataList.forEach((element) {
          if (element.authorizationRequestId.toString() == widget.id) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => LeaveAuthDetailContainer(
                  attachmentPath: element.userLeave?.attachment != null && element.userLeave!.attachment!.isNotEmpty
                      ? element.userLeave?.attachment ?? ''
                      : '',
                  employeeCode: element.userLeave?.userMaster == null ||
                          element.userLeave?.userMaster?.employeeJoiningDetails == null ||
                          element.userLeave!.userMaster!.employeeJoiningDetails!.isEmpty ||
                          element.userLeave!.userMaster!.employeeJoiningDetails!.first.employeeCode == null
                      ? ""
                      : element.userLeave!.userMaster!.employeeJoiningDetails!.first.employeeCode ?? '',
                  userMasterId: element.userLeave!.userMasterID.toString(),
                  referenceId: element.referenceID.toString(),
                  name: element.userLeave?.userMaster?.displayName.toString() ?? '',
                  fromDate: element.userLeave?.fromDate.toString() ?? '',
                  todate: element.userLeave?.toDate.toString() ?? '',
                  leaveDays: element.userLeave?.leaveDays.toString() ?? '',
                  type: element.userLeave?.dayType.toString() ?? '',
                  authrequestid: element.authorizationRequestId.toString(),
                  authType: element.userLeave?.userMaster != null &&
                          element.userLeave?.userMaster?.authorizationDetails != null &&
                          element.userLeave!.userMaster!.authorizationDetails!.isNotEmpty &&
                          element.userLeave?.userMaster?.authorizationDetails?.first.authorizationCriteriaMaster !=
                              null &&
                          element.userLeave?.userMaster?.authorizationDetails?.first.authorizationCriteriaMaster
                                  ?.authorizationCriteria !=
                              null
                      ? element.userLeave!.userMaster!.authorizationDetails!.first.authorizationCriteriaMaster!
                              .authorizationCriteria ??
                          ''
                      : '',
                  branch: getEmployeeBranch(element.userLeave?.userMaster),
                  department: getEmployeeDepartment(element.userLeave?.userMaster),
                  designation: getEmployeeDesignation(element.userLeave?.userMaster),
                  division: getEmployeeDivision(element.userLeave?.userMaster),
                  workingArea: getEmployeeWorkingArea(element.userLeave?.userMaster),
                ),
              ),
            );
          }
        });
      }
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
      String url = "${AppColors.baseURL}leaveauthorizationRequest/v2/listLeaveAuthRequestNew";
      Map req = {
        "page": _page,
        "limit": widget.id.trim().isNotEmpty ? "60" : "10",
        "startdate": startDate,
        "enddate": endDate,
        "user": userIds ?? '',
        "status": reqStatus ?? "2",
        paramUserMasterId: userId,
        "companyMasterID": companyMasterID,
      };
      await Network.postRequest<ta.LeaveAuthorizationModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ta.LeaveAuthorizationModel.fromJson(json),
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
        customToast('Leave Authorizer not found');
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
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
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
            "Leave Authorization",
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
                                  "Leave Authorization",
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
                    if (data['startdate'] != null) {
                      startDate = data['startdate'];
                      startDateCtrl.text =
                          DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                    }
                    if (data['enddate'] != null) {
                      endDate = data['enddate'];
                      endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                    }
                    if (data['status'] != null) {
                      reqStatus = data['status'].toString();
                    }
                    companyMasterID = data["companyId"];
                    _page = 1;
                    totalCount = 0;
                    _loadData();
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
                            startDateCtrl.text == null ||
                                    startDateCtrl.text == "" ||
                                    endDateCtrl.text == null ||
                                    endDateCtrl.text == ""
                                ? Container()
                                : filterCard(),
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
                                        child: leaveauthdata(index, profileFields),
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
                            startDateCtrl.text.isEmpty ||
                                    startDateCtrl.text == "" ||
                                    endDateCtrl.text.isEmpty ||
                                    endDateCtrl.text == ""
                                ? Container()
                                : filterCard(),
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

  Widget leaveauthdata(int index, ProfileFieldsProvider profileFields) {
    return Container(
      decoration: primaryDecoration(),
      padding: EdgeInsets.only(
        left: MediaQuery.of(context).size.width * 0.03,
      ),
      child: Padding(
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.015,
          right: MediaQuery.of(context).size.width * 0.015,
          top: MediaQuery.of(context).size.height * 0.015,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                dataList[index].userLeave?.attachment != null && dataList[index].userLeave?.attachment != ''
                    ? IconButton(
                        onPressed: dataList[index].attachmentLoading
                            ? null
                            : () async {
                                if (dataList[index].userLeave?.attachment != null &&
                                    dataList[index].userLeave?.attachment != "") {
                                  setState(() {
                                    dataList[index].attachmentLoading = true;
                                  });
                                  var file = await PDFApi.loadNetwork(
                                      "${AppColors.baseURL}uploads/employee-leave-attachment/${dataList[index].userLeave?.attachment}");
                                  dataList[index].attachmentLoading = false;
                                  dataList[index].userLeave?.attachment!.split('.')[1] == 'pdf' ||
                                          dataList[index].userLeave?.attachment!.split('.')[1] == 'jpg' ||
                                          dataList[index].userLeave?.attachment!.split('.')[1] == 'png' ||
                                          dataList[index].userLeave?.attachment!.split('.')[1] == 'jpeg'
                                      ? Navigator.of(context)
                                          .push(
                                            MaterialPageRoute(
                                              builder: (context) => ViewImageScreen(
                                                file: file,
                                                doc: dataList[index].userLeave?.attachment,
                                                title: dataList[index].userLeave?.attachment,
                                              ),
                                            ),
                                          )
                                          .then((value) => setState(() {
                                                dataList[index].attachmentLoading = false;
                                              }))
                                      : customToast('File format not supported!');
                                } else {
                                  customToast("Employee Document not found !");
                                }
                              },
                        icon: Skeletonizer(
                          effect: ShimmerEffect(),
                          enabled: dataList[index].attachmentLoading,
                          child: Skeleton.replace(
                            replacement: Bone.square(
                              size: 22,
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Icon(
                              Icons.image,
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                      )
                    : Container(),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    color: getStatus(dataList[index].authstatus) == "Rejected"
                        ? Color(0xFFFFC3BF)
                        : getStatus(dataList[index].authstatus) == "Approved"
                            ? Color(0xFFDBF9E8)
                            : Color(0xFFFFE5B7),
                    border: Border.all(
                      color: getStatus(dataList[index].authstatus) == "Rejected"
                          ? Color(0xFFF64D43)
                          : getStatus(dataList[index].authstatus) == "Approved"
                              ? Color(0xFF4FA365)
                              : Color(0xFFFCB63B),
                    ),
                  ),
                  child: Text(
                    getStatus(dataList[index].authstatus).toUpperCase(),
                    style: setLeaveApplicationTextStyle(
                      context,
                      getStatus(dataList[index].authstatus) == "Rejected"
                          ? Color(0xFFF64D43)
                          : getStatus(dataList[index].authstatus) == "Approved"
                              ? Color(0xFF4FA365)
                              : Color(0xFFFCB63B),
                    ),
                  ),
                ),
              ],
            ),
            //
            EmployeeCard(
              width: MediaQuery.of(context).size.width,
              displayName: dataList[index].userLeave?.userMaster?.displayName ?? '',
              userMasterID: int.parse(dataList[index].userLeave!.userMasterID!),
              code: getEmployeeCode(dataList[index].userLeave?.userMaster),
              branch: getEmployeeBranch(dataList[index].userLeave?.userMaster),
              designation: getEmployeeDesignation(dataList[index].userLeave?.userMaster),
              department: getEmployeeDepartment(dataList[index].userLeave?.userMaster),
              context: context,
              profilePicUrl: dataList[index].userLeave?.userMaster?.photo,
            ),
            Column(
              children: [
                if (profileFields.shouldShow(ProfileFieldKeys.contact))
                  getWidget(
                      icMobile, 'Mobile Number :', dataList[index].userLeave?.userMaster?.userNumber.toString() ?? ''),
                getWidget(
                  icTotalDays,
                  'Leave Days :',
                  dataList[index].userLeave?.leaveDays.toString() ?? '',
                ),
                getWidget(
                  category,
                  'Leave Type :',
                  dataList[index].userLeave?.dayType.toString() ?? '',
                ),
                getWidget(
                  icDate,
                  'From Date :',
                  dataList[index].userLeave?.fromDate != null
                      ? DateFormat("dd-MM-yyyy")
                          .format(DateTime.parse(dataList[index].userLeave?.fromDate.toString() ?? ''))
                      : '',
                ),
                getWidget(
                  icDate,
                  'To Date :',
                  dataList[index].userLeave?.toDate != null
                      ? DateFormat("dd-MM-yyyy").format(DateTime.parse(
                          dataList[index].userLeave?.toDate.toString() ?? '',
                        ))
                      : '',
                ),
                getWidget(
                  icDescription,
                  'Leave Reason:',
                  dataList[index].userLeave?.remark == null ? '' : dataList[index].userLeave!.remark!,
                ),
              ],
            ),
            //
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(shape: StadiumBorder()),
                  onPressed: () async {
                    var reLoadPage = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => LeaveAuthDetailContainer(
                          employeeCode: dataList[index].userLeave?.userMaster == null ||
                                  dataList[index].userLeave?.userMaster?.employeeJoiningDetails == null ||
                                  dataList[index].userLeave!.userMaster!.employeeJoiningDetails!.isEmpty ||
                                  dataList[index].userLeave!.userMaster!.employeeJoiningDetails!.first.employeeCode ==
                                      null
                              ? ""
                              : dataList[index].userLeave!.userMaster!.employeeJoiningDetails!.first.employeeCode ?? '',
                          userMasterId: dataList[index].userLeave!.userMasterID.toString(),
                          name: dataList[index].userLeave?.userMaster?.displayName.toString() ?? '',
                          fromDate: dataList[index].userLeave?.fromDate.toString() ?? '',
                          todate: dataList[index].userLeave?.toDate.toString() ?? '',
                          leaveDays: dataList[index].userLeave?.leaveDays.toString() ?? '',
                          type: dataList[index].userLeave?.dayType.toString() ?? '',
                          referenceId: dataList[index].referenceID.toString(),
                          authrequestid: dataList[index].authorizationRequestId.toString(),
                          authType: dataList[index].userLeave?.userMaster != null &&
                                  dataList[index].userLeave?.userMaster?.authorizationDetails != null &&
                                  dataList[index].userLeave!.userMaster!.authorizationDetails!.isNotEmpty &&
                                  dataList[index]
                                          .userLeave
                                          ?.userMaster
                                          ?.authorizationDetails
                                          ?.first
                                          .authorizationCriteriaMaster !=
                                      null &&
                                  dataList[index]
                                          .userLeave
                                          ?.userMaster
                                          ?.authorizationDetails
                                          ?.first
                                          .authorizationCriteriaMaster
                                          ?.authorizationCriteria !=
                                      null
                              ? dataList[index]
                                      .userLeave!
                                      .userMaster!
                                      .authorizationDetails!
                                      .first
                                      .authorizationCriteriaMaster!
                                      .authorizationCriteria ??
                                  ''
                              : '',
                          attachmentPath: dataList[index].userLeave?.attachment != null &&
                                  dataList[index].userLeave!.attachment!.isNotEmpty
                              ? dataList[index].userLeave?.attachment ?? ''
                              : '',
                          branch: getEmployeeBranch(dataList[index].userLeave?.userMaster),
                          department: getEmployeeDepartment(dataList[index].userLeave?.userMaster),
                          designation: getEmployeeDesignation(dataList[index].userLeave?.userMaster),
                          division: getEmployeeDivision(dataList[index].userLeave?.userMaster),
                          workingArea: getEmployeeWorkingArea(dataList[index].userLeave?.userMaster),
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

  String getEmployeeBranch(dynamic details) {
    ta.UserMaster? userMaster = details is ta.UserMaster ? details : null;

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

  String getEmployeeWorkingArea(dynamic details) {
    ta.UserMaster? userMaster = details is ta.UserMaster ? details : null;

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
    ta.UserMaster? userMaster = details is ta.UserMaster ? details : null;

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

  String getEmployeeDepartment(dynamic details) {
    ta.UserMaster? userMaster = details is ta.UserMaster ? details : null;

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
    ta.UserMaster? userMaster = details is ta.UserMaster ? details : null;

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

  String getStatus(int? status) {
    if (status == null) {
      return '';
    }
    if (status == 0) {
      return "Rejected";
    } else if (status == 1) {
      return "Approved";
    } else if (status == 2) {
      return "Pending";
    } else {
      return "Rejected";
    }
  }
}
