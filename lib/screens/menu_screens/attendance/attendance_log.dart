import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/image_constants.dart';
import 'package:hrms/models/attendancelog_model.dart' as attendancelog;

import '../../../base/app_colors.dart';
import '../../../base/common_ui_methods.dart';
import '../../../base/constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../../custom_widgets/misc/empty_widget.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';

class AttendanceLog extends StatefulWidget {
  final String attendanceId;
  final bool isAppBarVisible;
  const AttendanceLog({super.key, required this.attendanceId, required this.isAppBarVisible});

  @override
  State<AttendanceLog> createState() => _AttendanceLogState();
}

class _AttendanceLogState extends State<AttendanceLog> {
  bool _loading = false;
  List<attendancelog.Data> dataList = [];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget.attendanceId.isNotEmpty) await _loadData();
    });
  }

  Future<void> _loadData() async {
    setState(() => _loading = true);
    String url = "${AppColors.baseURL}$getAttendanceLogUrl/${widget.attendanceId}";
    try {
      var resp = await Network.getRequest<attendancelog.AttendanceLogModel>(
        url: url,
        fromJson: (json) => attendancelog.AttendanceLogModel.fromJson(json),
      );
      if (resp.status == 200) {
        dataList = List<attendancelog.Data>.from(resp.data);
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      }
    } catch (e) {
      customToast(e.toString());
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: widget.isAppBarVisible
          ? AppBar(
              title: Text(
                "Attendance Log",
                style: setAppBarStyle(context),
              ),
              centerTitle: true,
              leadingWidth: MediaQuery.of(context).size.width * 0.10,
              toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
              iconTheme: setIconThemeStyle(context),
            )
          : null,
      body: _loading
          ? Center(child: loadingProgressbar())
          : dataList.isEmpty
              ? const EmptyWidget(msg: 'No data available!')
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  itemCount: dataList.length,
                  itemBuilder: (context, index) => _buildLogItem(dataList[index], index),
                ),
    );
  }

  Widget _buildLogItem(attendancelog.Data log, int index) {
    DateTime dateTime = DateTime.parse(log.logDateTime.toString()).toLocal();
    bool isCheckIn = log.direction?.toString().toLowerCase() == "in";

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// Timeline
          SizedBox(
            width: 24,
            child: Column(
              children: [
                Container(
                  width: 2,
                  height: 32,
                  color: index == 0 ? Colors.transparent : Colors.grey.shade300,
                ),
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: isCheckIn ? Colors.green : Colors.redAccent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    boxShadow: [
                      BoxShadow(
                        color: (isCheckIn ? Colors.green : Colors.redAccent).withOpacity(0.4),
                        blurRadius: 6,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Container(
                    width: 2,
                    color: index == dataList.length - 1 ? Colors.transparent : Colors.grey.shade300,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 16),

          /// Card (same width for all)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 1,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      _getAttendanceSourceIcon(
                        log.attendnaceFrom.toString(),
                        log.direction.toString(),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              DateFormat("EEEE, dd MMM").format(dateTime),
                              style: setSubTitleStyle(context)
                                  .copyWith(fontWeight: FontWeight.w600, color: Colors.grey[700]),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              DateFormat("hh:mm a").format(dateTime),
                              style:
                                  setTitleStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black87),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isCheckIn ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: isCheckIn ? Colors.green.withOpacity(0.3) : Colors.red.withOpacity(0.3),
                          ),
                        ),
                        child: Text(
                          log.direction.toString().toUpperCase(),
                          style: setGreySubTitleStyle(context).copyWith(
                            color: isCheckIn ? Colors.green[700] : Colors.red[700],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _getAttendanceSourceIcon(String source, String direction) {
    String assetPath = mobileEnable;
    String message = "Punch $direction by $source";

    switch (source.toLowerCase()) {
      case 'biometric':
        assetPath = biometricsEnable;
        break;
      case 'manual':
        assetPath = manualEnable;
        break;
      case 'web':
        assetPath = computer;
        break;
      case 'tankhwapatraface':
        assetPath = 'assets/images/face_input.png';
        break;
      default:
        assetPath = mobileEnable;
    }

    return Tooltip(
      message: message,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.primaryColor,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryColor.withOpacity(0.3),
              blurRadius: 6,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Image.asset(assetPath, height: 24, width: 24, fit: BoxFit.contain),
      ),
    );
  }
}
