import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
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
import 'package:hrms/models/menu/attendance/biomatric_attendance/pending_attendance_model.dart'
    as pam;
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';

class PendingAttendanceDetailScreen extends StatefulWidget {
  final int compId;
  final String serialNo;
  final String biometricStatus;
  final String fromDate;
  final String toDate;

  const PendingAttendanceDetailScreen({
    super.key,
    required this.compId,
    required this.serialNo,
    required this.biometricStatus,
    required this.fromDate,
    required this.toDate,
  });

  @override
  State<PendingAttendanceDetailScreen> createState() => _PendingAttendanceDetailScreenState();
}

class _PendingAttendanceDetailScreenState extends State<PendingAttendanceDetailScreen> {
  bool _loading = false;
  List<pam.Data> dataList = [];
  int? totalCount = 0;
  int _page = 1;
  bool hasNextPage = true;
  bool loadMore = false;
  var scrollController = ScrollController();
  var startDate;
  var endDate;
  bool isDownload = false;

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      scrollController.addListener(pagination);
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _loadPermissionData();
        await _loadData();
      } else {
        connectionToast(context);
      }
    });
    super.initState();
  }

  _loadPermissionData() async {
    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        resp.data!.forEach((value) {
          if (value.formName == "BiometricAttendance") {
            if (value.operationName!.contains(downloadPermission)) {
              setState(() {
                isDownload = true;
              });
            }
          }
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

        if (mounted) customToast(resp.message.toString());
      }
    }).catchError((e) {
      setState(() {
        _loading = false;
      });

      if (mounted) customToast(e.toString());
    });
  }

  Future refresh() async {
    if (mounted) {
      setState(() {
        loadMore = false;
        hasNextPage = true;
        _loading = true;
        _page = 1;
      });
    }
    dataList.clear();
    _loadData();
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Pending Attendance Sync",
          style: setAppBarStyle(context),
        ),
        actions: [
          Visibility(
            visible: dataList.isNotEmpty && isDownload,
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
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          dataList.isNotEmpty
              ? RefreshIndicator(
                  onRefresh: refresh,
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          controller: scrollController,
                          itemCount: 1 + dataList.length,
                          itemBuilder: (context, index) {
                            if (index == dataList.length) {
                              return loadMore == true
                                  ? const Padding(
                                      padding: EdgeInsets.only(top: 10.0, bottom: 10),
                                      child: Center(
                                        child: CircularProgressIndicator(),
                                      ),
                                    )
                                  : Column(
                                      crossAxisAlignment: CrossAxisAlignment.stretch,
                                      children: [
                                        if (dataList.length == totalCount)
                                          Container(
                                            padding: const EdgeInsets.only(top: 10, bottom: 10),
                                            child: const Center(
                                              child: Text('You have fetched all of the data',
                                                  style: TextStyle(color: Colors.grey)),
                                            ),
                                          ),
                                      ],
                                    );
                            } else {
                              if (index == 0) {
                                return pendingAttendanceData(0);
                              } else {
                                int i = index - 1;
                                return pendingAttendanceData(i);
                              }
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                )
              : Visibility(visible: !_loading, child: const EmptyWidget(msg: 'No data available!')),
          Visibility(visible: _loading, child: loadingProgressbar())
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

      String url = AppColors.baseURL + getPendingBiometricSyncList;

      Map req = {
        "page": "",
        "limit": "",
        paramCompanyMasterId: widget.compId,
        "serialNo": widget.serialNo,
        "fromDate": widget.fromDate,
        "toDate": widget.toDate,
        "status": widget.biometricStatus,
        "exportData": true,
        "exportFileType": "xlsx",
      };

      await Network().downloadSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/pending_attendance_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload) {
            OpenFile.open(file.path);
          } else {
            Share.shareXFiles([XFile(filePath)], text: 'Pending Attendance Excel Sheet');
          }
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

  Widget pendingAttendanceData(int i) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            left: BorderSide(
              color: Color(0xFFEEEEEE),
              width: 2.0,
            ),
            right: BorderSide(
              color: Color(0xFFEEEEEE),
              width: 2.0,
            ),
            bottom: BorderSide(
              color: Color(0xFFEEEEEE),
              width: 2.0,
            ),
          ),
        ),
        // decoration: primaryDecoration(),
        padding: EdgeInsets.all(
          MediaQuery.of(context).size.width * 0.02,
        ),
        child: Padding(
          padding: EdgeInsets.all(
            MediaQuery.of(context).size.width * 0.02,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getWidget(
                  dataList[i].serialnumber.toString(),
                  dataList[i].dataUploaded == null
                      ? "No"
                      : dataList[i].dataUploaded! == 1
                          ? 'YES'
                          : 'No',
                  DateFormat("dd-MM-yyyy hh:mm a")
                      .format(DateTime.parse(dataList[i].logdatetime.toString()).toLocal()),
                  dataList[i].image64!),
              // SizedBox(height: MediaQuery.of(context).size.height * 0.01),
            ],
          ),
        ),
      ),
    );
  }

  Widget getWidget(String serialNo, String? dataUploaded, String logDate, String img) {
    double height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            img != null && img != '' && img != 'url'
                ? Flexible(
                    flex: 2,
                    child: InkWell(
                        onTap: () {
                          showImage(const Base64Decoder().convert(img));
                        },
                        child: Image.memory(
                          const Base64Decoder().convert(img),
                          width: 70,
                          height: 100,
                          alignment: Alignment.centerLeft,
                          errorBuilder:
                              (BuildContext context, Object exception, StackTrace? stackTrace) {
                            return Image.asset(
                              'assets/images/placeholder_img.png',
                              height: 70,
                              width: 100,
                              alignment: Alignment.centerLeft,
                            );

                            // Icon(Icons.image_not_supported_outlined);
                          },
                        )))
                : Container(),
            const SizedBox(
              width: 0.1,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Log Date : $logDate",
                  overflow: TextOverflow.ellipsis,
                  style: setTitleStyle(context),
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                Text(
                  "Serial no: $serialNo",
                  overflow: TextOverflow.ellipsis,
                  style: setTitleStyle(context),
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                Text(
                  "Data Uploaded: $dataUploaded",
                  overflow: TextOverflow.ellipsis,
                  style: setTitleStyle(context),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  showImage(Uint8List img) {
    var height = MediaQuery.of(context).size.height;
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: SingleChildScrollView(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: InkWell(
                      onTap: () => //             Navigator.pop(context);
                          Navigator.pop(context),
                      child: const Icon(Icons.clear)),
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                Center(child: Image.memory(img)),
              ],
            ),
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
    );
  }

  Future<void> pagination() async {
    if ((scrollController.offset == scrollController.position.maxScrollExtent) &&
        dataList.length < totalCount! &&
        _loading == false &&
        loadMore == false &&
        hasNextPage == true) {
      var result = await checkConnectivity();
      if (result) {
        setState(() {
          loadMore = true;
          _page += 1;
        });
        await _loadData();
        setState(() {
          loadMore = false;
        });
      } else {
        connectionToast(context);
      }
    } else {
      if (dataList.length == totalCount) {
        setState(() {
          hasNextPage = false;
        });
      }
    }
  }

  _loadData() async {
    try {
      var result = await checkConnectivity();
      if (result) {
        String url;
        Map req = {
          "page": _page,
          "limit": "15",
          paramCompanyMasterId: widget.compId,
          "serialNo": widget.serialNo,
          "fromDate": widget.fromDate,
          "toDate": widget.toDate,
          "status": widget.biometricStatus
        };
        url = AppColors.baseURL + getPendingBiometricSyncList;
        await Network().getPendingAttendance(url: url, body: jsonEncode(req)).then((resp) {
          if (resp.status == 200) {
            if (totalCount == 0) {
              dataList.clear();
              totalCount = resp.totalcount!;
            }
            resp.data?.forEach((pam.Data data) async {
              dataList.add(data);
            });
            if (mounted) {
              setState(() {
                _loading = false;
              });
            }
          } else {
            setState(() {
              _loading = false;
            });
            return;
          }
        });
      }
    } on SocketException {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Check Your Internet Connection',
          textAlign: TextAlign.center,
        ),
        duration: Duration(seconds: 2),
      ));
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(
          'Error occur $e',
          textAlign: TextAlign.center,
        ),
        duration: const Duration(seconds: 2),
      ));
    }
  }
}
