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
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:provider/provider.dart';
import '../../../../../base/image_constants.dart';
import '../../../../../models/menu/attendance/short_leave/sl_cancellation_model.dart';
import 'sl_cal_screen.dart';

class ShortLeaveListScreen extends StatefulWidget {
  final List userIds;
  final String companyId;

  const ShortLeaveListScreen({super.key, required this.userIds, required this.companyId});

  @override
  State<ShortLeaveListScreen> createState() => _ShortLeaveListScreenState();
}

class _ShortLeaveListScreenState extends State<ShortLeaveListScreen> {
  bool _loading = false;
  int _page = 1;
  int totalCount = 0;
  List<Data> dataList = [];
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

      String url = AppColors.baseURL + "empShortLeavePolicy/v1/listUserShortLeaveForCancelShortLeave";
      Map req = {
        paramCompanyMasterId: widget.companyId,
        paramUserMasterId: widget.userIds,
      };

      await Network.postRequest<ShortLeaveCancellationModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ShortLeaveCancellationModel.fromJson(json),
      ).then((resp) {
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
          customToast(AppColors.baseError);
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

  String getEmployeeBranch(Data details) {
    UserMaster? userMaster = details.userMaster;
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

  String getEmployeeDesignation(Data details) {
    UserMaster? userMaster = details.userMaster;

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

  String getEmployeeDepartment(Data details) {
    UserMaster? userMaster = details.userMaster;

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

  String getEmployeeCode(Data details) {
    UserMaster? userMaster = details.userMaster;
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

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Short Leave Cancellation",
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
                                    _getField(
                                      "assets/images/emp_gatepass.png",
                                      "Employee Code",
                                      getEmployeeCode(dataList[index]),
                                    ),
                                    _getField("assets/images/customer.png", "Name",
                                        dataList[index].userMaster?.displayName.toString() ?? '',
                                        isInfo: true, id: dataList[index].userMaster!.userMasterID),
                                    if (profileFields.shouldShow(ProfileFieldKeys.contact))
                                      _getField(
                                        "assets/images/phone.png",
                                        "Number",
                                        dataList[index].userMaster?.userNumber.toString() ?? '',
                                      ),
                                    if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                      _getField(icBranchIcon, "Branch", getEmployeeBranch(dataList[index])),
                                    if (profileFields.shouldShow(ProfileFieldKeys.department))
                                      _getField(DepartmentName, "Department", getEmployeeDepartment(dataList[index])),
                                    if (profileFields.shouldShow(ProfileFieldKeys.designation))
                                      _getField(
                                          DesignationName, "Designation", getEmployeeDesignation(dataList[index])),
                                    _getField(
                                      "assets/images/date.png",
                                      "Date",
                                      DateFormat("dd-MM-yyyy").format(
                                        DateTime.parse(
                                          dataList[index].date.toString(),
                                        ),
                                      ),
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
                                            builder: (context) => ShortLeaveCancellationScreen(
                                              date: dataList[index].date!,
                                              fullName: dataList[index].userMaster?.displayName ?? '',
                                              userShortLeaveId: dataList[index].userShortLeaveId.toString(),
                                              userMasterId: dataList[index].userMaster!.userMasterID.toString(),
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
                      color: AppColors.iconColor,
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
