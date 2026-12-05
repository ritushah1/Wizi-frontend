import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/widgets.dart';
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
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import '../../../../../models/menu/payroll/hr_dashboard_model/employee_punch_in_out_model.dart';
import 'components/filters/employee_punch_filter.dart';

class EmployeePunchInPunchOutScreen extends StatefulWidget {
  final int cmpId;
  final String fromDate;
  const EmployeePunchInPunchOutScreen({super.key, required this.cmpId, required this.fromDate});

  @override
  State<EmployeePunchInPunchOutScreen> createState() => _EmployeePunchInPunchOutScreenState();
}

class _EmployeePunchInPunchOutScreenState extends State<EmployeePunchInPunchOutScreen> {
  bool _loading = false;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  late int _selectedCompany;
  var scrollController = ScrollController();
  int reportType = 1;
  String formatDate(String dateString) {
    // Parse the date using the custom format 'MM-dd-yyyy'
    DateTime dateTime = DateFormat('dd-MM-yyyy').parse(dateString);

    // Format the parsed date to 'yyyy-MM-dd'
    String formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);

    return formattedDate;
  }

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
      startDate = formatDate(widget.fromDate.toString());
      var result = await checkConnectivity();
      if (result) {
        await loadUserData();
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

  List<int> userList = [];

  loadUserData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();

    if (result) {
      String url = AppColors.baseURL + getEmployeeListApi;

      Map req = {
        paramCompanyMasterId: _selectedCompany,
      };

      await Network().getEmployeeListModel(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          userList.clear();
          resp.data?.forEach((element) {
            userList.add(element.userMasterID!);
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
        debugPrint(e.toString());
        setState(() {
          _loading = false;
        });
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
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
      String url = "${AppColors.baseURL}attendanceRegister/v1/attendanceReport";

      Map req = {
        "page": _page,
        "limit": 10,
        "userMasterID": userList,
        "fromdate": startDate,
        "todate": startDate,
        paramCompanyMasterId: _selectedCompany,
        "generateExcelFile": reportType == 1 ? 9 : 8,
        "exportData": false,
      };
      await Network.postRequest<EmployeePunchInOutModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => EmployeePunchInOutModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }
          totalCount = resp.totalCount ?? 0;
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

  var startDate;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Employee Punch In & Punch Out", style: setAppBarStyle(context)),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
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
                    useSafeArea: true,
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
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15.0),
                            ),
                          ),
                          content: EmployeePunchFilter(
                            fromDate: startDate,
                            cmpId: _selectedCompany,
                          ),
                        ));
                if (data != null) {
                  if (data['startdate'] != null) {
                    startDate = startDate.toString();
                  }
                  _selectedCompany = data['companyid'];
                  reportType = data['report'];
                  dataList.clear();
                  _page = 1;
                  totalCount = 0;
                  setState(() {
                    _loading = true;
                  });
                  await loadUserData();
                  await _loadData();
                }
              } else {
                connectionToast(context);
              }
            },
          ),
          Visibility(
            visible: dataList.isNotEmpty,
            child: setActionIconStyle(context, icon: Icons.download, onTap: () {
              bool loading = false;
              showDialog(
                  // barrierDismissible: false,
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
                                                "${dataList[index].employeeCode == null || dataList[index].employeeCode == "" ? "-" : dataList[index].employeeCode}",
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
                                      Visibility(
                                        visible: dataList[index].attendanceData != null &&
                                            dataList[index].attendanceData!.isNotEmpty,
                                        child: Column(
                                          children: [
                                            if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                              _getField(
                                                "assets/images/branch.png",
                                                "Branch",
                                                "${dataList[index].branch}",
                                              ),
                                            if (profileFields.shouldShow(ProfileFieldKeys.department))
                                              _getField(
                                                "assets/images/department.png",
                                                "Department",
                                                "${dataList[index].department}",
                                              ),
                                            if (profileFields.shouldShow(ProfileFieldKeys.designation))
                                              _getField(
                                                "assets/images/designation.png",
                                                "Designation",
                                                "${dataList[index].designation}",
                                              ),
                                            reportType == 1
                                                ? Column(
                                                    children: [
                                                      _getField(
                                                        "assets/images/date.png",
                                                        "Shift In-Time",
                                                        "${dataList[index].attendanceData?.first.shiftInTime}",
                                                      ),
                                                      _getField(
                                                        "assets/images/date.png",
                                                        "Shift Out-Time",
                                                        "${dataList[index].attendanceData?.first.shiftOutTime}",
                                                      ),
                                                      _getField(
                                                        "assets/images/shift_code.png",
                                                        "Punch In-Time",
                                                        "${dataList[index].attendanceData?.first.inDateTime}",
                                                      ),
                                                      _getField(
                                                        "assets/images/shift_code.png",
                                                        "Punch Out-Time",
                                                        "${dataList[index].attendanceData?.first.outDateTime}",
                                                      ),
                                                    ],
                                                  )
                                                : Column(
                                                    children: [
                                                      _getField(
                                                        "assets/images/date.png",
                                                        "Attendance Type",
                                                        "${dataList[index].attendanceData?.first.title}",
                                                      ),
                                                    ],
                                                  ),
                                          ],
                                        ),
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

      String url = "${AppColors.baseURL}attendanceRegister/v1/attendanceReport";
      Map req = {
        "page": '',
        "limit": '',
        "exportData": true,
        "userMasterID": userList,
        "companyMasterID": _selectedCompany,
        "generateExcelFile": reportType == 1 ? "9" : '8',
        "fromdate": startDate,
        "todate": startDate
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
}
