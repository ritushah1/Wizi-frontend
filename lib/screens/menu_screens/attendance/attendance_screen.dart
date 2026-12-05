// ignore_for_file: unnecessary_null_comparison

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/permission_const.dart';
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc_dialog/date_filter_dialog.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/attendance_model.dart';
import 'package:hrms/screens/menu_screens/attendance/attendance_log.dart';

import '../../../base/app_colors.dart';
import '../../../base/common_ui_methods.dart';
import '../../../base/image_constants.dart';
import '../../../custom_widgets/misc/empty_widget.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';

class AttendanceScreen extends StatefulWidget {
  final bool showAppbar;

  const AttendanceScreen({Key? key, required this.showAppbar}) : super(key: key);

  @override
  _AttendanceScreenState createState() => _AttendanceScreenState();
}

class _AttendanceScreenState extends State<AttendanceScreen> {
  bool _loading = true;
  bool _isPaginating = false;
  List<Data> dataList = [];
  String? attedanceInForm;
  DateTime? startDate;
  DateTime? endDate;
  late final TextEditingController startDateCtrl;
  late final TextEditingController endDateCtrl;
  int page = 1;
  int totalCount = 0;
  late final ScrollController scrollController;
  int _calculatedLimit = 10;

  @override
  void initState() {
    super.initState();
    Network.currentPermission = FromPermissionName.attendance;
    startDateCtrl = TextEditingController();
    endDateCtrl = TextEditingController();
    scrollController = ScrollController();
    scrollController.addListener(pagination);

    SchedulerBinding.instance.addPostFrameCallback((_) => _initializeData());
  }

  Future<void> _initializeData() async {
    final current = DateTime.now();
    startDate = DateTime(current.year, current.month, 1);
    endDate = current;
    startDateCtrl.text = DateFormat("dd-MM-yyyy").format(startDate!);
    endDateCtrl.text = DateFormat("dd-MM-yyyy").format(endDate!);

    _calculateLimit();

    final result = await checkConnectivity();
    if (result) {
      await _loadData();
    } else {
      if (mounted) {
        setState(() => _loading = false);
        connectionToast();
      }
    }
  }

  void _calculateLimit() {
    if (startDate != null && endDate != null) {
      final difference = endDate!.difference(startDate!).inDays + 1;
      _calculatedLimit = difference;
    }
  }

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    endDateCtrl.dispose();
    startDateCtrl.dispose();
    super.dispose();
  }

  Future<void> pagination() async {
    if (_isPaginating ||
        scrollController.position.pixels != scrollController.position.maxScrollExtent ||
        dataList.length >= totalCount) {
      return;
    }

    _isPaginating = true;
    final result = await checkConnectivity();

    if (result) {
      setState(() {
        page += 1;
      });
      await _loadData();
    } else {
      if (mounted) connectionToast(context);
    }

    _isPaginating = false;
  }

  Future<void> _loadData() async {
    if (!mounted) return;

    if (page == 1) {
      setState(() => _loading = true);
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString("userid");
      attedanceInForm = prefs.getString("attendanceInForm");

      final url = "${AppColors.baseURL}myDetails/v1/getUserAttendance";
      final req = {
        paramUserMasterId: userId,
        "calendarstartdate": DateFormat("yyyy-MM-dd").format(startDate!),
        "calendarenddate": DateFormat("yyyy-MM-dd").format(endDate!),
        "exportData": false,
        "limit": _calculatedLimit,
        "page": page,
      };

      final resp = await Network.postRequest<AttendanceModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AttendanceModel.fromJson(json),
      );

      if (!mounted) return;

      if (resp.status == 200) {
        if (page == 1) {
          dataList.clear();
        }

        totalCount = resp.totalcount ?? 0;
        if (resp.data != null) {
          dataList.addAll(resp.data!);
        }

        // Sort in descending order (latest date first)
        dataList.sort((a, b) {
          final dateA = DateTime.parse(a.attendanceDate.toString());
          final dateB = DateTime.parse(b.attendanceDate.toString());
          return dateB.compareTo(dateA);
        });

        await prefs.setString('attendanceInForm', resp.attendanceInMobile ?? "InOut");
        attedanceInForm = resp.attendanceInMobile ?? "InOut";
        setState(() => _loading = false);
      } else if (resp.status == sessionTimeout) {
        setState(() => _loading = false);
        SessionExpireAlert().show(context);
      } else {
        setState(() => _loading = false);
        customToast(AppColors.baseError);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        customToast(e.toString());
      }
    }
  }

  Widget setActionIconStyle(context, {IconData? icon, VoidCallback? onTap}) {
    if (MediaQuery.of(context).size.width >= 600) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.02,
          vertical: MediaQuery.of(context).size.height * 0.002,
        ),
        child: CircleAvatar(
          backgroundColor: widget.showAppbar ? Colors.white : AppColors.iconColor,
          radius: 30,
          child: IconButton(
            padding: EdgeInsets.only(
              right: MediaQuery.of(context).size.width * 0.01,
            ),
            icon: Icon(
              icon,
              color: !widget.showAppbar ? Colors.white : AppColors.iconColor,
              size: MediaQuery.of(context).size.width / 20,
            ),
            onPressed: onTap,
          ),
        ),
      );
    } else {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 00,
          vertical: MediaQuery.of(context).size.height * 0.004,
        ),
        child: CircleAvatar(
          backgroundColor: widget.showAppbar ? Colors.white : AppColors.iconColor,
          radius: 25,
          child: IconButton(
            padding: EdgeInsets.only(
              right: MediaQuery.of(context).size.width * 0.00,
            ),
            icon: Icon(
              icon,
              color: !widget.showAppbar ? Colors.white : AppColors.iconColor,
              size: MediaQuery.of(context).size.width / 15,
            ),
            onPressed: onTap,
          ),
        ),
      );
    }
  }

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    if (!await checkConnectivity()) {
      if (mounted) connectionToast(context);
      return;
    }

    if (mounted) setState(() => _loading = true);

    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString("userid");

      final url = "${AppColors.baseURL}myDetails/v1/getUserAttendance";
      final req = {
        paramUserMasterId: userId,
        "calendarstartdate": DateFormat("yyyy-MM-dd").format(startDate!),
        "calendarenddate": DateFormat("yyyy-MM-dd").format(endDate!),
        "exportData": true,
        "limit": _calculatedLimit,
        "page": page,
      };

      final response = await Network().downloadAttendanceRegister(url, jsonEncode(req));

      if (response.headers['content-type']?.contains('application/json') == true) {
        final decoded = jsonDecode(utf8.decode(response.bodyBytes!));
        final message = decoded["message"] == "No Data To Download."
            ? "No data found to export!"
            : decoded["message"] ?? "Unexpected response";

        if (mounted) customToast(message);
        return;
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final directory = await getTemporaryDirectory();
      final filePath = "${directory.path}/AttendanceReport_$timestamp.xlsx";

      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes!);

      if (isDownload) {
        await OpenFile.open(file.path);
      } else {
        await Share.shareXFiles(
          [XFile(filePath)],
          text: 'Attendance Report',
          subject: 'Sharing Excel File',
        );
      }
    } catch (e) {
      if (mounted) customToast("Error: ${e.toString()}");
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: widget.showAppbar
          ? AppBar(
              title: Text(
                "Attendance",
                style: setAppBarStyle(context),
              ),
              centerTitle: true,
              leadingWidth: MediaQuery.of(context).size.width * 0.10,
              toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
              iconTheme: setIconThemeStyle(context),
              actions: [
                setActionIconStyle(context, icon: Icons.filter_alt_sharp, onTap: _showDateFilterDialog),
                setActionIconStyle(context, icon: Icons.download, onTap: _showDownloadDialog),
              ],
            )
          : null,
      persistentFooterButtons: widget.showAppbar
          ? null
          : [
              setActionIconStyle(context, icon: Icons.filter_alt_sharp, onTap: _showDateFilterDialog),
              setActionIconStyle(context, icon: Icons.download, onTap: _showDownloadDialog),
            ],
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || dataList.isNotEmpty,
            child: dataList.isNotEmpty
                ? Column(
                    children: [
                      startDateCtrl.text.isEmpty || endDateCtrl.text.isEmpty ? Container() : filterCard(),
                      Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          controller: scrollController,
                          itemCount: dataList.length,
                          itemBuilder: (context, index) {
                            return attendanceCard(index);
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

//getAttendanceListItem
  Widget getAttendanceListItem({String? attendanceid, Widget? suffix, String? field, String? value, String? image}) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Wrap(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: responsiveUi().adjustWidth(width) * 0.015,
            vertical: responsiveUi().adjustHeight(height) * 0.01,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.only(top: 3.0),
                child: Image.asset(
                  '$image',
                  width: MediaQuery.of(context).size.width * 0.10,
                  errorBuilder: (context, obj, stacktrace) {
                    return const Icon(Icons.error, color: AppColors.iconColor);
                  },
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * 0.01,
                  ),
                  child: Wrap(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          '$field',
                          style: setTitleStyle(context),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: Text(
                          '$value',
                          style: setSubTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              attedanceInForm == "InOut" || attedanceInForm == null || attedanceInForm!.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.fromLTRB(0, 0, 10, 0),
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        onPressed: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (BuildContext context) => AttendanceLog(
                                        attendanceId: attendanceid.toString(),
                                        isAppBarVisible: true,
                                      )));
                        },
                        icon: const Icon(Icons.history, size: 14),
                        label: Text(
                          "Log",
                          style: setButtonTextStyle(context),
                        ),
                      ),
                    )
                  : Container(),
              Visibility(
                visible: suffix != null,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8.0,
                  ),
                  child: suffix,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget attendanceCard(int index) {
    return Column(
      children: [
        countWidget(index, totalCount, context),
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 8.0,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.primaryColor),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8.0,
                  offset: Offset(
                    0.0,
                    5.0,
                  ),
                ),
              ],
              borderRadius: BorderRadius.circular(
                10,
              ),
            ),
            child: Wrap(
              children: [
                getAttendanceListItem(
                    attendanceid: dataList[index].attendanceTransID.toString(),
                    field: "Attendance Date",
                    image: icCalender,
                    value: DateFormat('dd-MM-yyyy').format(
                      DateTime.parse(
                        dataList[index].attendanceDate.toString(),
                      ),
                    )),
                getAttendanceData(index),
                Visibility(
                  visible: attedanceInForm == "InOut" || attedanceInForm == null || attedanceInForm!.isEmpty,
                  child: Wrap(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  "Punch In",
                                  style: setTitleStyle(context),
                                ),
                                Text(
                                  formatIndianDateAndTime(dataList[index].inTime),
                                  style: setHomePunchInPunchOut(context),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text("Punch Out", style: setTitleStyle(context)),
                                Text(
                                  formatIndianDateAndTime(dataList[index].outTime),
                                  style: setHomePunchInPunchOut(context),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(thickness: 1),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 15,
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Attendance : ",
                        style: setTeamTextStyle(context),
                      ),
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            dataList[index].title!.join(" + "),
                            style: setGreySubTitleStyle(context).copyWith(
                              color: AppColors.primaryColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        paddingWidget(index, totalCount)
      ],
    );
  }

  Widget getAttendanceData(int index) {
    final item = dataList[index];

    bool hasAnyData = (item.lateBy?.isNotEmpty ?? false) ||
        (item.earlyBy?.isNotEmpty ?? false) ||
        (item.shiftInTime?.isNotEmpty ?? false) ||
        (item.shiftOutTime?.isNotEmpty ?? false) ||
        (item.penalty?.isNotEmpty ?? false) ||
        (item.penaltyDeduction?.isNotEmpty ?? false) ||
        ((item.roundOffHours?.isNotEmpty ?? false) &&
            item.roundOffHours != "0" &&
            (attedanceInForm == "InOut" || attedanceInForm == null || attedanceInForm!.isEmpty));
    return Column(
      children: [
        const Divider(thickness: 1),
        Column(
          children: [
            if (dataList[index].lateBy?.isNotEmpty ?? false)
              _getWidget(
                'Late By :',
                durationToString(int.parse(dataList[index].lateBy!)),
              ),
            if (dataList[index].earlyBy?.isNotEmpty ?? false)
              _getWidget(
                'Early By :',
                durationToString(int.parse(dataList[index].earlyBy!)),
              ),
            if (dataList[index].shiftInTime?.isNotEmpty ?? false)
              _getWidget(
                'Shift In Time :',
                "${dataList[index].shiftInTime}",
              ),
            if (dataList[index].shiftOutTime?.isNotEmpty ?? false)
              _getWidget(
                'Shift Out Time :',
                "${dataList[index].shiftOutTime}",
              ),
            if (dataList[index].penalty?.isNotEmpty ?? false)
              _getWidget(
                'Penalty :',
                '${dataList[index].penalty} ${dataList[index].penaltyDeduction}',
              ),
            if ((dataList[index].roundOffHours?.isNotEmpty ?? false) &&
                dataList[index].roundOffHours != "0" &&
                (attedanceInForm == "InOut" || attedanceInForm == null || attedanceInForm!.isEmpty))
              _getWidget(
                'Working Hours :',
                '${dataList[index].roundOffHours}',
              ),
            if (hasAnyData) const Divider(thickness: 1),
          ],
        ),
      ],
    );
  }

  Widget _getWidget(String? title, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.025,
          ),
          child: Text(
            "$title",
            style: setTitleStyle(context),
          ),
        ),
        Expanded(
          child: Text(
            value,
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
            textAlign: TextAlign.left,
          ),
        ),
        const SizedBox(
          height: 12,
        ),
      ],
    );
  }

  String durationToString(int minutes) {
    final d = Duration(minutes: minutes);

    // Use in-hours to get the total hours (handles > 24h correctly)
    final hours = d.inHours;
    final mins = d.inMinutes.remainder(60);

    final hourStr = hours == 0 ? '' : '$hours ${hours == 1 ? 'hr' : 'hrs'}';
    final minStr = mins == 0 ? '' : '$mins ${mins == 1 ? 'min' : 'mins'}';

    return '$hourStr $minStr'.trim();
  }

  Future<void> _showDateFilterDialog() async {
    final data = await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Date Filter",
              style: setFilterTextStyle(context),
              textAlign: TextAlign.start,
            ),
            setCloseIconStyle(context),
          ],
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15.0)),
        ),
        content: const DateFilterDialog(),
      ),
    );

    if (data != null && mounted) {
      startDate = DateTime.parse(data[paramStartDate]);
      endDate = DateTime.parse(data[paramEndDate]);
      startDateCtrl.text = DateFormat("dd-MM-yyyy").format(startDate!);
      endDateCtrl.text = DateFormat("dd-MM-yyyy").format(endDate!);

      _calculateLimit();
      page = 1;
      setState(() => _loading = true);
      await _loadData();
    }
  }

  void _showDownloadDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Image.asset(
                    'assets/images/login_icon.png',
                    height: 50,
                    width: 200,
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 5.0),
              child: Divider(thickness: 1),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Download Or Share Excel File",
              style: setTitleStyle(context),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    downloadAndSaveExcel(true);
                  },
                  icon: const Icon(Icons.download),
                  label: const Text("Download"),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    downloadAndSaveExcel(false);
                  },
                  icon: const Icon(Icons.share),
                  label: const Text("Share"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
