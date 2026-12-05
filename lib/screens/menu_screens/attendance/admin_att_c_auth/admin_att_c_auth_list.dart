import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/common_filter/common_filter_with_date_and_auth.dart';
import 'package:hrms/custom_widgets/user_info/user_info_card.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/screens/home_screen.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/image_constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../custom_widgets/misc/empty_widget.dart';
import '../../../../../main.dart';
import 'dart:convert';
import '../../../../../network/network.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'models/admin_ac_auth_list.dart';
import 'models/admin_ac_auth_approve_reject_model.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'admin_att_c_auth_detail.dart';

class AdminAttCAuthListScreen extends StatefulWidget {
  final bool fromNotification;

  const AdminAttCAuthListScreen({
    super.key,
    this.fromNotification = false,
  });

  @override
  State<AdminAttCAuthListScreen> createState() => _AdminAttCAuthListScreenState();
}

class _AdminAttCAuthListScreenState extends State<AdminAttCAuthListScreen> {
  bool _loading = true;
  List<Data> dataList = [];
  int _page = 1;
  int totalCount = 0;
  List<int?> userIds = [];
  var scrollController = ScrollController();
  var startDate = "", endDate = "";
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  int? reqStatus;
  String? _selectedCompany;
  final Set<int> _selectedIds = <int>{};

  bool get isAllSelected =>
      dataList.isNotEmpty &&
      dataList.every((e) =>
          e.attendanceCorrectionRequestId != null &&
          _selectedIds.contains(e.attendanceCorrectionRequestId));

  void _toggleSelectAll() {
    setState(() {
      if (isAllSelected) {
        _selectedIds.clear();
      } else {
        for (var item in dataList) {
          if (item.attendanceCorrectionRequestId != null) {
            _selectedIds.add(item.attendanceCorrectionRequestId!);
          }
        }
      }
    });
  }

  @override
  void dispose() {
    scrollController.removeListener(pagination);
    scrollController.dispose();
    startDateCtrl.dispose();
    endDateCtrl.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    setState(() {
      _loading = true;
    });
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      _selectedCompany = prefs.getInt("companyId").toString();
      scrollController.addListener(pagination);
      await _loadData();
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
        _loadData();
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
      String url = '${AppColors.baseURL}attendanceCorrectionAuthorization/v1/getAllAttendanceAuthorizationRequestAdmin';
      Map req = {
        "page": _page,
        "limit": 10,
        "startdate": startDate,
        "enddate": endDate,
        "authorizationstatus": reqStatus ?? "",
        "userMasterID": userIds,
        "companyMasterID": _selectedCompany,
      };

      await Network.postRequest<AdminAttendanceCorrectionAuthListModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => AdminAttendanceCorrectionAuthListModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (_page == 1) {
            dataList.clear();
            _selectedIds.clear();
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
        setState(() {
          _loading = false;
        });
        customToast(AppColors.baseError);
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
    return WillPopScope(
      onWillPop: widget.fromNotification
          ? () async {
              Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HomeScreen(navIndex: 0),
                  ),
                  (route) => false);
              return true;
            }
          : null,
      child: Scaffold(
        appBar: AppBar(
          leading: widget.fromNotification
              ? IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new),
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const HomeScreen(navIndex: 0),
                        ),
                        (route) => false);
                  },
                )
              : null,
          title: Text(
            "Admin Attendance Correction Authorization",
            style: setAppBarStyle(context),
          ),
          centerTitle: true,
          leadingWidth: MediaQuery.of(context).size.width * 0.10,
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
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
                            content: const CommonFilterWithDateAndAuth(),
                          ));
                  if (data != null) {
                    userIds = (data['user'] as List).cast<int?>();
                    _selectedCompany = data['company'];
                    reqStatus = data['status'];
                    if (data['startdate'] != null && data['startdate'] != '') {
                      startDate = data['startdate'];
                      startDateCtrl.text =
                          DateFormat("dd-MM-yyyy").format(DateTime.parse(startDate.toString()).toLocal());
                    }
                    if (data['enddate'] != null && data['enddate'] != '') {
                      endDate = data['enddate'];
                      endDateCtrl.text = DateFormat("dd-MM-yyyy").format(DateTime.parse(endDate.toString()).toLocal());
                    }

                    _selectedIds.clear();
                    _page = 1;
                    totalCount = 0;
                    setState(() {
                      _loading = true;
                      _loadData();
                    });
                  }
                } else {
                  customToast(AppColors.connectError);
                }
              },
            )
          ],
        ),
        body: Stack(
          children: [
            Visibility(
              visible: !_loading || dataList.isNotEmpty,
              child: dataList.isNotEmpty
                  ? Column(
                      children: [
                        startDateCtrl.text == "" || endDateCtrl.text == "" ? Container() : filterCard(),
                        selectAllBar(),
                        Expanded(
                          child: ListView.builder(
                            shrinkWrap: true,
                            controller: scrollController,
                            itemCount: dataList.length,
                            scrollDirection: Axis.vertical,
                            itemBuilder: (BuildContext context, int index) {
                              return Column(
                                children: [
                                  countWidget(index, totalCount, context),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                    child: acWidget(index),
                                  ),
                                  paddingWidget(index, totalCount)
                                ],
                              );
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
        bottomNavigationBar: _selectedIds.isEmpty
            ? null
            : SafeArea(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Theme.of(context).scaffoldBackgroundColor,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        offset: const Offset(0, -3),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF64D43),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 1,
                          ),
                          onPressed: () {
                            _showApproveRejectRemarkDialog(isApprove: false);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.close, size: 18, color: Colors.white),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  "Reject All (${_selectedIds.length})",
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF4FA365),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            elevation: 1,
                          ),
                          onPressed: () {
                            _showApproveRejectRemarkDialog(isApprove: true);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.check, size: 18, color: Colors.white),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  "Approve All (${_selectedIds.length})",
                                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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

  String getStatus(int? status) {
    if (status == 0) {
      return "Pending";
    } else if (status == 1) {
      return "Pending";
    } else if (status == 2) {
      return "Pending";
    } else if (status == 3) {
      return "Accepted";
    } else {
      return "Rejected";
    }
  }

  Widget headerItem(height, width, Data data) {
    int? authStatus = data.authorizationStatus;
    String statusStr = getStatus(authStatus);
    final isSelected = data.attendanceCorrectionRequestId != null &&
        _selectedIds.contains(data.attendanceCorrectionRequestId);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        InkWell(
          onTap: data.attendanceCorrectionRequestId == null
              ? null
              : () {
                  setState(() {
                    if (isSelected) {
                      _selectedIds.remove(data.attendanceCorrectionRequestId);
                    } else {
                      _selectedIds.add(data.attendanceCorrectionRequestId!);
                    }
                  });
                },
          borderRadius: BorderRadius.circular(4),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: isSelected,
                  activeColor: AppColors.primaryColor,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                  onChanged: data.attendanceCorrectionRequestId == null
                      ? null
                      : (bool? val) {
                          setState(() {
                            if (val == true) {
                              _selectedIds.add(data.attendanceCorrectionRequestId!);
                            } else {
                              _selectedIds.remove(data.attendanceCorrectionRequestId);
                            }
                          });
                        },
                ),
              ),
              const SizedBox(width: 4),
              Text(
                "Select",
                style: setSubTitleStyle(context).copyWith(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  color: isSelected ? AppColors.primaryColor : null,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5.0),
              color: statusStr == "Rejected"
                  ? const Color(0xFFFFC3BF)
                  : statusStr == "Approved"
                      ? const Color(0xFFDBF9E8)
                      : const Color(0xFFFFE5B7),
              border: Border.all(
                color: statusStr == "Rejected"
                    ? const Color(0xFFF64D43)
                    : statusStr == "Approved"
                        ? const Color(0xFF4FA365)
                        : const Color(0xFFFCB63B),
              )),
          child: Text(
            statusStr,
            style: setLeaveApplicationTextStyle(
              context,
              statusStr == "Rejected"
                  ? const Color(0xFFF64D43)
                  : statusStr == "Approved"
                      ? const Color(0xFF4FA365)
                      : const Color(0xFFFCB63B),
            ),
          ),
        ),
      ],
    );
  }

  Widget acWidget(int index) {
    Data data = dataList[index];
    return Container(
      decoration: primaryDecoration(),
      padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
      child: Padding(
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.015,
          right: MediaQuery.of(context).size.width * 0.015,
          top: MediaQuery.of(context).size.height * 0.015,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            headerItem(MediaQuery.of(context).size.height, MediaQuery.of(context).size.width, data),
            EmployeeCard(
              profilePicUrl: data.employee?.photo,
              width: MediaQuery.of(context).size.width,
              displayName: data.employee?.displayName ?? '',
              userMasterID: data.userMasterID,
              code: getEmployeeCode(data.employee),
              branch: getEmployeeBranch(data.employee),
              designation: getEmployeeDesignation(data.employee),
              department: getEmployeeDepartment(data.employee),
              context: context,
              number: data.employee?.userNumber ?? '',
            ),
            _getField(icDate, 'Applied On :', formatIndianDateAndTime(data.createdAt)),
            _getField(icDate, 'Attendance Date :', convertYYYYToDD(data.attendanceDate)),
            _getField(icDescription, 'Remark :', data.remark ?? ""),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(shape: StadiumBorder()),
                  onPressed: () async {
                    var result = await checkConnectivity();
                    if (result) {
                      var reLoadPage = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AdminAttCAuthDetailScreen(
                            id: data.attendanceCorrectionRequestId!,
                            createdAt: data.createdAt ?? '',
                            userId: data.userMasterID.toString(),
                            attendanceDate: data.attendanceDate ?? '',
                            photo: data.employee?.photo,
                            overallStatus: data.authorizationStatus,
                          ),
                        ),
                      );

                      if (reLoadPage != null) {
                        setState(() {
                          _selectedIds.clear();
                          _page = 1;
                          totalCount = 0;
                          _loading = true;
                        });
                        _loadData();
                      }
                    } else {
                      customToast(AppColors.connectError);
                    }
                  },
                  child: Text(
                    "Show Data",
                    style: setButtonTextStyle(context),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10)
          ],
        ),
      ),
    );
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
              "$title",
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
  Widget selectAllBar() {
    if (dataList.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.02,
        vertical: 4,
      ),
      child: Container(
        decoration: primaryDecoration(),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        child: Row(
          children: [
            Checkbox(
              value: isAllSelected,
              activeColor: AppColors.primaryColor,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              onChanged: (bool? val) {
                _toggleSelectAll();
              },
            ),
            const SizedBox(width: 4),
            Flexible(
              child: InkWell(
                onTap: _toggleSelectAll,
                child: Text(
                  _selectedIds.isEmpty
                      ? "Select All"
                      : "Select All (${_selectedIds.length}/${dataList.length} selected)",
                  style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w600),
                ),
              ),
            ),
            if (_selectedIds.isNotEmpty) ...[
              const Spacer(),
              TextButton(
                onPressed: () {
                  setState(() {
                    _selectedIds.clear();
                  });
                },
                child: Text(
                  "Clear",
                  style: TextStyle(
                    color: Colors.red.shade600,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
            ],
          ],
        ),
      ),
    );
  }

  void _showApproveRejectRemarkDialog({required bool isApprove}) {
    final formKey = GlobalKey<FormState>();
    final remarkCtrl = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15.0)),
          ),
          insetPadding: setPaddingStyle(context),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  isApprove
                      ? "Approve All Attendance Correction Request"
                      : "Reject All Attendance Correction Request",
                  style: setFilterTextStyle(context),
                ),
              ),
              setCloseIconStyle(dialogContext),
            ],
          ),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    isApprove
                        ? "Are you sure you want to approve all selected requests?"
                        : "Are you sure you want to reject all selected requests?",
                    style: setTitleStyle(context),
                  ),
                  const SizedBox(height: 15),
                  KFormField(
                    controller: remarkCtrl,
                    minLines: 2,
                    maxLines: 4,
                    label: isApprove ? 'Remark' : 'Remark *',
                    validator: (value) {
                      if (!isApprove && (value == null || value.trim().isEmpty)) {
                        return "Remark is required for rejection";
                      }
                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () {
                Navigator.of(dialogContext).pop();
                remarkCtrl.clear();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  final remark = remarkCtrl.text.trim();
                  Navigator.of(dialogContext).pop();
                  _submitBulkApproveReject(isApprove: isApprove, remark: remark);
                }
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _submitBulkApproveReject({
    required bool isApprove,
    required String remark,
  }) async {
    var isConnected = await checkConnectivity();
    if (!isConnected) {
      if (mounted) {
        connectionToast(context);
      }
      return;
    }

    setState(() {
      _loading = true;
    });

    String url =
        "${AppColors.baseURL}attendanceCorrectionAuthorization/v1/approveRejectAdminAttendanceAuthorization";
    AdminAcAuthApproveRejectRequest req = AdminAcAuthApproveRejectRequest(
      attendanceCorrectionRequestId: _selectedIds.toList(),
      authstatus: isApprove ? 1 : 0,
      rejectionRemarks: remark,
    );

    try {
      final resp = await Network.postRequest<AdminAcAuthApproveRejectResponse>(
        url: url,
        body: jsonEncode(req.toJson()),
        fromJson: (json) => AdminAcAuthApproveRejectResponse.fromJson(json),
      );

      setState(() {
        _loading = false;
      });

      if (resp.status == sessionTimeout) {
        if (mounted) {
          SessionExpireAlert().show(context);
        }
        return;
      }

      if (resp.totalRequests != null && resp.totalRequests! > 0) {
        _selectedIds.clear();
        if (mounted) {
          await _showAuthorizationResultDialog(resp);
        }
        _page = 1;
        totalCount = 0;
        await _loadData();
      } else if (resp.status == 200) {
        if (resp.message != null && resp.message!.isNotEmpty) {
          customToast(resp.message!);
        }
        _selectedIds.clear();
        _page = 1;
        totalCount = 0;
        await _loadData();
      } else {
        if (resp.message != null && resp.message!.isNotEmpty) {
          customToast(resp.message!);
        } else {
          customToast(AppColors.baseError);
        }
      }
    } catch (e) {
      setState(() {
        _loading = false;
      });
      customToast(AppColors.baseError);
    }
  }

  Future<void> _showAuthorizationResultDialog(AdminAcAuthApproveRejectResponse resp) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15.0)),
          ),
          insetPadding: setPaddingStyle(context),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  "Attendance Correction Authorization",
                  style: setFilterTextStyle(context),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(dialogContext),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "You authorized a total of ${resp.totalRequests ?? 0} requests.",
                    style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDBF9E8),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFF4FA365)),
                          ),
                          child: Column(
                            children: [
                              Text(
                                "${resp.authorizedCount ?? 0}",
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF4FA365),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Requests Authorized",
                                textAlign: TextAlign.center,
                                style: setLeaveApplicationTextStyle(context, const Color(0xFF4FA365))
                                    .copyWith(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                          decoration: BoxDecoration(
                            color: (resp.skippedCount ?? 0) > 0 ? const Color(0xFFFFE5B7) : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: (resp.skippedCount ?? 0) > 0 ? const Color(0xFFFCB63B) : Colors.grey.shade300,
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                "${resp.skippedCount ?? 0}",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: (resp.skippedCount ?? 0) > 0 ? const Color(0xFFFCB63B) : Colors.grey.shade700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Requests Skipped",
                                textAlign: TextAlign.center,
                                style: setLeaveApplicationTextStyle(
                                  context,
                                  (resp.skippedCount ?? 0) > 0 ? const Color(0xFFFCB63B) : Colors.grey.shade700,
                                ).copyWith(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  if ((resp.skippedCount ?? 0) > 0) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E1),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFFFE082)),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.info_outline, size: 18, color: Color(0xFFF57F17)),
                          const SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              "Invalid requests were skipped. Successfully authorized requests have been processed.",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.brown.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  if (resp.message != null && resp.message!.isNotEmpty && (resp.skippedCount ?? 0) == 0) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDBF9E8),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFF4FA365)),
                      ),
                      child: Text(
                        resp.message!,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF2E7D32),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                  if (resp.skippedUser != null && resp.skippedUser!.isNotEmpty) ...[
                    const SizedBox(height: 16),
                    Text(
                      "Skipped Requests",
                      style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Table(
                      border: TableBorder.all(color: Colors.grey.shade300, width: 1),
                      columnWidths: const {
                        0: FlexColumnWidth(2.5),
                        1: FlexColumnWidth(3.5),
                        2: FlexColumnWidth(1.2),
                      },
                      children: [
                        TableRow(
                          decoration: BoxDecoration(color: Colors.grey.shade100),
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Text(
                                "Employee",
                                style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Text(
                                "Reason",
                                style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(6.0),
                              child: Text(
                                "Requests",
                                textAlign: TextAlign.center,
                                style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                        ...resp.skippedUser!.map(
                          (user) => TableRow(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: Text(
                                  user.name ?? "-",
                                  style: setSubTitleStyle(context).copyWith(fontSize: 12),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: Text(
                                  user.reason ?? "-",
                                  style: setSubTitleStyle(context).copyWith(fontSize: 12),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(6.0),
                                child: Text(
                                  "${user.count ?? 1}",
                                  textAlign: TextAlign.center,
                                  style: setSubTitleStyle(context).copyWith(fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }
}
