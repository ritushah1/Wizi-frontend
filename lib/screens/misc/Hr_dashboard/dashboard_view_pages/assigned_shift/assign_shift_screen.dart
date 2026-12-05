import 'dart:convert';
import 'dart:io';
import 'package:hrms/custom_widgets/common_filter/common_filter_with_date_and_auth.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/models/misc/dropdown_user_model.dart' as ae;
import 'package:intl/intl.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/custom_widgets/user_info/user_info_screen.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'models/list_model.dart';

class AssignShiftScreen extends StatefulWidget {
  const AssignShiftScreen({super.key});

  @override
  State<AssignShiftScreen> createState() => _AssignShiftScreenState();
}

class _AssignShiftScreenState extends State<AssignShiftScreen> with ConnectivityMixin {
  bool _loading = true;
  int _page = 1;
  int totalCount = 0;
  EmployeeShiftData? _employeeShiftData;
  final List<EmployeeRow> rowsList = [];
  final List<String> datesArrayRowsList = [];
  late int _selectedCompany;
  var scrollController = ScrollController();
  bool assignTypeFilter = true;
  var branchMasterId,
      designationMasterId,
      departmentMasterId,
      divisionMasterId,
      workingAreaId,
      workingLocationId,
      projectId,
      skillCategoryId,
      salaryType,
      employmentType;

  var startDate = "", endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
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
      SharedPreferences pref = await SharedPreferences.getInstance();
      _selectedCompany = pref.getInt("companyId")!;

      // Default to today's date
      final week = DateTime.now().subtract(Duration(days: 7));
      final today = DateTime.now();
      final todayFormatted = DateFormat("dd-MM-yyyy").format(today);
      final weekFormatted = DateFormat("dd-MM-yyyy").format(week);
      startDate = DateFormat("yyyy-MM-dd").format(week);
      endDate = DateFormat("yyyy-MM-dd").format(today);
      startDateCtrl.text = weekFormatted;
      endDateCtrl.text = todayFormatted;

      await loadUserData();
      _loadData();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    _loadData();
  }

  Future<void> pagination() async {
    if ((scrollController.position.pixels == scrollController.position.maxScrollExtent) &&
        (rowsList.length < totalCount)) {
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
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}employeeshift/v1/getEmployeeShiftReport";

      Map req = {
        "page": _page,
        "limit": 10,
        "fromDate": startDate,
        "toDate": endDate,
        "company": _selectedCompany,
        "branch": branchMasterId ?? "",
        "department": departmentMasterId ?? "",
        "designation": designationMasterId ?? "",
        "division": divisionMasterId ?? "",
        "workingArea": workingAreaId ?? "",
        "workingLocation": workingLocationId ?? "",
        "projectID": projectId ?? "",
        "skillCategory": skillCategoryId ?? "",
        "salarytype": salaryType ?? "",
        "employmentType": employmentType ?? "",
        "user": userIds,
        "exportData": false,
      };
      await Network.postRequest<EmployeeShiftReport>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => EmployeeShiftReport.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          _employeeShiftData = resp.data;
          if (_page == 1) {
            datesArrayRowsList.clear();
            rowsList.clear();
          }
          totalCount = _employeeShiftData?.count ?? 0;
          _employeeShiftData?.rows.forEach(
            (element) {
              rowsList.add(element);
            },
          );
          _employeeShiftData?.datesArray.forEach(
            (element) {
              datesArrayRowsList.add(element);
            },
          );

          setState(() {
            _loading = false;
          });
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

  List<int?> userIds = [];

  Future<void> loadUserData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}$allCompanyWiseUsersDropdownUrl";

      Map req = {
        "page": "",
        "limit": "",
        paramCompanyMasterId: _selectedCompany,
      };
      await Network.postRequest<ae.DropDownUserModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ae.DropDownUserModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          userIds.clear();
          resp.data?.forEach((element) {
            userIds.add(element.userMasterID);
          });
          setState(() {
            _loading = false;
          });
        } else {
          setState(() {
            _loading = false;
          });
          customToast(AppColors.baseError);
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        customToast(e.toString());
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
      body: Stack(
        children: [
          Column(
            children: [
              startDateCtrl.text == "" || endDateCtrl.text == "" ? Container() : filterCard(),
              _employeeShiftData != null
                  ? Expanded(
                      child: ListView.builder(
                        controller: scrollController,
                        itemCount: rowsList.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final item = rowsList[index];
                          final dates = datesArrayRowsList;
                          return Column(
                            children: [
                              countWidget(index, _employeeShiftData?.count, context),
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 15),
                                  decoration: primaryDecoration(),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // ── Employee header ──────────────────────────
                                      ListTile(
                                        minVerticalPadding: 0,
                                        visualDensity: VisualDensity.compact,
                                        contentPadding: const EdgeInsets.all(0),
                                        leading: UserImageAlt(
                                          item.displayName ?? "",
                                          MediaQuery.of(context).size.width * 0.04,
                                          radius: MediaQuery.of(context).size.width * 0.06,
                                        ),
                                        title: Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                item.displayName?.trim() ?? "",
                                                style: setTitleStyle(context),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () async {
                                                var result = await checkConnectivity();
                                                if (result) {
                                                  if (!context.mounted) return;
                                                  Navigator.push(
                                                    context,
                                                    MaterialPageRoute(
                                                      builder: (context) => UserInfoScreen(
                                                        userId: item.userMasterID,
                                                      ),
                                                    ),
                                                  );
                                                } else {
                                                  if (!context.mounted) return;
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
                                        subtitle: Text(
                                          item.employeeCode ?? "",
                                          style: setSubTitleStyle(context),
                                        ),
                                      ),
                                      Divider(thickness: 1.5, color: Colors.grey.shade200),

                                      // ── Static employee details ──────────────────
                                      if (item.designationName != null && item.designationName!.isNotEmpty)
                                        _getField(
                                          "assets/images/designation.png",
                                          "Designation",
                                          item.designationName!,
                                        ),
                                      if (item.departmentName != null && item.departmentName!.isNotEmpty)
                                        _getField(
                                          "assets/images/department.png",
                                          "Department",
                                          item.departmentName!,
                                        ),
                                      if (item.branchName != null && item.branchName!.isNotEmpty)
                                        _getField(
                                          "assets/images/branch.png",
                                          "Branch",
                                          item.branchName!,
                                        ),
                                      if (item.companyName != null && item.companyName!.isNotEmpty)
                                        _getField(
                                          "assets/images/company.png",
                                          "Company",
                                          item.companyName!,
                                        ),

                                      // ── Horizontal date-shift scroll ─────────────
                                      if (dates.isNotEmpty) ...[
                                        Divider(thickness: 1.5, color: Colors.grey.shade200),
                                        SizedBox(
                                          height: 100,
                                          child: ListView.separated(
                                            scrollDirection: Axis.horizontal,
                                            padding: const EdgeInsets.symmetric(vertical: 6),
                                            itemCount: dates.length,
                                            separatorBuilder: (_, __) => const SizedBox(width: 8),
                                            itemBuilder: (context, di) {
                                              final date = dates[di];
                                              final shift = item.shifts[date];
                                              final empShift = shift?.employeeShift;
                                              final roaster = shift?.roaster;
                                              final hasShift = empShift != null && empShift.isNotEmpty;
                                              final hasRoaster = roaster != null && roaster.isNotEmpty;
                                              final bothPresent = hasShift && hasRoaster;
                                              final bothNull = !hasShift && !hasRoaster;

                                              // colour logic
                                              final cardColor = bothNull
                                                  ? Colors.grey.shade100
                                                  : bothPresent
                                                      ? Colors.green.shade50
                                                      : Colors.amber.shade50;
                                              final borderColor = bothNull
                                                  ? Colors.grey.shade300
                                                  : bothPresent
                                                      ? Colors.green.shade400
                                                      : Colors.amber.shade400;
                                              final textColor = bothNull
                                                  ? Colors.grey.shade500
                                                  : bothPresent
                                                      ? Colors.green.shade700
                                                      : Colors.amber.shade800;

                                              return Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                decoration: BoxDecoration(
                                                  // color: cardColor,
                                                  borderRadius: BorderRadius.circular(10),
                                                  border: Border.all(color: Colors.grey.shade400),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      date,
                                                      style: TextStyle(
                                                        fontSize: 11,
                                                        fontWeight: FontWeight.bold,
                                                        color: Colors.grey.shade700,
                                                      ),
                                                    ),
                                                    const SizedBox(height: 4),
                                                    if (bothNull)
                                                      Text(
                                                        "N/A",
                                                        style: TextStyle(fontSize: 11, color: textColor),
                                                      )
                                                    else ...[
                                                      if (hasShift)
                                                        Text(
                                                          "Employee Shift: $empShift",
                                                          style: TextStyle(fontSize: 11, color: textColor),
                                                          maxLines: 2,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      if (hasRoaster)
                                                        Text(
                                                          "Roaster: $roaster",
                                                          style: TextStyle(fontSize: 11, color: textColor),
                                                          maxLines: 2,
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                    ],
                                                  ],
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                              ),
                              paddingWidget(index, _employeeShiftData?.count)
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
      floatingActionButton: SizedBox(
        height: MediaQuery.of(context).size.width * 0.12,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Visibility(
              visible: _employeeShiftData != null,
              child: FloatingActionButton(
                  heroTag: 'assignShiftDownload',
                  onPressed: () {
                    showDialog(
                      context: context,
                      builder: (context) {
                        return StatefulBuilder(
                          builder: (context, dialogState) => AlertDialog(
                            insetPadding: setPaddingStyle(context),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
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
                              _loading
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
                                                    _loading = true;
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
                                                    _loading = true;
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
                      },
                    );
                  },
                  backgroundColor: AppColors.primaryColor,
                  foregroundColor: AppColors.primaryColor,
                  child: const Icon(
                    Icons.download,
                    color: Colors.white,
                  )),
            ),
            FloatingActionButton(
                heroTag: 'assignShiftFilter',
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
                              content: const CommonFilterWithDateAndAuth(
                                showPayrollFreq: false,
                                  showStatus : false
                              ),
                            ));
                    if (data != null) {
                      userIds = data['user'] ?? [];
                      _selectedCompany = int.tryParse(data['company'].toString()) ?? _selectedCompany;

                      // branches — List<int?>
                      final branches = data['branches'] as List?;
                      branchMasterId = (branches != null && branches.isNotEmpty) ? branches : null;

                      // departments — List<int?>
                      final departments = data['departments'] as List?;
                      departmentMasterId = (departments != null && departments.isNotEmpty) ? departments : null;

                      // designations — List<int?>
                      final designations = data['designations'] as List?;
                      designationMasterId = (designations != null && designations.isNotEmpty) ? designations : null;

                      // divisions — List<int?>
                      final divisions = data['divisions'] as List?;
                      divisionMasterId = (divisions != null && divisions.isNotEmpty) ? divisions : null;

                      // working areas — List<int?>
                      final workingAreas = data['workingAreas'] as List?;
                      workingAreaId = (workingAreas != null && workingAreas.isNotEmpty) ? workingAreas : null;

                      // single-value fields
                      projectId = data['projectID'];
                      skillCategoryId = data['skillCategory'];
                      salaryType = data['salaryType'];

                      // employment types — List<int>
                      final empTypes = data['employmentTypes'] as List?;
                      employmentType = (empTypes != null && empTypes.isNotEmpty) ? empTypes : null;

                      _page = 1;
                      totalCount = 0;
                      if (data['startdate'] != null && data['startdate'] != '') {
                        startDate = data['startdate'];
                        startDateCtrl.text =
                            DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                      }
                      if (data['enddate'] != null && data['enddate'] != '') {
                        endDate = data['enddate'];
                        endDateCtrl.text =
                            DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                      }
                      _loadData();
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

  Future<void> downloadAndSaveExcel(bool isDownload) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}employeeshift/v1/getEmployeeShiftReport";

      Map req = {
        "page": "",
        "limit": "",
        "fromDate": startDate,
        "toDate": endDate,
        "company": _selectedCompany,
        "branch": branchMasterId ?? "",
        "department": departmentMasterId ?? "",
        "designation": designationMasterId ?? "",
        "division": divisionMasterId ?? "",
        "workingArea": workingAreaId ?? "",
        "workingLocation": workingLocationId ?? "",
        "projectID": projectId ?? "",
        "skillCategory": skillCategoryId ?? "",
        "salarytype": salaryType ?? "",
        "employmentType": employmentType ?? "",
        "user": userIds,
        "exportData": true,
      };
      await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
        String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
        final directory = await getTemporaryDirectory();
        final filePath = "${directory.path}/EmployeeShiftReport_$timestamp.xlsx";
        final file = File(filePath);
        try {
          await file.writeAsBytes(resp.bodyBytes!);
          if (isDownload) {
            OpenFile.open(file.path);
          } else {
            Share.shareXFiles([XFile(filePath)], text: 'Employee Shift Report');
          }
        } catch (e) {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Error saving or opening file'),
                duration: Duration(seconds: 1),
              ),
            );
          }
        }
        if (mounted)
          setState(() {
            _loading = false;
          });
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast("Error : ${e.toString()}");
        }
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
            value,
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          )),
        ],
      ),
    );
  }
}
