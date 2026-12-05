import 'dart:convert';
import 'package:hrms/base/permission_const.dart';
import 'package:hrms/custom_widgets/common_filter/company_branch_filter.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../../../../provider/permission/permission_provider.dart';
import '../../../custom_widgets/user_info/user_info_screen.dart';
import 'models/attendance_insights_model.dart';

class AttendanceInsightsScreen extends StatefulWidget {
  final bool appBar;
  const AttendanceInsightsScreen({super.key, required this.appBar});

  @override
  State<AttendanceInsightsScreen> createState() => _AttendanceInsightsScreenState();
}

class _AttendanceInsightsScreenState extends State<AttendanceInsightsScreen> {
  bool _loading = false;
  List<Data> profileStatus = [];
  int _page = 1;
  int totalCount = 0;
  String? _selectedCompany;
  String? _selectedBranch;
  var scrollController = ScrollController();
  bool _isGridView = true; // Toggle state for view mode

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Network().setCurrentMenuPermission(
            FromPermissionName.attendanceInsights,
          );
    });
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      scrollController.addListener(pagination);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      _selectedCompany = prefs.getInt("companyId").toString();
      var result = await checkConnectivity();
      if (result) {
        await _loadPermissionData();
        await _loadData();
      } else {
        if (mounted) {
          connectionToast(context);
        }
      }
    });
  }

  bool isView = false;
  Future<void> _loadPermissionData() async {
    setState(() {
      _loading = true;
    });

    var provider = Provider.of<PermissionProvider>(context, listen: false);

    await provider.objPermissions!.then((resp) {
      if (resp.status == 200) {
        for (var value in resp.data!) {
          if (value.formName == "AttendanceInsights") {
            if (value.operationName!.contains(viewPermission)) {
              isView = true;
            }
          }
        }
      } else if (resp.status == sessionTimeout) {
        setState(() {
          _loading = false;
        });
        SessionExpireAlert().show(context);
      } else {
        setState(() {
          _loading = false;
        });
        customToast(resp.message.toString());
      }
    }).catchError((e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      if (mounted) customToast(e.toString());
    });
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (profileStatus.length < totalCount)) {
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

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
    });

    String url = '${AppColors.baseURL}dashboard/v1/attendanceAndTrackingInsights';
    Map req = {
      paramCompanyMasterId: _selectedCompany,
      "branchMasterID": _selectedBranch,
      "page": _page,
      "limit": 20,
    };
    await Network.postRequest<AttendanceInsightsModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => AttendanceInsightsModel.fromJson(json),
    ).then((resp) async {
      if (resp.status == 200) {
        if (_page == 1) profileStatus.clear();
        profileStatus.addAll(resp.data ?? []);

        totalCount = resp.totalcount ?? totalCount;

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
      print("Errorrr : ${e.toString()}");
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  Future<void> _onRefresh() async {
    var result = await checkConnectivity();
    if (!result) {
      connectionToast(context);
      return;
    }

    setState(() {
      _loading = true;
      _page = 1;
      totalCount = 0;
      profileStatus.clear();
    });

    await _loadData();

    setState(() {
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    final profileFields = Provider.of<ProfileFieldsProvider>(context);

    return Scaffold(
      appBar: !widget.appBar
          ? AppBar(
              title: Text("Attendance Insights", style: setAppBarStyle(context)),
              leadingWidth: MediaQuery.of(context).size.width * 0.10,
              centerTitle: true,
              toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
              iconTheme: setIconThemeStyle(context),
            )
          : null,
      body: Stack(
        children: [
          Visibility(
            visible: !_loading || profileStatus.isNotEmpty,
            child: RefreshIndicator(
              onRefresh: _onRefresh,
              color: AppColors.primaryColor,
              child: profileStatus.isNotEmpty
                  ? CustomScrollView(
                      controller: scrollController,
                      physics: const BouncingScrollPhysics(),
                      slivers: [
                        // Collapsing View Toggle Bar
                        SliverAppBar(
                          floating: true,
                          snap: true,
                          elevation: 2,
                          backgroundColor: Colors.white,
                          automaticallyImplyLeading: false,
                          toolbarHeight: 56,
                          flexibleSpace: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                )
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                    color: Colors.grey.shade100,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      _buildViewToggleButton(
                                        icon: Icons.grid_view_rounded,
                                        isSelected: _isGridView,
                                        onTap: () {
                                          setState(() {
                                            _isGridView = true;
                                          });
                                        },
                                      ),
                                      _buildViewToggleButton(
                                        icon: Icons.view_list_rounded,
                                        isSelected: !_isGridView,
                                        onTap: () {
                                          setState(() {
                                            _isGridView = false;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Content Area
                        _isGridView
                            ? SliverPadding(
                                padding: const EdgeInsets.all(12),
                                sliver: SliverMasonryGrid.count(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 12,
                                  mainAxisSpacing: 12,
                                  childCount: profileStatus.length,
                                  itemBuilder: (context, index) {
                                    return AttendanceGridTile(
                                      data: profileStatus[index],
                                      profileFields: profileFields,
                                    );
                                  },
                                ),
                              )
                            : SliverPadding(
                                padding: const EdgeInsets.all(12),
                                sliver: SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                      return Column(
                                        children: [
                                          countWidget(index, totalCount, context),
                                          AttendanceListTile(
                                            data: profileStatus[index],
                                            profileFields: profileFields,
                                          ),
                                          paddingWidget(index, totalCount),
                                        ],
                                      );
                                    },
                                    childCount: profileStatus.length,
                                  ),
                                ),
                              ),
                      ],
                    )
                  : CustomScrollView(
                      slivers: [
                        SliverFillRemaining(
                          child: const Center(
                            child: EmptyWidget(msg: "Data not found"),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
          Visibility(
            visible: _loading,
            child: loadingProgressbar(),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
          heroTag: 'insightFilter',
          onPressed: () async {
            var result = await checkConnectivity();
            if (result) {
              var data = await showDialog(
                  context: context,
                  barrierDismissible: false,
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
                        content: const SingleChildScrollView(
                          child: CompanyBranchFilter(),
                        ),
                      ));
              if (data != null) {
                _selectedCompany = data['companyId'];
                _selectedBranch = data['branchId'];
                if (mounted) {
                  setState(() {
                    _loading = true;
                  });
                }
                totalCount = 0;
                _page = 1;
                await _loadData();
              }
            } else {
              customToast(AppColors.connectError);
            }
          },
          backgroundColor: AppColors.primaryColor,
          foregroundColor: AppColors.primaryColor,
          child: const Icon(
            Icons.filter_alt,
            color: Colors.white,
          )),
    );
  }

  Widget _buildViewToggleButton({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primaryColor : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(
          icon,
          size: 20,
          color: isSelected ? Colors.white : Colors.grey.shade600,
        ),
      ),
    );
  }
}

class AttendanceGridTile extends StatelessWidget {
  final Data data;
  final ProfileFieldsProvider profileFields;
  const AttendanceGridTile({super.key, required this.data, required this.profileFields});

  // ---------------------- STATUS COLORS ----------------------
  Color getStatusBgColor() {
    switch (data.trackStatusLabel) {
      case "Not Punch-In":
        return Colors.grey.shade200;
      case "In-Office":
      case "Punch-In":
        return const Color(0xFFF0FDF4);
      case "Out-Office":
        return const Color(0xFFF0F9FF);
      case "Punch-Out":
        return const Color(0xFFFEF2F2);
      default:
        return const Color(0xFFF8FAFC);
    }
  }

  Color getStatusBorderColor() {
    switch (data.trackStatusLabel) {
      case "Not Punch-In":
        return Colors.grey.shade400;
      case "In-Office":
      case "Punch-In":
        return const Color(0xFFBBF7D0);
      case "Out-Office":
        return Colors.lightBlue.shade200;
      case "Punch-Out":
        return const Color(0xFFFECACA);
      default:
        return const Color(0xFFE2E8F0);
    }
  }

  Color getStatusTextColor() {
    switch (data.trackStatusLabel) {
      case "Not Punch-In":
        return Colors.grey.shade500;
      case "In-Office":
      case "Punch-In":
        return const Color(0xFF16A34A);
      case "Out-Office":
        return Colors.lightBlueAccent.shade700;
      case "Punch-Out":
        return const Color(0xFFDC2626);
      default:
        return const Color(0xFF475569);
    }
  }

  IconData getStatusIcon() {
    switch (data.trackStatusLabel) {
      case "Punch-In":
        return Icons.login;
      case "In-Office":
        return Icons.desk;
      case "Out-Office":
        return Icons.directions_car;
      case "Punch-Out":
        return Icons.logout;
      default:
        return Icons.close;
    }
  }

  // ---------------------- BADGE BUILDER ----------------------
  List<Widget> buildBadges(double font(double v)) {
    List<Widget> badges = [];

    Widget badge(String text, Color bg, Color border, Color txt) {
      return Container(
        margin: const EdgeInsets.only(right: 4, top: 6),
        padding: EdgeInsets.symmetric(horizontal: font(6), vertical: font(2)),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: border, width: 0.6),
        ),
        child: Text(
          text,
          style: TextStyle(fontSize: font(9), color: txt, fontWeight: FontWeight.bold),
        ),
      );
    }

    if (data.isWeekoff == true && (data.weekoffName?.isNotEmpty ?? false)) {
      badges.add(badge(data.weekoffName!, const Color(0xFFDBEAFE), const Color(0xFF1E40AF), const Color(0xFF1E40AF)));
    }
    if (data.isWorkFromHome == true && (data.workFromHomeName?.isNotEmpty ?? false)) {
      badges.add(
          badge(data.workFromHomeName!, const Color(0xFFFFF7ED), const Color(0xFF9A3412), const Color(0xFF9A3412)));
    }
    if (data.isHoliday == true && (data.holidayName?.isNotEmpty ?? false)) {
      badges.add(badge(data.holidayName!, const Color(0xFFF0F9FF), const Color(0xFF0369A1), const Color(0xFF0369A1)));
    }
    if (data.isLeave == true && (data.leaveNames?.isNotEmpty ?? false)) {
      badges.add(badge(data.leaveNames!, const Color(0xFFFAF5FF), const Color(0xFF7E22CE), const Color(0xFF7E22CE)));
    }

    return badges;
  }

  // ---------------------- RESPONSIVE UI LOGIC ----------------------
  double aspectRatio(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    if (h < 700) return 0.78; // small phones
    if (h > 900) return 1.00; // large phones & tablets
    return 0.88; // default
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final scale = size.width / 430;

    double font(double v) => v * scale.clamp(0.85, 1.5);
    double icon(double v) => v * scale.clamp(0.8, 1.4);

    final bgColor = getStatusBgColor();
    final borderColor = getStatusBorderColor();
    final textColor = getStatusTextColor();

    final name = (data.displayName ?? "").trim().isNotEmpty
        ? data.displayName!
        : "${data.firstName ?? ""} ${data.lastName ?? ""}".trim();

    final branch = (data.employeeBranches?.isNotEmpty ?? false)
        ? data.employeeBranches!.last.branchMaster?.branchName ?? "-"
        : "-";

    final dept = (data.employeeDepartments?.isNotEmpty ?? false)
        ? data.employeeDepartments!.last.department?.departmentName ?? "-"
        : "-";

    final designation = (data.employeeDesignations?.isNotEmpty ?? false)
        ? data.employeeDesignations!.last.designation?.designationName ?? "-"
        : "-";

    final employeeCode =
        (data.employeeJoiningDetails?.isNotEmpty ?? false) ? data.employeeJoiningDetails!.first.employeeCode ?? "" : "";

    final userNumber = data.userNumber ?? "";

    final hasAttendance = data.attendanceTransactions?.isNotEmpty ?? false;
    final inTime = hasAttendance ? formatIndianDateAndTime(data.attendanceTransactions!.first.inDatetime ?? "") : "";
    final outTime = hasAttendance ? formatIndianDateAndTime(data.attendanceTransactions!.first.outDateTime ?? "") : "";

    // Tracking data
    final hasTracking = data.trackings?.isNotEmpty ?? false;
    final lastTrackedTime = hasTracking ? formatIndianDateAndTime(data.trackings!.first.trackDatetime ?? "") : "";
    final lastTrackedLocation = hasTracking ? (data.trackings!.first.address ?? "") : "";
    final isTrackingUser = data.isTrackingUser ?? false;

    // Visit data
    final hasVisit = data.assignVisit?.isNotEmpty ?? false;
    final visitCheckIn = hasVisit ? formatIndianDateAndTime(data.assignVisit!.first.checkInDateTime ?? "") : "";
    final visitCheckOut = hasVisit ? formatIndianDateAndTime(data.assignVisit!.first.checkOutDateTime ?? "") : "";
    final customerName = hasVisit ? (data.assignVisit!.first.customer?.customerName ?? "") : "";
    final companyName = hasVisit ? (data.assignVisit!.first.customer?.companyName ?? "") : "";

    return LayoutBuilder(
      builder: (context, constraints) {
        return ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: constraints.maxWidth * 1.6, // Minimum height based on card width
          ),
          child: Container(
            decoration: BoxDecoration(
              color: bgColor,
              border: Border.all(color: borderColor, width: 1.2),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.all(font(10)).copyWith(top: font(6), bottom: font(12)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // ------------------ TOP BADGES ------------------
                      Align(
                        alignment: Alignment.topLeft,
                        child: Wrap(children: buildBadges(font)),
                      ),

                      // ------------------ NAME & EMPLOYEE CODE ------------------
                      Center(
                        child: Column(
                          children: [
                            Padding(
                              padding: EdgeInsets.only(right: 8),
                              child: Text(
                                name,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: font(14.5),
                                  fontWeight: FontWeight.w700,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            if (employeeCode.isNotEmpty)
                              Text(
                                "( $employeeCode )",
                                style: TextStyle(
                                  fontSize: font(11),
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            if (userNumber.isNotEmpty)
                              Text(
                                userNumber,
                                style: TextStyle(
                                  fontSize: font(11),
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                          ],
                        ),
                      ),
                      SizedBox(height: font(6)),

                      // ------------------ DESIGNATION, BRANCH, DEPT ------------------
                      if (designation != "-") _buildInfoRow(font, Icons.work_outline, designation),
                      if (profileFields.shouldShow(ProfileFieldKeys.branch))
                        _buildInfoRow(font, Icons.location_city, branch),
                      if (profileFields.shouldShow(ProfileFieldKeys.department))
                        _buildInfoRow(font, Icons.business, dept),

                      SizedBox(height: font(8)),

                      // ------------------ STATUS ICON + LABEL ------------------
                      Center(
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.all(font(8)),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.65),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(getStatusIcon(), color: textColor, size: icon(22)),
                            ),
                            SizedBox(height: font(3)),
                            Text(
                              data.trackStatusLabel ?? "-",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: font(13),
                                fontWeight: FontWeight.w700,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: font(8)),

                      // ------------------ IN / OUT ------------------
                      Container(
                        padding: EdgeInsets.symmetric(vertical: font(6), horizontal: font(8)),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.7),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: borderColor),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text("IN     : ",
                                    style: TextStyle(
                                        fontSize: font(9), fontWeight: FontWeight.bold, color: Colors.grey.shade600)),
                                Expanded(
                                  child: Text(
                                    inTime.isNotEmpty ? inTime : "--",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontSize: font(10), fontWeight: FontWeight.w700, color: Colors.black87),
                                  ),
                                ),
                              ],
                            ),
                            Divider(color: Colors.grey.shade300, height: font(6)),
                            Row(
                              children: [
                                Text("OUT : ",
                                    style: TextStyle(
                                        fontSize: font(9), fontWeight: FontWeight.bold, color: Colors.grey.shade600)),
                                Expanded(
                                  child: Text(
                                    outTime.isNotEmpty ? outTime : "--",
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontSize: font(10), fontWeight: FontWeight.w700, color: Colors.black87),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // ------------------ TRACKING INFO ------------------
                      SizedBox(height: font(8)),
                      Container(
                        padding: EdgeInsets.all(font(8)),
                        decoration: BoxDecoration(
                          color: Colors.blue.shade50.withOpacity(0.5),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.blue.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.location_on, size: icon(16), color: Colors.blue.shade700),
                                    SizedBox(width: font(4)),
                                    Text(
                                      isTrackingUser ? "In Tracking" : "Not In Tracking",
                                      style: TextStyle(
                                        fontSize: font(11),
                                        fontWeight: FontWeight.bold,
                                        color: Colors.blue.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            if (lastTrackedTime.isNotEmpty) ...[
                              SizedBox(height: font(4)),
                              Row(
                                children: [
                                  Icon(Icons.access_time, size: icon(13), color: Colors.grey.shade600),
                                  SizedBox(width: font(4)),
                                  Expanded(
                                    child: Text(
                                      "$lastTrackedTime (Last Tracked)",
                                      style: TextStyle(
                                        fontSize: font(9.5),
                                        color: Colors.grey.shade600,
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                            if (lastTrackedLocation.isNotEmpty) ...[
                              SizedBox(height: font(4)),
                              Text(
                                lastTrackedLocation,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: font(10),
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),

                      // ------------------ RECENT VISIT ------------------
                      if (hasVisit && visitCheckIn.isNotEmpty) ...[
                        SizedBox(height: font(8)),
                        Container(
                          padding: EdgeInsets.all(font(8)),
                          decoration: BoxDecoration(
                            color: Colors.purple.shade50.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.purple.shade200),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(Icons.person_pin_circle, size: icon(16), color: Colors.purple.shade700),
                                  SizedBox(width: font(4)),
                                  Text(
                                    "Recent Visit",
                                    style: TextStyle(
                                      fontSize: font(11),
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purple.shade700,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: font(4)),
                              Text(
                                "$visitCheckIn (Check-In)",
                                style: TextStyle(
                                  fontSize: font(10),
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              if (visitCheckOut.isNotEmpty) ...[
                                SizedBox(height: font(2)),
                                Text(
                                  "$visitCheckOut (Check-Out)",
                                  style: TextStyle(
                                    fontSize: font(10),
                                    color: Colors.black87,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                              if (customerName.isNotEmpty) ...[
                                SizedBox(height: font(2)),
                                Text(
                                  "Customer: $customerName${companyName.isNotEmpty ? " ($companyName)" : ""}",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: font(9.5),
                                    color: Colors.grey.shade700,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(height: font(4)), // Extra bottom padding
                      ],
                    ],
                  ),
                ),

                // ------------------ INFO ICON (TOP RIGHT) ------------------
                Positioned(
                  top: 4,
                  right: 4,
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () async {
                      var result = await checkConnectivity();
                      if (result) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => UserInfoScreen(userId: data.userMasterID),
                          ),
                        );
                      } else {
                        connectionToast(context);
                      }
                    },
                    child: Icon(Icons.info_outline_rounded, size: icon(16), color: Colors.grey.shade600),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(double Function(double) font, IconData icon, String text) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: font(2)),
      child: Row(
        children: [
          Icon(icon, size: font(12), color: Colors.grey.shade600),
          SizedBox(width: font(6)),
          Expanded(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: font(11),
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== LIST VIEW TILE ====================
class AttendanceListTile extends StatelessWidget {
  final Data data;
  final ProfileFieldsProvider profileFields;

  const AttendanceListTile({
    super.key,
    required this.data,
    required this.profileFields,
  });

  // ---------------------- STATUS THEME ----------------------
  Color getThemeColor() {
    switch (data.trackStatusLabel) {
      case "In-Office":
      case "Punch-In":
        return const Color(0xFF10B981);
      case "Out-Office":
        return const Color(0xFF0EA5E9);
      case "Punch-Out":
        return const Color(0xFFEF4444);
      case "Not Punch-In":
        return Colors.blueGrey.shade400;
      default:
        return const Color(0xFF64748B);
    }
  }

  IconData getStatusIcon() {
    switch (data.trackStatusLabel) {
      case "Punch-In":
        return Icons.login_rounded;
      case "In-Office":
        return Icons.desk_rounded;
      case "Out-Office":
        return Icons.directions_car_rounded;
      case "Punch-Out":
        return Icons.logout_rounded;
      default:
        return Icons.close_rounded;
    }
  }

  // ---------------------- COMPONENTS ----------------------
  Widget _buildBadge(
      String text, Color bg, Color border, double Function(double) font, double Function(double) spacing) {
    return Container(
      margin: EdgeInsets.only(right: spacing(6), bottom: spacing(4)),
      padding: EdgeInsets.symmetric(horizontal: spacing(8), vertical: spacing(4)),
      decoration: BoxDecoration(
        color: bg.withOpacity(0.1),
        borderRadius: BorderRadius.circular(spacing(6)),
        border: Border.all(color: border.withOpacity(0.5), width: 1),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: font(10), color: border, fontWeight: FontWeight.bold),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scale = size.width / 430;

    double font(double v) => v * scale.clamp(0.85, 1.5);
    double icon(double v) => v * scale.clamp(0.8, 1.4);
    double spacing(double v) => v * scale.clamp(0.85, 1.3);

    final themeColor = getThemeColor();

    // Employee Data
    final name = (data.displayName ?? "").trim().isNotEmpty
        ? data.displayName!
        : "${data.firstName ?? ""} ${data.lastName ?? ""}".trim();
    final branch = (data.employeeBranches?.isNotEmpty ?? false)
        ? data.employeeBranches!.last.branchMaster?.branchName ?? "-"
        : "-";
    final dept = (data.employeeDepartments?.isNotEmpty ?? false)
        ? data.employeeDepartments!.last.department?.departmentName ?? "-"
        : "-";
    final designation = (data.employeeDesignations?.isNotEmpty ?? false)
        ? data.employeeDesignations!.last.designation?.designationName ?? "-"
        : "-";
    final employeeCode =
        (data.employeeJoiningDetails?.isNotEmpty ?? false) ? data.employeeJoiningDetails!.first.employeeCode ?? "" : "";

    // Attendance & Tracking
    final hasAttendance = data.attendanceTransactions?.isNotEmpty ?? false;
    final inTime = hasAttendance ? formatIndianDateAndTime(data.attendanceTransactions!.first.inDatetime ?? "") : "";
    final outTime = hasAttendance ? formatIndianDateAndTime(data.attendanceTransactions!.first.outDateTime ?? "") : "";
    final hasTracking = data.trackings?.isNotEmpty ?? false;
    final lastTrackedTime = hasTracking ? formatIndianDateAndTime(data.trackings!.first.trackDatetime ?? "") : "";
    final lastTrackedLocation = hasTracking ? (data.trackings!.first.address ?? "") : "";

    // Visit Data
    final hasVisit = data.assignVisit?.isNotEmpty ?? false;
    final visitCheckIn = hasVisit ? formatIndianDateAndTime(data.assignVisit!.first.checkInDateTime ?? "") : "";
    final visitCheckOut = hasVisit ? formatIndianDateAndTime(data.assignVisit!.first.checkOutDateTime ?? "") : "";
    final customerName = hasVisit ? (data.assignVisit!.first.customer?.customerName ?? "") : "";
    final companyName = hasVisit ? (data.assignVisit!.first.customer?.companyName ?? "") : "";

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(spacing(20)),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: spacing(15), offset: Offset(0, spacing(5)))
        ],
      ),
      child: Column(
        children: [
          // 1. TOP SECTION: PROFILE & STATUS
          Padding(
            padding: EdgeInsets.all(spacing(16)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Status Indicator Circle
                Container(
                  width: spacing(70),
                  height: spacing(70),
                  decoration: BoxDecoration(
                    color: themeColor.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: themeColor, width: 2),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(getStatusIcon(), color: themeColor, size: icon(24)),
                      Text(
                        data.trackStatusLabel ?? "-",
                        style: TextStyle(fontSize: font(8), fontWeight: FontWeight.bold, color: themeColor),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: spacing(16)),
                // Employee Details
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(name,
                                style: TextStyle(
                                    fontSize: font(18), fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
                          ),
                          GestureDetector(
                            onTap: () async {
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => UserInfoScreen(userId: data.userMasterID)));
                            },
                            child: Icon(Icons.info_outline_rounded, color: Colors.grey.shade400, size: icon(22)),
                          ),
                        ],
                      ),
                      SizedBox(height: spacing(4)),
                      _buildIconLabel(Icons.badge_outlined, employeeCode, Colors.blueGrey, font, icon, spacing),
                      _buildIconLabel(Icons.work_outline, designation, Colors.blueGrey, font, icon, spacing,
                          isItalic: true),
                      if (profileFields.shouldShow(ProfileFieldKeys.branch))
                        _buildIconLabel(
                            Icons.business_rounded, "$branch / $dept", Colors.blueGrey, font, icon, spacing),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 2. BADGES SECTION
          if (data.isWeekoff == true || data.isWorkFromHome == true || data.isHoliday == true || data.isLeave == true)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: spacing(16)),
              child: Wrap(
                children: [
                  if (data.isWeekoff == true)
                    _buildBadge(
                        data.weekoffName ?? "Weekoff", const Color(0xFFDBEAFE), const Color(0xFF1E40AF), font, spacing),
                  if (data.isWorkFromHome == true)
                    _buildBadge(data.workFromHomeName ?? "WFH", const Color(0xFFFFF7ED), const Color(0xFF9A3412), font,
                        spacing),
                  if (data.isHoliday == true)
                    _buildBadge(
                        data.holidayName ?? "Holiday", const Color(0xFFF0F9FF), const Color(0xFF0369A1), font, spacing),
                  if (data.isLeave == true)
                    _buildBadge(
                        data.leaveNames ?? "Leave", const Color(0xFFFAF5FF), const Color(0xFF7E22CE), font, spacing),
                ],
              ),
            ),

          Divider(height: spacing(32), thickness: 1, indent: spacing(16), endIndent: spacing(16)),

          // 3. ATTENDANCE TIMES (IN/OUT)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: spacing(16)),
            child: Row(
              children: [
                _buildTimeBox("IN TIME", inTime, Colors.green, font, spacing),
                SizedBox(width: spacing(12)),
                _buildTimeBox("OUT TIME", outTime, Colors.red, font, spacing),
              ],
            ),
          ),

          // 4. TRACKING SECTION
          Container(
            margin: EdgeInsets.all(spacing(16)),
            padding: EdgeInsets.all(spacing(12)),
            decoration: BoxDecoration(
                color: Colors.blue.shade50.withOpacity(0.5),
                borderRadius: BorderRadius.circular(spacing(12)),
                border: Border.all(color: Colors.blue.shade100)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.location_on, size: icon(16), color: Colors.blue.shade700),
                    SizedBox(width: spacing(6)),
                    Text(data.isTrackingUser == true ? "In Tracking" : "Not In Tracking",
                        style: TextStyle(fontSize: font(12), fontWeight: FontWeight.bold, color: Colors.blue.shade700)),
                  ],
                ),
                if (lastTrackedTime.isNotEmpty) ...[
                  SizedBox(height: spacing(8)),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Last Tracked",
                          style:
                              TextStyle(fontSize: font(9), color: Colors.blue.shade300, fontWeight: FontWeight.bold)),
                      Text(lastTrackedTime,
                          style: TextStyle(
                              fontSize: font(11), fontWeight: FontWeight.w600, color: const Color(0xFF1E293B))),
                    ],
                  ),
                ],
                if (lastTrackedLocation.isNotEmpty) ...[
                  SizedBox(height: spacing(6)),
                  Text(lastTrackedLocation,
                      style: TextStyle(fontSize: font(12), color: Colors.grey.shade700, height: 1.4)),
                ],
              ],
            ),
          ),

          // 5. RECENT VISIT SECTION
          if (hasVisit && visitCheckIn.isNotEmpty)
            Container(
              margin: EdgeInsets.only(left: spacing(16), right: spacing(16), bottom: spacing(16)),
              padding: EdgeInsets.all(spacing(12)),
              decoration: BoxDecoration(
                  color: Colors.purple.shade50.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(spacing(12)),
                  border: Border.all(color: Colors.purple.shade100)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.person_pin_circle, size: icon(16), color: Colors.purple.shade700),
                      SizedBox(width: spacing(6)),
                      Text("Recent Visit",
                          style: TextStyle(
                              fontSize: font(12), fontWeight: FontWeight.bold, color: Colors.purple.shade700)),
                    ],
                  ),
                  SizedBox(height: spacing(8)),
                  Row(
                    children: [
                      _buildVisitTime("Check-In", visitCheckIn, font),
                      SizedBox(width: spacing(20)),
                      if (visitCheckOut.isNotEmpty) _buildVisitTime("Check-Out", visitCheckOut, font),
                    ],
                  ),
                  if (customerName.isNotEmpty) ...[
                    SizedBox(height: spacing(8)),
                    _buildIconLabel(
                        Icons.person,
                        "Customer: $customerName ${companyName.isNotEmpty ? '($companyName)' : ''}",
                        Colors.purple.shade900,
                        font,
                        icon,
                        spacing),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }

  // ---------------------- HELPER WIDGETS ----------------------
  Widget _buildIconLabel(IconData icon, String label, Color color, double Function(double) font,
      double Function(double) iconSize, double Function(double) spacing,
      {bool isItalic = false}) {
    return Padding(
      padding: EdgeInsets.only(top: spacing(4)),
      child: Row(
        children: [
          Icon(icon, size: iconSize(14), color: color.withOpacity(0.6)),
          SizedBox(width: spacing(6)),
          Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontSize: font(12), color: color, fontStyle: isItalic ? FontStyle.italic : FontStyle.normal),
                  overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }

  Widget _buildTimeBox(
      String label, String time, Color color, double Function(double) font, double Function(double) spacing) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: spacing(10)),
        decoration: BoxDecoration(
            color: color.withOpacity(0.05),
            borderRadius: BorderRadius.circular(spacing(12)),
            border: Border.all(color: color.withOpacity(0.2))),
        child: Column(
          children: [
            Text(label, style: TextStyle(fontSize: font(10), fontWeight: FontWeight.bold, color: color)),
            SizedBox(height: spacing(2)),
            Text(time.isEmpty ? "--:--" : time,
                style: TextStyle(fontSize: font(13), fontWeight: FontWeight.bold, color: const Color(0xFF1E293B))),
          ],
        ),
      ),
    );
  }

  Widget _buildVisitTime(String label, String time, double Function(double) font) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: font(9), color: Colors.purple.shade300, fontWeight: FontWeight.bold)),
        Text(time, style: TextStyle(fontSize: font(11), fontWeight: FontWeight.w600, color: const Color(0xFF1E293B))),
      ],
    );
  }
}
