import 'dart:convert';
import 'dart:io';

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
import 'package:hrms/models/menu/overtime/overtime_report/overtime_report_model.dart' as te;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';

import '../../../../provider/permission/field_visibility_provider.dart';

class OvertimeReportListScreen extends StatefulWidget {
  final int cmpId;
  final String branchId;
  final String monthYear;
  const OvertimeReportListScreen(
      {super.key, required this.cmpId, required this.branchId, required this.monthYear});

  @override
  State<OvertimeReportListScreen> createState() => _OvertimeReportListScreenState();
}

class _OvertimeReportListScreenState extends State<OvertimeReportListScreen> {
  bool _loading = false;
  List<te.Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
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

      String url = AppColors.baseURL + "overTime/v1/getovertimereport";

      Map req = {
        "page": _page,
        "limit": 10,
        paramCompanyMasterId: widget.cmpId,
        "yyyymm": widget.monthYear,
        paramBranchMasterID: widget.branchId == "" ? "" : widget.branchId,
      };

      await Network().overtimeReportList(url, jsonEncode(req)).then((resp) {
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

      String url = AppColors.baseURL + "overTime/v1/getovertimereport";

      Map req = {
        paramCompanyMasterId: widget.cmpId,
        "yyyymm": widget.monthYear,
        paramBranchMasterID: widget.branchId,
        "Export": "true"
      };

      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/OvertimeReport_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload)
            OpenFile.open(file.path);
          else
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

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Overtime Report",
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
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.all(8),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Employee Code",
                                                  value:
                                                      "${dataList[index].userMasterEmployeeJoiningDetailsEmployeeCode == null || dataList[index].userMasterEmployeeJoiningDetailsEmployeeCode == "" ? "-" : dataList[index].userMasterEmployeeJoiningDetailsEmployeeCode}",
                                                ),
                                                const VerticalDivider(
                                                  thickness: 0.5,
                                                ),
                                                getfield(
                                                  title: "Name",
                                                  value: "${dataList[index].userMasterDisplayName}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                if (profileFields
                                                    .shouldShow(ProfileFieldKeys.contact))
                                                  getfield(
                                                    title: "Mobile Number",
                                                    value:
                                                        "${dataList[index].userMasterUserNumber == null || dataList[index].userMasterUserNumber == "" ? "-" : dataList[index].userMasterUserNumber}",
                                                  ),
                                                if (profileFields
                                                    .shouldShow(ProfileFieldKeys.contact))
                                                  const VerticalDivider(
                                                    thickness: 0.5,
                                                  ),
                                                getfield(
                                                  title: "Gross Income",
                                                  value:
                                                      "${dataList[index].grossamount == null || dataList[index].grossamount == null ? "-" : dataList[index].grossamount}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Overtime Minutes",
                                                  value:
                                                      "${dataList[index].overtimehrs == null || dataList[index].overtimehrs == "" ? "-" : dataList[index].overtimehrs}",
                                                ),
                                                const VerticalDivider(
                                                  thickness: 0.5,
                                                ),
                                                getfield(
                                                  title: "Rate",
                                                  value:
                                                      "${dataList[index].rateBy == null || dataList[index].rateBy == null ? "-" : dataList[index].rateBy}",
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const Divider(
                                          thickness: 0.5,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.all(5),
                                          child: IntrinsicHeight(
                                            child: Row(
                                              children: [
                                                getfield(
                                                  title: "Ratio",
                                                  value:
                                                      "${dataList[index].ratio == null || dataList[index].ratio == "" ? "-" : dataList[index].ratio}",
                                                ),
                                                const VerticalDivider(
                                                  thickness: 0.5,
                                                ),
                                                getfield(
                                                  title: "Total Amount",
                                                  value:
                                                      "${dataList[index].totalAmount == null || dataList[index].totalAmount == null ? "-" : dataList[index].totalAmount}",
                                                ),
                                              ],
                                            ),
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
