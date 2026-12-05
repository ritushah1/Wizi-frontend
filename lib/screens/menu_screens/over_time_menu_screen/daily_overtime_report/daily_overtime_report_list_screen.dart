import 'dart:convert';
import 'dart:io';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:intl/intl.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/menu/overtime/daily_overtime_report/daily_overtime_report_model.dart'
    as te;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

class DailyOvertimeReportListScreen extends StatefulWidget {
  final int companyMasterID;
  final String branchMasterID;
  final List authorizationStatus;
  final String fromdate;
  final String toDate;
  final List userMasterId;
  const DailyOvertimeReportListScreen({
    super.key,
    required this.fromdate,
    required this.toDate,
    required this.userMasterId,
    required this.companyMasterID,
    required this.branchMasterID,
    required this.authorizationStatus,
  });

  @override
  State<DailyOvertimeReportListScreen> createState() => _DailyOvertimeReportListScreenState();
}

class _DailyOvertimeReportListScreenState extends State<DailyOvertimeReportListScreen> {
  bool _loading = false;
  List<te.Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  var scrollController = ScrollController();
  String? startDate;
  String? endDate;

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
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadData();
      } else {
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
        await _loadData();
      } else {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = "${AppColors.baseURL}overTime/v1/getDailyOTReport";

      startDate = DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(widget.fromdate));
      endDate = DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(widget.toDate));

      Map req = {
        "page": _page,
        "limit": 10,
        paramCompanyMasterId: widget.companyMasterID,
        paramBranchMasterID: widget.branchMasterID,
        "userMasterID": widget.userMasterId,
        "startDate": startDate,
        "endDate": endDate,
        "authorizationStatus": widget.authorizationStatus,
        "Export": ""
      };

      await Network.postRequest<te.DailyOvertimeReport>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => te.DailyOvertimeReport.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (totalCount == 0) {
            dataList.clear();
          }
          totalCount = resp.totalcount!;
          resp.data!.forEach((element) {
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
      });
    } else {
      connectionToast(context);
    }
  }

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = "${AppColors.baseURL}overTime/v1/getDailyOTReport";

      startDate = DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(widget.fromdate));
      endDate = DateFormat("yyyy-MM-dd").format(DateFormat("dd-MM-yyyy").parse(widget.toDate));

      Map req = {
        "page": "",
        "limit": "",
        paramCompanyMasterId: widget.companyMasterID,
        paramBranchMasterID: widget.branchMasterID,
        "userMasterID": widget.userMasterId,
        "startDate": startDate,
        "endDate": endDate,
        "authorizationStatus": widget.authorizationStatus,
        "Export": true,
      };

      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/DailyOvertimeReport_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload) {
            OpenFile.open(file.path);
          } else
            Share.shareXFiles([XFile(filePath)], text: '');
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) customToast("Error : ${e.toString()}");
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
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Daily Overtime Report",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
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
          Visibility(
            visible: !_loading || dataList.isNotEmpty,
            child: Column(
              children: [
                dataList.isNotEmpty
                    ? Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          controller: scrollController,
                          itemCount: dataList.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                countWidget(index, totalCount, context),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: primaryDecoration(),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Name",
                                                  value: "${dataList[index].employeeName}",
                                                ),
                                                if (context
                                                    .read<ProfileFieldsProvider>()
                                                    .shouldShow(ProfileFieldKeys.contact))
                                                  const VerticalDivider(
                                                    thickness: 0.5,
                                                  ),
                                                if (context
                                                    .read<ProfileFieldsProvider>()
                                                    .shouldShow(ProfileFieldKeys.contact))
                                                  getfield(
                                                    title: "Mobile No",
                                                    value:
                                                        "${dataList[index].mobileNo == null || dataList[index].mobileNo == "" ? "-" : dataList[index].mobileNo}",
                                                  ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Overtime Date",
                                                  value:
                                                      "${dataList[index].overtimeDate == null || dataList[index].overtimeDate == "" ? "-" : dataList[index].overtimeDate}",
                                                ),
                                                const VerticalDivider(
                                                  thickness: 0.5,
                                                ),
                                                getfield(
                                                  title: "Overtime Minutes",
                                                  value:
                                                      "${dataList[index].overtimeMinutes == null || dataList[index].overtimeMinutes == "" ? "-" : dataList[index].overtimeMinutes}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Punchin Time",
                                                  value: "${dataList[index].punchInTime}",
                                                ),
                                                const VerticalDivider(
                                                  thickness: 0.5,
                                                ),
                                                getfield(
                                                  title: "Punchout Time",
                                                  value: "${dataList[index].punchOutTime}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Overtime Start DateTime",
                                                  value: "${dataList[index].overtimeStartDateTime}",
                                                ),
                                                const VerticalDivider(
                                                  thickness: 0.5,
                                                ),
                                                getfield(
                                                  title: "Overtime End DateTime",
                                                  value: "${dataList[index].overtimeEndDateTime}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Status",
                                                  value:
                                                      "${dataList[index].status == null || dataList[index].status == "" ? "-" : dataList[index].status}",
                                                ),
                                                const VerticalDivider(
                                                  thickness: 0.5,
                                                ),
                                                getfield(
                                                  title: "Authorization Criteria",
                                                  value: "${dataList[index].authorizationCriteria}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Authorization",
                                              style: setSubTitleStyle(context),
                                              textAlign: TextAlign.center,
                                            ),
                                            Text(
                                              "${dataList[index].authorization}",
                                              style: setTitleStyle(context),
                                              textAlign: TextAlign.start,
                                            ),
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
            child: loadingProgressbar(),
          ),
        ],
      ),
    );
  }

  Widget getfield({required String title, required String value}) {
    return Expanded(
      child: Column(
        children: [
          Text(
            title,
            style: setSubTitleStyle(context),
            textAlign: TextAlign.center,
          ),
          Text(
            value,
            style: setTitleStyle(context),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
