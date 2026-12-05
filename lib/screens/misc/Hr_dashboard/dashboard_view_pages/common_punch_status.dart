import 'dart:convert';
import 'dart:io';
import 'package:hrms/models/menu/payroll/hr_dashboard_model/punch_stats_hr_model.dart';
import 'package:hrms/models/menu/payroll/hr_dashboard_model/punch_stats_hr_model.dart' as ps;
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class CommonPunchStatusHrScreen extends StatefulWidget {
  final int cmpId;
  final String filterData;
  final String appBarTitle;
  final String type;
  final List<int?> branchIds;
  final List<int?> departmentIds;
  final List<int?> designationIds;
  final List<int?> divisionIds;
  final List<int?> workingAreaIds;
  const CommonPunchStatusHrScreen({
    super.key,
    required this.cmpId,
    required this.filterData,
    required this.appBarTitle,
    required this.branchIds,
    required this.departmentIds,
    required this.designationIds,
    required this.divisionIds,
    required this.workingAreaIds,
    required this.type,
  });

  @override
  State<CommonPunchStatusHrScreen> createState() => _CommonPunchStatusHrScreenState();
}

class _CommonPunchStatusHrScreenState extends State<CommonPunchStatusHrScreen> {
  bool _loading = false;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  late int _selectedCompany;
  var scrollController = ScrollController();
  var startDate;

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    setState(() {
      _loading = true;
    });
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      _selectedCompany = widget.cmpId;
      startDate = widget.filterData;
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          connectionToast(context);
        }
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
        await _loadData();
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
      String url = AppColors.baseURL + "report/v1/attendance_dashboard";

      Map req = {
        "page": _page,
        "limit": 10,
        "companyId": _selectedCompany,
        "branchId": widget.branchIds,
        "type": widget.type,
        "date": startDate,
        "Export": false,
        "departmentID": widget.departmentIds,
        "designationID": widget.designationIds,
        "divisionId": widget.divisionIds,
        "workingAreaId": widget.workingAreaIds
      };

      await Network.postRequest<PunchStatsHrModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => PunchStatsHrModel.fromJson(json),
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.serverError);
        }
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.appBarTitle, style: setAppBarStyle(context)),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Visibility(
            visible: dataList.isNotEmpty,
            child: setActionIconStyle(context, icon: Icons.download, onTap: () {
              bool loading = false;
              showDialog(
                  context: context,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, dialogState) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        title: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: SizedBox(
                                    child: Image.asset(
                                      'assets/images/login_icon.png',
                                      height: 50,
                                      width: 200,
                                    ),
                                  ),
                                ),
                                IconButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    icon: const Icon(Icons.close))
                              ],
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 5.0),
                              child: Divider(
                                thickness: 1,
                              ),
                            ),
                          ],
                        ),
                        actions: [
                          loading
                              ? const Padding(
                                  padding: EdgeInsets.symmetric(vertical: 30.0),
                                  child: Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      "Download Or Share Excel File",
                                      style: setTitleStyle(context),
                                    ),
                                    SizedBox(height: height * 0.02),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          ElevatedButton.icon(
                                            onPressed: () async {
                                              dialogState(() {});
                                              setState(() {
                                                loading = true;
                                              });
                                              downloadAndSaveExcel(true);

                                              Navigator.pop(context);
                                            },
                                            icon: const Icon(Icons.download),
                                            label: const Text("Download"),
                                          ),
                                          ElevatedButton.icon(
                                            onPressed: () async {
                                              dialogState(() {});
                                              setState(() {
                                                loading = true;
                                              });
                                              downloadAndSaveExcel(false);
                                              Navigator.pop(context);
                                            },
                                            icon: const Icon(Icons.share),
                                            label: const Text("Share"),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                        ],
                      ),
                    );
                  });
            }),
          ),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              dataList.isNotEmpty
                  ? Expanded(
                      child: ListView.builder(
                        itemCount: dataList.length,
                        controller: scrollController,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              countWidget(index, totalCount, context),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                                  decoration: primaryDecoration(),
                                  child: Column(
                                    children: [
                                      ListTile(
                                        minVerticalPadding: 0,
                                        visualDensity: VisualDensity.compact,
                                        contentPadding: const EdgeInsets.all(0),
                                        leading: UserImageAlt(
                                          dataList[index].displayName ?? "",
                                          MediaQuery.of(context).size.width * 0.04,
                                          radius: MediaQuery.of(context).size.width * 0.06,
                                        ),
                                        title: Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                "${dataList[index].displayName ?? ""} ",
                                                style: setTitleStyle(context),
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
                                                        userId: dataList[index].userMasterID,
                                                      ),
                                                    ),
                                                  );
                                                } else {
                                                  connectionToast(context);
                                                }
                                              },
                                              child: const Icon(
                                                Icons.info_outline,
                                                color: AppColors.infoIconColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                        subtitle: Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                "${getEmployeeWithBracesCode(dataList[index])}",
                                                style: setSubTitleStyle(context),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Divider(
                                        thickness: 1.5,
                                        color: Colors.grey.shade200,
                                      ),
                                      Column(
                                        children: [
                                          if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                            _getField(
                                              "assets/images/branch.png",
                                              "Branch",
                                              getEmployeeBranch(dataList[index]),
                                            ),
                                          if (profileFields.shouldShow(ProfileFieldKeys.department))
                                            _getField(
                                              "assets/images/department.png",
                                              "Department",
                                              getEmployeeDepartment(dataList[index]),
                                            ),
                                          if (profileFields
                                              .shouldShow(ProfileFieldKeys.designation))
                                            _getField(
                                              "assets/images/designation.png",
                                              "Designation",
                                              getEmployeeDesignation(dataList[index]),
                                            ),
                                          if (getEmployeeWorkingArea(dataList[index]).isNotEmpty)
                                            _getField(
                                              "assets/images/workingarea.png",
                                              "Working Area",
                                              getEmployeeWorkingArea(dataList[index]),
                                            ),
                                          if (getEmployeeDivision(dataList[index]).isNotEmpty)
                                            _getField(
                                              "assets/images/division.png",
                                              "Division",
                                              getEmployeeDivision(dataList[index]),
                                            ),
                                          if (dataList[index].attendanceTransactions != null &&
                                              dataList[index].attendanceTransactions!.isNotEmpty)
                                            Column(
                                              children: [
                                                _getField(
                                                  "assets/images/date.png",
                                                  "Punch In",
                                                  "${formatIndianDateAndTime(dataList[index].attendanceTransactions?.first.inDatetime)}",
                                                ),
                                                _getField(
                                                  "assets/images/date.png",
                                                  "Punch Out",
                                                  "${formatIndianDateAndTime(dataList[index].attendanceTransactions?.first.outDateTime)}",
                                                ),
                                              ],
                                            )
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              paddingWidget(index, totalCount)
                            ],
                          );
                        },
                      ),
                    )
                  : Visibility(
                      visible: !_loading,
                      child: const Expanded(
                        child: Center(
                          child: EmptyWidget(
                            msg: "Data not found",
                          ),
                        ),
                      ),
                    ),
            ],
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
    );
  }

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + "report/v1/attendance_dashboard";
      Map req = {
        "page": '',
        "limit": '',
        "companyId": _selectedCompany,
        "date": startDate,
        "branchId": widget.branchIds,
        "type": "",
        "Export": true,
        "departmentID": widget.departmentIds,
        "designationID": widget.designationIds,
        "divisionId": widget.divisionIds,
        "workingAreaId": widget.workingAreaIds
      };

      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/EmployeePunchInOutReport_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload)
            OpenFile.open(file.path);
          else
            Share.shareXFiles([XFile(filePath)], text: 'Excel Sheet');
        } catch (e) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error saving or opening file'),
              duration: Duration(seconds: 1),
            ),
          );
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast("Error : ${e.toString()}");
      });
    } else {
      setState(() {
        _loading = false;
      });

      connectionToast(context);
    }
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

  String getEmployeeWithBracesCode(dynamic details) {
    ps.Data? userMaster = details is ps.Data ? details : null;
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

  String getEmployeeBranch(dynamic details) {
    ps.Data? userMaster = details is ps.Data ? details : null;

    if (userMaster == null ||
        userMaster.empBranch == null ||
        userMaster.empBranch!.isEmpty ||
        userMaster.empBranch?.first.branchMaster == null ||
        userMaster.empBranch?.first.branchMaster?.branchName == null ||
        userMaster.empBranch?.first.branchMaster?.branchName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.empBranch!.first.branchMaster!.branchName!;
    }
  }

  String getEmployeeDesignation(dynamic details) {
    ps.Data? userMaster = details is ps.Data ? details : null;

    if (userMaster == null ||
        userMaster.empDesig == null ||
        userMaster.empDesig!.isEmpty ||
        userMaster.empDesig?.first.designation == null ||
        userMaster.empDesig?.first.designation?.designationName == null ||
        userMaster.empDesig?.first.designation?.designationName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.empDesig!.first.designation!.designationName!;
    }
  }

  String getEmployeeDepartment(dynamic details) {
    ps.Data? userMaster = details is ps.Data ? details : null;

    if (userMaster == null ||
        userMaster.empDept == null ||
        userMaster.empDept!.isEmpty ||
        userMaster.empDept?.first.department == null ||
        userMaster.empDept?.first.department?.departmentName == null ||
        userMaster.empDept?.first.department?.departmentName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.empDept!.first.department!.departmentName!;
    }
  }

  String getEmployeeWorkingArea(dynamic details) {
    ps.Data? userMaster = details is ps.Data ? details : null;

    if (userMaster == null ||
        userMaster.employeeWorkingAreas == null ||
        userMaster.employeeWorkingAreas!.isEmpty ||
        userMaster.employeeWorkingAreas?.first.workingArea == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName == null ||
        userMaster.employeeWorkingAreas?.first.workingArea?.workingAreaName.toString().trim() ==
            '') {
      return '';
    } else {
      return userMaster.employeeWorkingAreas!.first.workingArea!.workingAreaName!;
    }
  }

  String getEmployeeDivision(dynamic details) {
    ps.Data? userMaster = details is ps.Data ? details : null;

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
