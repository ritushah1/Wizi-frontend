import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/common_filter/common_filter_with_date_and_auth.dart';
import 'package:hrms/custom_widgets/user_info/user_info_card.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:hrms/screens/menu_screens/attendance/Leave%20Auth/leave_auth_detail_container.dart';
import 'package:hrms/screens/menu_screens/attendance/view_image_screen.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/screens/home_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/image_constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../../main.dart';
import 'dart:convert';
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'admin_tab_auth.dart';
import 'models/admin_leave_model.dart';
import 'view_leave_auth.dart';

class AdminLeaveAuthScreen extends StatefulWidget {
  final bool fromNotification;

  const AdminLeaveAuthScreen({
    super.key,
    this.fromNotification = false,
  });

  @override
  State<AdminLeaveAuthScreen> createState() => _AdminLeaveAuthScreenState();
}

class _AdminLeaveAuthScreenState extends State<AdminLeaveAuthScreen> {
  bool _loading = true;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  List<int?> userIds = [];
  var scrollController = ScrollController();
  var startDate = "", endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  int? reqStatus;
  String? _selectedCompany;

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
      SharedPreferences prefs = await SharedPreferences.getInstance();
      _selectedCompany = prefs.getInt("companyId").toString();
      scrollController.addListener(pagination);
      await _loadData();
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
      String url = '${AppColors.baseURL}leaveauthorizationRequest/v1/adminLeaveAuthorizationRequest';
      Map req = {
        "page": _page,
        "limit": "10",
        "startdate": startDate,
        "enddate": endDate,
        "authorizationstatus": reqStatus ?? "",
        "userMasterID": userIds,
        "companyMasterID": _selectedCompany,
      };

      await Network.postRequest<AdminLeaveAuthModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AdminLeaveAuthModel.fromJson(json),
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
        customToast(AppColors.baseError);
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
            "Admin Leave Authorization",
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
                            content: const CommonFilterWithDateAndAuth(),
                          ));
                  if (data != null) {
                    userIds = data['user'];
                    _selectedCompany = data['company'];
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
              child: dataList.isNotEmpty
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
                                    child: odWidget(index),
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
    if (status == 0) {
      return "Pending";
    } else if (status == 1) {
      return "Pending";
    } else if (status == 2) {
      return "Pending";
    } else if (status == 3) {
      return "Accepted";
    } else {
      return "Rejected";
    }
  }

  Widget headerItem(height, width, Data data) {
    int? authStatus = data.authorizationStatus;
    String statusStr = getStatus(authStatus);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(
          padding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.0),
              color: statusStr == "Rejected"
                  ? const Color(0xFFFFC3BF)
                  : statusStr == "Approved"
                      ? const Color(0xFFDBF9E8)
                      : const Color(0xFFFFE5B7),
              border: Border.all(
                color: statusStr == "Rejected"
                    ? const Color(0xFFF64D43)
                    : statusStr == "Approved"
                        ? const Color(0xFF4FA365)
                        : const Color(0xFFFCB63B),
              )),
          child: Text(
            statusStr,
            style: setLeaveApplicationTextStyle(
              context,
              statusStr == "Rejected"
                  ? const Color(0xFFF64D43)
                  : statusStr == "Approved"
                      ? const Color(0xFF4FA365)
                      : const Color(0xFFFCB63B),
            ),
          ),
        ),
      ],
    );
  }

  String getEmployeeCode(Data details) {
    UserMaster? userMaster = details.userMaster;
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

  Widget odWidget(int index) {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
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
            headerItem(height, width, data),
            EmployeeCard(
              profilePicUrl: null,
              width: MediaQuery.of(context).size.width,
              displayName: data.userMaster?.displayName ?? '',
              userMasterID: data.userMaster?.userMasterID,
              code: getEmployeeCode(data),
              branch: getEmployeeBranch(data.userMaster),
              designation: getEmployeeDesignation(data.userMaster),
              department: getEmployeeDepartment(data.userMaster),
              context: context,
              number: dataList[index].userMaster?.userNumber ?? '',
            ),
            _getField(icDate, 'Applied On :', formatIndianDateAndTime(data.createdAt)),
            Column(
              children: [
                _getField(
                  icDate,
                  'From Date :',
                  convertYYYYToDD(dataList[index].fromDate),
                ),
                _getField(
                  icDate,
                  'To Date :',
                  convertYYYYToDD(dataList[index].toDate),
                ),
                _getField(
                  icDate,
                  'Day Type :',
                  dataList[index].dayType ?? "",
                ),
                if (dataList[index].createdByUserDetails?.displayName != null)
                  _getField(
                    admin,
                    'Leave Create By :',
                    "${dataList[index].createdByUserDetails?.displayName ?? ""}"
                        "\n${formatIndianDateAndTime(dataList[index].createdAt)}",
                  ),
                if (dataList[index].updatedByUserDetails?.displayName != null)
                  _getField(
                    admin,
                    'Leave Update By :',
                    "${dataList[index].updatedByUserDetails?.displayName ?? ""}"
                        "\n${formatIndianDateAndTime(dataList[index].updatedAt)}",
                  ),
                if (dataList[index].attachment != null && dataList[index].attachment!.isNotEmpty)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Attachment : ",
                        style: setTitleStyle(context),
                      ),
                      GestureDetector(
                          onTap: dataList[index].attachmentLoading
                              ? null
                              : () async {
                                  setState(() {
                                    dataList[index].attachmentLoading = true;
                                  });
                                  var file = await PDFApi.loadNetwork(
                                      "${AppColors.baseURL}uploads/employee-leave-attachment/${dataList[index].attachment}");
                                  dataList[index].attachmentLoading = false;
                                  Navigator.of(context)
                                      .push(
                                        MaterialPageRoute(
                                          builder: (context) => ViewImageScreen(
                                            file: file,
                                            doc: dataList[index].attachment,
                                            title: dataList[index].attachment,
                                          ),
                                        ),
                                      )
                                      .then((value) => setState(() {
                                            dataList[index].attachmentLoading = false;
                                          }));
                                },
                          child: Skeletonizer(
                            effect: ShimmerEffect(),
                            enabled: dataList[index].attachmentLoading,
                            child: Row(
                              children: [
                                Text("View Attachment",
                                    style: setTitleStyle(context).copyWith(
                                      color: AppColors.primaryColor,
                                    )),
                                SizedBox(
                                  width: 4,
                                ),
                                Icon(
                                  Icons.photo,
                                  color: AppColors.primaryBtnColor,
                                ),
                              ],
                            ),
                          )),
                    ],
                  ),
              ],
            ),
            //
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(shape: StadiumBorder()),
                  onPressed: _loading
                      ? null
                      : () async {
                          var result = await checkConnectivity();
                    if (result) {
                      var reLoadPage = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AdminLeaveAuthTabScreen(
                            referenceId: data.userLeaveApplicationID!,
                            leaveData: dataList[index],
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

  String getEmployeeBranch(dynamic details) {
    UserMaster? userMaster = details is UserMaster? ? details : null;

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
    UserMaster? userMaster = details is UserMaster? ? details : null;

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
    UserMaster? userMaster = details is UserMaster? ? details : null;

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
}
