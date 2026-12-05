import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../provider/permission/field_visibility_provider.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../main.dart';
import '../../../../../models/leave_authData_show_model.dart' as ta;
import '../../../../../network/network.dart';
import 'models/admin_leave_model.dart' as al;
import 'package:dropdown_search/dropdown_search.dart';
import 'package:hrms/custom_widgets/misc/no_internet_view.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/models/menu/attendance/get_optional_leave_model.dart' as oe;
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../models/leave_date_get_model.dart' as te;
import '../view_image_screen.dart';

class ViewAdminLeaveScreen extends StatefulWidget {
  final al.Data leaveData;
  final String referenceId;

  const ViewAdminLeaveScreen({
    Key? key,
    required this.referenceId,
    required this.leaveData,
  }) : super(key: key);

  @override
  State<ViewAdminLeaveScreen> createState() => _ViewAdminLeaveScreenState();
}

class _ViewAdminLeaveScreenState extends State<ViewAdminLeaveScreen> with ConnectivityMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = true;
  List<ta.Data> dataList = [];
  List<oe.Data> optionalLeaveList = [];
  List<LeaveAuthModel> leaveList = [];
  List<LeaveAuthModel> sandwichLeaveList = [];
  List<te.Leavebalance> leaveBalance = [];
  List<LeaveAuthModel> leaveTypesList = [];
  bool attachmentLoading = false;
  String? userCompanyMasterId;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _getOptionalLeaveDates();
      await _loadData();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    await _getOptionalLeaveDates();
    await _loadData();
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String userId = prefs.getString('userid')!;
      String url = AppColors.baseURL + leaveDataShow + widget.referenceId;
      await Network().getleavAuthdatashow(url).then((response) async {
        if (response.status == 200) {
          dataList.clear();
          response.data!.forEach((element) {
            dataList.add(element);
          });
        } else if (response.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        }
        await _loadUserDetails();
        await _leaveName();
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          showToast("Not able to Leave Auth Data list");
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

  _getOptionalLeaveDates() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL +
          'userleave/v1/getOptionalLeaveByUserId?userMasterID=${widget.leaveData.userMaster?.userMasterID}';
      await Network().getOptionalLeave(url).then((response) {
        if (response.status == 200) {
          optionalLeaveList.clear();
          response.data!.forEach((element) {
            optionalLeaveList.add(element);
          });
        } else if (response.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          showToast("Not able to Leave Data");
        }
      });
    } else {
      connectionToast(context);
    }
  }

  LeaveAuthModel? optional;
  _leaveName() async {
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}$leaveTypesByUserDropdownUrl";

      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt('companyId');
      Map req = {
        "companyMasterID": userCompanyMasterId ?? companyId,
        "userMasterID": widget.leaveData.userMaster?.userMasterID,
      };

      await Network().getLeaveType(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          leaveTypesList.clear();
          resp.data?.forEach((element) {
            leaveTypesList.add(LeaveAuthModel(
              leaveName: element.leavename,
              leaveTranId: element.leavetran,
              leaveId: element.leaveid,
            ));
            if (element.leaveid.toString() == '24') {
              optional = LeaveAuthModel(
                leaveName: element.leavename,
                leaveTranId: element.leavetran,
                leaveId: element.leaveid,
              );
            }
          });

          _leaveGetAllData();
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          showToast(e.toString());
        }
      });
    } else {
      connectionToast(context);
    }
  }

  Future<void> _loadUserDetails() async {
    try {
      String url = "${AppColors.baseURL}companycontact/v1/getbyid/${widget.leaveData.userMaster?.userMasterID}";

      final resp = await Network().getProfileData(url);

      if (resp.status == 200) {
        userCompanyMasterId = resp.data?.companyMasterId;
      }
    } catch (e) {
      debugPrint(e.toString());
      setState(() {
        _loading = false;
      });
    }
  }

  //
  bool checkIfOptional(String date) {
    for (var o in optionalLeaveList) {
      if (o.date.toString() == date) {
        return true;
      }
    }
    return false;
  }

  ta.Data? getLatestData(List<ta.Data> dataList) {
    if (dataList.isEmpty) return null;

    // filter where approvedLeaveAuthorizations is not empty
    var filtered = dataList
        .where((d) => d.approvedLeaveAuthorizations != null && d.approvedLeaveAuthorizations!.isNotEmpty)
        .toList();

    if (filtered.isEmpty) return null; // nothing matched

    return filtered.reduce((a, b) {
      DateTime dateA = DateTime.parse(a.updatedAt ?? a.createdAt ?? "1970-01-01T00:00:00Z");
      DateTime dateB = DateTime.parse(b.updatedAt ?? b.createdAt ?? "1970-01-01T00:00:00Z");
      return dateA.isAfter(dateB) ? a : b;
    });
  }

  Map<String, List<LeaveAuthModel>> groupByDate(List<LeaveAuthModel> leaves) {
    final Map<String, List<LeaveAuthModel>> grouped = {};
    for (var leave in leaves) {
      grouped.putIfAbsent(leave.date!, () => []);
      grouped[leave.date]!.add(leave);
    }
    return grouped;
  }

  _leaveGetAllData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "leaveauthorizationRequest/v1/leavedetails/${widget.referenceId}";

      await Network().getLeaveDate(url).then((response) {
        if (response.status == 200) {
          leaveList.clear();
          sandwichLeaveList.clear();
          leaveBalance.clear();
          bool allowLeaveTypeChange = response.leavedata?.hrLeaveType?.leaveTypeChange ?? true;
          ta.Data? latestAuth = getLatestData(dataList);

          if (latestAuth?.approvedLeaveAuthorizations != null && latestAuth!.approvedLeaveAuthorizations!.isNotEmpty) {
            response.finaldate?.forEach((dates) {
              latestAuth.approvedLeaveAuthorizations?.forEach(
                (element) {
                  if (dates == element.date) {
                    for (var head in leaveTypesList) {
                      if (head.leaveTranId.toString() == element.leaveTranId.toString()) {
                        print("current - ${element.leaveName} - ${element.leaveTypeChange}");
                        leaveList.add(LeaveAuthModel(
                            date: dates,
                            days: element.days != null ? element.days! * 1.0 : 1.0,
                            leaveTranId: head.leaveTranId,
                            leaveId: head.leaveId,
                            leaveName: head.leaveName,
                            canEdit: element.leaveTypeChange ?? true));
                        break;
                      }
                    }
                  }
                },
              );
            });
          } else {
            double leaveDays = double.tryParse(dataList.first.userLeave?.leaveDays.toString() ?? "1.0") ?? 1.0;
            response.finaldate?.forEach((element) {
              for (var head in leaveTypesList) {
                if (head.leaveTranId.toString() == dataList.first.userLeave!.leaveTranId!.toString()) {
                  leaveList.add(LeaveAuthModel(
                      date: element,
                      days: leaveDays > 0.5 ? 1.0 : 0.5,
                      leaveTranId: head.leaveTranId,
                      leaveId: head.leaveId,
                      leaveName: head.leaveName,
                      canEdit: !allowLeaveTypeChange ? false : true));
                  break;
                }
              }
            });
          }

          // sandwich leave
          if (latestAuth?.approvedLeaveAuthorizations != null && latestAuth!.approvedLeaveAuthorizations!.isNotEmpty) {
            response.sandwichdate?.forEach((dates) {
              latestAuth.approvedLeaveAuthorizations?.forEach(
                (element) {
                  if (dates == element.date) {
                    for (var head in leaveTypesList) {
                      if (head.leaveTranId.toString() == element.leaveTranId.toString()) {
                        print("sandwitch - ${element.leaveName} - ${element.leaveTypeChange}");

                        sandwichLeaveList.add(LeaveAuthModel(
                            date: dates,
                            days: element.days != null ? element.days! * 1.0 : 1.0,
                            leaveTranId: head.leaveTranId,
                            leaveId: head.leaveId,
                            leaveName: head.leaveName,
                            canEdit: element.leaveTypeChange ?? true));
                        break;
                      }
                    }
                  }
                },
              );
            });
          } else {
            double leaveDays = double.tryParse(dataList.first.userLeave?.leaveDays.toString() ?? "1.0") ?? 1.0;
            response.sandwichdate?.forEach((element) {
              for (var head in leaveTypesList) {
                if (head.leaveTranId.toString() == dataList.first.userLeave!.leaveTranId!.toString()) {
                  sandwichLeaveList.add(LeaveAuthModel(
                      date: element,
                      days: leaveDays > 0.5 ? 1.0 : 0.5,
                      leaveTranId: head.leaveTranId,
                      leaveId: head.leaveId,
                      leaveName: head.leaveName,
                      canEdit: !allowLeaveTypeChange ? false : true));
                  break;
                }
              }
            });
          }
          response.leavebalance!.forEach((element) {
            leaveBalance.add(element);
          });
          setState(() {});
        } else if (response.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          showToast("Not able to fetch leave date Data list");
        }
      });
    } else {
      connectionToast(context);
    }
  }

  showToast(String e) {
    if (e.contains('ClientException') || e.contains('setState') || e.trim().isEmpty) {
      return;
    }
    customToast(e);
  }

  getLeaveRequestAccept() async {
    String url = AppColors.baseURL + 'leaveauthorizationRequest/v1/acceptRejectLeaveAdmin';

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("userid");

    int flag = 0, i;
    for (i = 0; i < leaveList.length; i++) {
      if (leaveList[i].leaveTranId == null) {
        leaveList[i].validationMessage = "Select Leave Type*";
        flag = 1;
      } else {
        leaveList[i].validationMessage = "";
      }
    }

    for (i = 0; i < sandwichLeaveList.length; i++) {
      if (sandwichLeaveList[i].leaveTranId == null) {
        sandwichLeaveList[i].validationMessage = "Select Leave Type*";
        flag = 1;
      } else {
        sandwichLeaveList[i].validationMessage = "";
      }
    }

    if (flag == 1) {
      setState(() {
        _loading = false;
      });
    } else {
      setState(() {
        _loading = true;
      });

      // build payload
      List<Map<String, dynamic>> lt = [];
      lt.addAll(_buildLeaveRequestPayload(
          leaveList, false, userId, widget.referenceId, widget.leaveData.userMaster!.userMasterID.toString()));
      lt.addAll(_buildLeaveRequestPayload(
          sandwichLeaveList, true, userId, widget.referenceId, widget.leaveData.userMaster!.userMasterID.toString()));

      Map req = {
        "UserLeaveApplicationID": widget.referenceId,
        "authstatus": '1',
        "authorizerRemark": null,
        "leavetransaction": lt,
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          setState(() {
            _loading = false;
          });

          customToast(resp.message.toString());
          Navigator.pop(context, true);
        } else if (resp.status == sessionTimeout) {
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
          showToast(e.toString());
        }
      });
    }
  }

  /// helper method to group and merge leave objects by date
  List<Map<String, dynamic>> _buildLeaveRequestPayload(
      List<LeaveAuthModel> leaves, bool isSandwich, String? userId, String referenceId, String userMasterId) {
    // Group by date
    Map<String, List<LeaveAuthModel>> grouped = {};
    for (var leave in leaves) {
      if (leave.date == null) continue;
      grouped.putIfAbsent(leave.date!, () => []);
      grouped[leave.date]!.add(leave);
    }

    List<Map<String, dynamic>> payload = [];

    grouped.forEach((date, leaveGroup) {
      Map<String, dynamic> obj = {
        "date": date,
        "LeaveTranId": leaveGroup.isNotEmpty ? leaveGroup[0].leaveTranId : null,
        "leaveID": leaveGroup.isNotEmpty ? leaveGroup[0].leaveId : null,
        "days": leaveGroup.isNotEmpty ? leaveGroup[0].days : 0,
        "LeaveTranId1": leaveGroup.length > 1 ? leaveGroup[1].leaveTranId : null,
        "leaveID1": leaveGroup.length > 1
            ? leaveGroup[1].leaveId
            : leaveGroup.isNotEmpty
                ? leaveGroup[0].leaveId
                : null,
        "days1": leaveGroup.length > 1 ? leaveGroup[1].days : 0,
        "issandwichleave": isSandwich ? 1 : 0,
        "ReferenceID": referenceId,
        "userMasterID": userMasterId,
        "createBy": userId,
        "createByip": "",
      };
      payload.add(obj);
    });

    return payload;
  }

  getLeaveAuthReject(BuildContext dcontext) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      Navigator.pop(dcontext);
      String url = AppColors.baseURL + 'leaveauthorizationRequest/v1/acceptRejectLeaveAdmin';

      Map req = {
        "UserLeaveApplicationID": widget.referenceId,
        // "ReferenceID": widget.referenceId,
        "authstatus": '0',
        "authorizerRemark": rejectCtrl.text,
        "leavetransaction": [],
      };
      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          rejectCtrl.clear();
          customToast(resp.message.toString());
          Navigator.pop(context, true);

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
        if (mounted)
          setState(() {
            _loading = false;
          });
        showToast(e.toString());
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
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Stack(
          children: [
            Visibility(
                visible: !_loading,
                child: wasOffline && dataList.isEmpty
                    ? const NoInternetView()
                    : dataList.isNotEmpty
                        ? SingleChildScrollView(
                            physics: const ScrollPhysics(),
                            child: Column(
                              children: [
                                leaveShowData(profileFields),
                                LeaveCard(),
                                leaveAuthStatus(),
                                leaveType(),
                              ],
                            ),
                          )
                        : Center(child: Container(child: loadingProgressbar()))),
            Visibility(
                visible: _loading,
                child: const Center(
                  child: CircularProgressIndicator(),
                ))
          ],
        ),
      ),
      bottomNavigationBar: _showBottomBar
          ? Container(
              height: MediaQuery.of(context).size.height > 1000
                  ? MediaQuery.of(context).size.height * 0.12
                  : MediaQuery.of(context).size.height * 0.10,
              width: double.infinity,
              color: Colors.transparent,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.05,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: <Widget>[
                    ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(backgroundColor: AppColors.approveBtnColor, shape: StadiumBorder()),
                      onPressed: _loading
                          ? null
                          : () async {
                              if (_formKey.currentState!.validate()) {
                                setState(() {
                                  _loading = true;
                                });
                                var result = await checkConnectivity();
                                if (result) {
                                  if (leaveList.isEmpty && sandwichLeaveList.isEmpty) {
                                    customToast("You cannot approve or reject this leave");
                                    setState(() {
                                      _loading = false;
                                    });
                                  } else {
                                    getLeaveRequestAccept();
                                  }
                                } else {
                                  setState(() {
                                    _loading = false;
                                  });
                                  connectionToast(context);
                                }
                              }
                            },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                        child: Text(
                          "Approve",
                          style: setButtonTextStyle(context),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    ElevatedButton(
                      style:
                          ElevatedButton.styleFrom(backgroundColor: AppColors.rejectBtnColor, shape: StadiumBorder()),
                      onPressed: _loading
                          ? null
                          : () async {
                              _rejectDialog(context);
                            },
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(10, 8, 10, 8),
                        child: Text(
                          "Reject",
                          style: setButtonTextStyle(context),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          : null,
    );
  }

  bool get _showBottomBar {
    final status = getAuthStatus(widget.leaveData.authorizationStatus);
    return !_loading && status == "Pending";
  }

// leave show data
  Widget leaveShowData(ProfileFieldsProvider profileFields) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.015,
      ),
      child: Container(
        padding: EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
        decoration: primaryDecoration(),
        child: Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.015,
            right: MediaQuery.of(context).size.width * 0.015,
            top: MediaQuery.of(context).size.height * 0.015,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),
              Row(
                children: [
                  Text(
                    "Applied On : ",
                    style: setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  Row(
                    children: [
                      Text(
                        "${formatIndianDateAndTime(dataList.first.userLeave?.createdAt)}",
                        style: setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Divider(
                color: Colors.grey.shade400,
                thickness: 1.5,
              ),
              const SizedBox(height: 3),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Employee Name : ",
                    style: setTitleStyle(context),
                  ),
                  Flexible(
                    child: Text(
                      "${widget.leaveData.userMaster?.displayName ?? ''}",
                      style: setTitleStyle(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Employee Code : ",
                    style: setTitleStyle(context),
                  ),
                  Flexible(
                    child: Text(
                      getEmployeeWithBracesCode(widget.leaveData.userMaster),
                      style: setTitleStyle(context),
                    ),
                  ),
                ],
              ),
              if (profileFields.shouldShow(ProfileFieldKeys.branch))
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Branch : ",
                        style: setTitleStyle(context),
                      ),
                      Flexible(
                        child: Text(
                          getEmployeeBranch(widget.leaveData.userMaster),
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              if (profileFields.shouldShow(ProfileFieldKeys.department))
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Department : ",
                        style: setTitleStyle(context),
                      ),
                      Flexible(
                        child: Text(
                          getEmployeeDepartment(widget.leaveData.userMaster),
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              if (profileFields.shouldShow(ProfileFieldKeys.designation))
                Padding(
                  padding: const EdgeInsets.only(top: 3.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Designation : ",
                        style: setTitleStyle(context),
                      ),
                      Flexible(
                        child: Text(
                          getEmployeeDesignation(widget.leaveData.userMaster),
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ),
                ),
              if (getEmployeeDivision(widget.leaveData.userMaster).trim().isNotEmpty) const SizedBox(height: 3),
              if (getEmployeeDivision(widget.leaveData.userMaster).trim().isNotEmpty)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Division : ",
                      style: setTitleStyle(context),
                    ),
                    Flexible(
                      child: Text(
                        getEmployeeDivision(widget.leaveData.userMaster),
                        style: setTitleStyle(context),
                      ),
                    ),
                  ],
                ),
              if (getEmployeeWorkingArea(widget.leaveData.userMaster).trim().isNotEmpty) const SizedBox(height: 3),
              if (getEmployeeWorkingArea(widget.leaveData.userMaster).trim().isNotEmpty)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Working Area : ",
                      style: setTitleStyle(context),
                    ),
                    Flexible(
                      child: Text(
                        getEmployeeWorkingArea(widget.leaveData.userMaster),
                        style: setTitleStyle(context),
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 3),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Applied Leave : ",
                    style: setTitleStyle(context),
                  ),
                  Flexible(
                    child: Text(
                      "${dataList.first.userLeave?.hrLeaveType?.leaveMaster?.leaveName ?? ''}",
                      style: setTitleStyle(context),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 3),
              Text(
                "Leave Reason : ${dataList.first.userLeave?.remark ?? ''}",
                style: setTitleStyle(context),
              ),
              const SizedBox(height: 3),
              if (widget.leaveData.attachment != '')
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Attachment : ",
                      style: setTitleStyle(context),
                    ),
                    GestureDetector(
                        onTap: attachmentLoading
                            ? null
                            : () async {
                                setState(() {
                                  attachmentLoading = true;
                                });
                                var file = await PDFApi.loadNetwork(
                                    "${AppColors.baseURL}uploads/employee-leave-attachment/${widget.leaveData.attachment}");
                                attachmentLoading = false;
                                Navigator.of(context)
                                    .push(
                                      MaterialPageRoute(
                                        builder: (context) => ViewImageScreen(
                                          file: file,
                                          doc: widget.leaveData.attachment,
                                          title: widget.leaveData.attachment,
                                        ),
                                      ),
                                    )
                                    .then((value) => setState(() {
                                          attachmentLoading = false;
                                        }));
                              },
                        child: Skeletonizer(
                          effect: ShimmerEffect(),
                          enabled: attachmentLoading,
                          child: Row(
                            children: [
                              Text("View Attachment",
                                  style: setTitleStyle(context).copyWith(
                                    color: AppColors.primaryColor,
                                  )),
                              SizedBox(
                                width: 4,
                              ),
                              Icon(
                                Icons.photo,
                                color: AppColors.primaryBtnColor,
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              if (widget.leaveData.attachment != '') const SizedBox(height: 3),
              Divider(
                color: Colors.grey.shade400,
                thickness: 1.5,
              ),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "From Date",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${convertYYYYToDD(dataList.first.userLeave?.fromDate)}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                    VerticalDivider(
                      thickness: 1.5,
                      color: Colors.grey.shade400,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "To Date",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${convertYYYYToDD(dataList.first.userLeave?.toDate)}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                thickness: 1.5,
                color: Colors.grey.shade400,
              ),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Day Type",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${dataList.first.userLeave?.dayType}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                    VerticalDivider(
                      thickness: 1.5,
                      color: Colors.grey.shade400,
                    ),
                    Expanded(
                      child: Column(
                        children: [
                          Text(
                            "Leave Days",
                            style: setSubTitleStyle(context),
                          ),
                          Text(
                            "${dataList.first.userLeave?.leaveDays}",
                            style: setTitleStyle(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                thickness: 1.5,
                color: Colors.grey.shade400,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  String getAuthType(al.UserMaster? userMaster) {
    final authDetails = userMaster?.authorizationDetails;

    if (authDetails == null || authDetails.isEmpty) {
      return '';
    }

    return authDetails.first.authorizationCriteriaMaster?.authorizationCriteria ?? '';
  }

// auth status
  Widget leaveAuthStatus() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.015,
      ),
      child: Container(
        decoration: primaryDecoration(),
        padding: EdgeInsets.only(
          left: MediaQuery.of(context).size.width * 0.03,
        ),
        child: Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.015,
            right: MediaQuery.of(context).size.width * 0.03,
            top: MediaQuery.of(context).size.height * 0.015,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Authorizer List",
                    style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold),
                  ),
                  Container(
                    child: Text(getAuthType(widget.leaveData.userMaster)),
                  )
                ],
              ),
              Visibility(
                  visible: !_loading,
                  child: dataList.isNotEmpty
                      ? ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: dataList.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Column(
                              children: [
                                Divider(thickness: 1.5, color: Colors.grey.shade400),
                                ExpansionTile(
                                  title: Row(
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            OutlinedButton(
                                              style: OutlinedButton.styleFrom(
                                                shape: StadiumBorder(),
                                                side: BorderSide(color: getStatusColor(dataList[index].authstatus)),
                                              ),
                                              onPressed: () {},
                                              child: Text(
                                                getStatus(dataList[index].authstatus),
                                                style: TextStyle(color: getStatusColor(dataList[index].authstatus)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Authorizer:\n${dataList[index].username ?? ''}",
                                              style: setTitleStyle(context),
                                            ),
                                            SizedBox(
                                              height: 4,
                                            ),
                                            if (getStatus(dataList[index].authstatus) != 'Pending')
                                              Text(
                                                "${getStatus(dataList[index].authstatus)} On: ${formatIndianDateAndTime(dataList[index].updatedAt)}",
                                                style: setTitleStyle(context),
                                              ),
                                            if (dataList[index].rejectionRemarks != null &&
                                                dataList[index].rejectionRemarks != '')
                                              Text(
                                                "Remark: ${dataList[index].rejectionRemarks}",
                                                style: setTitleStyle(context),
                                              ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  children: [
                                    if (dataList[index].approvedLeaveAuthorizations != null &&
                                        dataList[index].approvedLeaveAuthorizations!.isNotEmpty)
                                      Column(
                                        children: [
                                          Divider(thickness: 1.5, color: Colors.grey.shade400),
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 16),
                                            child: Column(
                                              children: [
                                                /// Table Header
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    Expanded(child: Text("Date", style: setTitleStyle(context))),
                                                    Expanded(child: Text("Days", style: setTitleStyle(context))),
                                                    Expanded(child: Text("Leave Type", style: setTitleStyle(context))),
                                                  ],
                                                ),
                                                Divider(thickness: 1.5, color: Colors.grey.shade400),

                                                /// Table Data
                                                ...dataList[index].approvedLeaveAuthorizations!.map((e) {
                                                  return Padding(
                                                    padding: const EdgeInsets.symmetric(vertical: 4),
                                                    child: Row(
                                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                      children: [
                                                        Expanded(child: Text(convertYYYYToDD(e.date))),
                                                        Expanded(child: Text(e.days.toString())),
                                                        Expanded(child: Text(e.leaveName ?? '')),
                                                      ],
                                                    ),
                                                  );
                                                }).toList(),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    if (dataList[index].approvedLeaveAuthorizations == null ||
                                        dataList[index].approvedLeaveAuthorizations!.isEmpty)
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Text(
                                              "No data found",
                                              style: setGreySubTitleStyle(context),
                                            ),
                                          )
                                        ],
                                      )
                                  ],
                                ),
                              ],
                            );
                          },
                        )
                      : Container()),
              Visibility(visible: _loading, child: loadingProgressbar()),
              const SizedBox(height: 10)
            ],
          ),
        ),
      ),
    );
  }

// 3
  Widget leaveType() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.015,
      ),
      child: Container(
        decoration: primaryDecoration(),
        padding: EdgeInsets.symmetric(
          horizontal: MediaQuery.of(context).size.width * 0.03,
          vertical: MediaQuery.of(context).size.height * 0.015,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Leave Balance",
              style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold),
            ),
            const Divider(thickness: 1.5),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Leave Type", style: setTitleStyle(context)),
                  Text("Balance", style: setTitleStyle(context)),
                ],
              ),
            ),
            Visibility(
              visible: !_loading,
              child: leaveBalance.isNotEmpty
                  ? Column(
                      children: List.generate(leaveBalance.length, (index) {
                        bool isEven = index % 2 == 0;
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
                          decoration: BoxDecoration(
                            color: isEven ? Colors.grey.shade100 : Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(leaveBalance[index].leaveName.toString(), style: setTitleStyle(context)),
                              Text(
                                "${double.parse(leaveBalance[index].balance.toString()).toStringAsFixed(2)}",
                                style: setTitleStyle(context),
                              ),
                            ],
                          ),
                        );
                      }),
                    )
                  : Container(),
            ),
            Visibility(visible: _loading, child: loadingProgressbar()),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

// 4
  Widget LeaveCard() {
    final groupedLeaves = groupByDate(leaveList);
    final groupedSandwichLeaves = groupByDate(sandwichLeaveList);
    return Visibility(
      visible: leaveList.isNotEmpty || sandwichLeaveList.isNotEmpty,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.01,
          horizontal: MediaQuery.of(context).size.width * 0.015,
        ),
        child: Container(
          decoration: primaryDecoration(),
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.03,
            right: MediaQuery.of(context).size.width * 0.03,
          ),
          child: Padding(
            padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.width * 0.015,
              right: MediaQuery.of(context).size.width * 0.015,
              top: MediaQuery.of(context).size.height * 0.015,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (leaveList.isNotEmpty)
                  Text(
                    "Leave",
                    style: setTitleStyle(context),
                  ),
                ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: groupedLeaves.entries.map((entry) {
                      String date = entry.key;
                      List<LeaveAuthModel> localLeaveList = entry.value;
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Divider(
                                thickness: 1.5,
                                color: Colors.grey.shade300,
                              ),
                            ),
                            Text(
                              "Date : ${formatIndianDate(date)}",
                              style: setTitleStyle(context),
                            ),
                            const SizedBox(height: 10),
                            Column(
                              children: List.generate(localLeaveList.length, (index) {
                                final leave = localLeaveList[index];
                                bool showDayTypeDropdown = false;
                                bool canNotEdit = localLeaveList.any((l) => l.canEdit == false);
                                if (leave.days == 1.0 || (leave.days == 0.5 && localLeaveList.length == 2)) {
                                  showDayTypeDropdown = true;
                                }

                                return Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(flex: 2, child: _getSelectLeaveType(leave, date)),
                                        if (showDayTypeDropdown)
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: Container(
                                                height: 50,
                                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: canNotEdit ? Colors.grey.shade400 : Colors.grey,
                                                      width: canNotEdit ? 0.5 : 1.5),
                                                  borderRadius: BorderRadius.circular(12),
                                                  color: Colors.white,
                                                ),
                                                child: DropdownButton<double>(
                                                    isExpanded: true,
                                                    underline: const SizedBox(),
                                                    value: leave.days,
                                                    items: const [
                                                      DropdownMenuItem(value: 1.0, child: Text("1")),
                                                      DropdownMenuItem(value: 0.5, child: Text("0.5")),
                                                    ],
                                                    onChanged: canNotEdit
                                                        ? null
                                                        : (val) {
                                                            if (val == null) return;

                                                            setState(() {
                                                              if (val == 0.5 && leave.days == 1.0) {
                                                                // full -> 2 half
                                                                final existing = leaveList
                                                                    .where((l) => l.date == date && l.days == 0.5)
                                                                    .toList();
                                                                if (existing.length >= 2) return; // already split, skip

                                                                int currentIndex = leaveList.indexOf(leave);
                                                                if (currentIndex != -1) {
                                                                  leaveList.removeAt(currentIndex);
                                                                  leaveList.insertAll(currentIndex, [
                                                                    LeaveAuthModel(
                                                                      date: date,
                                                                      days: 0.5,
                                                                      leaveName: leave.leaveName,
                                                                      leaveTranId: leave.leaveTranId,
                                                                      leaveId: leave.leaveId,
                                                                    ),
                                                                    LeaveAuthModel(
                                                                      date: date,
                                                                      days: 0.5,
                                                                      leaveName: leave.leaveName,
                                                                      leaveTranId: leave.leaveTranId,
                                                                      leaveId: leave.leaveId,
                                                                    ),
                                                                  ]);
                                                                }
                                                              } else if (val == 1.0 && leave.days == 0.5) {
                                                                // half -> full (only if 2 halves exist)
                                                                final sameDate = leaveList
                                                                    .where((l) => l.date == leave.date)
                                                                    .toList();
                                                                if (sameDate.length == 2) {
                                                                  int firstIndex = leaveList.indexOf(sameDate[0]);
                                                                  leaveList.removeWhere((l) => l.date == leave.date);
                                                                  leaveList.insert(
                                                                    firstIndex,
                                                                    LeaveAuthModel(
                                                                      date: date,
                                                                      days: 1.0,
                                                                      leaveName: leave.leaveName,
                                                                      leaveTranId: leave.leaveTranId,
                                                                      leaveId: leave.leaveId,
                                                                    ),
                                                                  );
                                                                }
                                                              }
                                                            });
                                                          }),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    if (leave.validationMessage.trim().isNotEmpty)
                                      Text(
                                        leave.validationMessage,
                                        style: setErrorTextStyle(context),
                                      ),
                                  ],
                                );
                              }),
                            ),
                          ],
                        ),
                      );
                    }).toList()),
                const SizedBox(height: 20),
                if (sandwichLeaveList.isNotEmpty)
                  Column(
                    children: [
                      Text(
                        "Sandwich Leave",
                        style: setTitleStyle(context),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: groupedSandwichLeaves.entries.map((entry) {
                      String date = entry.key;
                      List<LeaveAuthModel> localLeaveList = entry.value;
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Divider(
                                thickness: 1.5,
                                color: Colors.grey.shade300,
                              ),
                            ),
                            Text(
                              "Date : ${formatIndianDate(date)}",
                              style: setTitleStyle(context),
                            ),
                            const SizedBox(height: 10),
                            Column(
                              children: List.generate(localLeaveList.length, (index) {
                                final leave = localLeaveList[index];
                                bool showDayTypeDropdown = false;
                                bool canNotEdit = localLeaveList.any((l) => l.canEdit == false);
                                if (leave.days == 1.0 || (leave.days == 0.5 && localLeaveList.length == 2)) {
                                  showDayTypeDropdown = true;
                                }
                                return Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(flex: 2, child: _getSelectSandwichType(leave, date)),
                                        if (showDayTypeDropdown)
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 8.0),
                                              child: Container(
                                                height: 50,
                                                padding: const EdgeInsets.symmetric(horizontal: 8),
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: canNotEdit ? Colors.grey.shade400 : Colors.grey,
                                                      width: canNotEdit ? 0.5 : 1.5),
                                                  borderRadius: BorderRadius.circular(12),
                                                  color: Colors.white,
                                                ),
                                                child: DropdownButton<double>(
                                                    isExpanded: true,
                                                    underline: const SizedBox(),
                                                    value: leave.days,
                                                    items: const [
                                                      DropdownMenuItem(value: 1.0, child: Text("1")),
                                                      DropdownMenuItem(value: 0.5, child: Text("0.5")),
                                                    ],
                                                    onChanged: canNotEdit
                                                        ? null
                                                        : (val) {
                                                            if (val == null) return;

                                                            setState(() {
                                                              if (val == 0.5 && leave.days == 1.0) {
                                                                // full -> 2 half
                                                                final existing = sandwichLeaveList
                                                                    .where((l) => l.date == date && l.days == 0.5)
                                                                    .toList();
                                                                if (existing.length >= 2) return; // already split, skip

                                                                int currentIndex = sandwichLeaveList.indexOf(leave);
                                                                if (currentIndex != -1) {
                                                                  sandwichLeaveList.removeAt(currentIndex);
                                                                  sandwichLeaveList.insertAll(currentIndex, [
                                                                    LeaveAuthModel(
                                                                      date: date,
                                                                      days: 0.5,
                                                                      leaveName: leave.leaveName,
                                                                      leaveTranId: leave.leaveTranId,
                                                                      leaveId: leave.leaveId,
                                                                    ),
                                                                    LeaveAuthModel(
                                                                      date: date,
                                                                      days: 0.5,
                                                                      leaveName: leave.leaveName,
                                                                      leaveTranId: leave.leaveTranId,
                                                                      leaveId: leave.leaveId,
                                                                    ),
                                                                  ]);
                                                                }
                                                              } else if (val == 1.0 && leave.days == 0.5) {
                                                                // half -> full (only if 2 halves exist)
                                                                final sameDate = sandwichLeaveList
                                                                    .where((l) => l.date == leave.date)
                                                                    .toList();
                                                                if (sameDate.length == 2) {
                                                                  int firstIndex =
                                                                      sandwichLeaveList.indexOf(sameDate[0]);
                                                                  sandwichLeaveList
                                                                      .removeWhere((l) => l.date == leave.date);
                                                                  sandwichLeaveList.insert(
                                                                    firstIndex,
                                                                    LeaveAuthModel(
                                                                      date: date,
                                                                      days: 1.0,
                                                                      leaveName: leave.leaveName,
                                                                      leaveTranId: leave.leaveTranId,
                                                                      leaveId: leave.leaveId,
                                                                    ),
                                                                  );
                                                                }
                                                              }
                                                            });
                                                          }),
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    if (leave.validationMessage.trim().isNotEmpty)
                                      Text(
                                        leave.validationMessage,
                                        style: setErrorTextStyle(context),
                                      ),
                                  ],
                                );
                              }),
                            ),
                          ],
                        ),
                      );
                    }).toList()),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

// 5
  Widget _getSelectLeaveType(LeaveAuthModel leave, String date) {
    final index = leaveList.indexOf(leave);

    // Create a local, safe copy for the dropdown
    final List<LeaveAuthModel> dropdownItems = List.of(leaveTypesList);

    // Remove optional safely
    if (optional != null) {
      dropdownItems.removeWhere(
        (e) => e.leaveTranId == optional!.leaveTranId,
      );
    }

    // Conditionally add optional (avoid duplicates)
    if (optional != null &&
        checkIfOptional(date) &&
        !dropdownItems.any((e) => e.leaveTranId == optional!.leaveTranId)) {
      dropdownItems.add(optional!);
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownSearch<LeaveAuthModel>(
          enabled: leaveList[index].canEdit,
          selectedItem: leaveList[index],
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Leave type",
              enabled: leaveTypesList.isNotEmpty,
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              isDense: true,
            ),
          ),
          onChanged: (var data) async {
            setState(() {
              leaveList[index] = LeaveAuthModel(
                  leaveTranId: data!.leaveTranId!,
                  leaveId: data.leaveId,
                  leaveName: data.leaveName,
                  days: leaveList[index].days,
                  date: leaveList[index].date,
                  canEdit: true);
            });
          },
          itemAsString: (LeaveAuthModel? value) => "${value?.leaveName ?? ''}",
          items: leaveTypesList),
    );
  }

// 6
  Widget getWidget(String image, String title, String value) {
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

// 7
  final rejectCtrl = TextEditingController();
  Future<void> _rejectDialog(BuildContext context) {
    return showDialog<void>(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext dcontext) => WillPopScope(
        onWillPop: () async => false,
        child: AlertDialog(
          title: Text(
            "Are you sure you want to reject?",
            style: setTitleStyle(dcontext),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: rejectCtrl,
                minLines: 1,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Rejection Remarks',
                  contentPadding: EdgeInsets.only(top: 20),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('No'),
              onPressed: () async {
                rejectCtrl.clear();
                Navigator.pop(dcontext);
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: const Text('Yes'),
              onPressed: () async {
                await getLeaveAuthReject(dcontext);
              },
            ),
          ],
        ),
      ),
    );
  }

// 8
  Widget _getSelectSandwichType(LeaveAuthModel leave, String date) {
    final index = sandwichLeaveList.indexOf(leave);

    // Local, safe list for dropdown
    final List<LeaveAuthModel> dropdownItems = List.of(leaveTypesList);

    // Remove optional safely
    if (optional != null) {
      dropdownItems.removeWhere(
        (e) => e.leaveTranId == optional!.leaveTranId,
      );
    }

    // Conditionally add optional (no duplicates)
    if (optional != null &&
        checkIfOptional(date) &&
        !dropdownItems.any((e) => e.leaveTranId == optional!.leaveTranId)) {
      dropdownItems.add(optional!);
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: DropdownSearch<LeaveAuthModel>(
          enabled: sandwichLeaveList[index].canEdit,
          selectedItem: sandwichLeaveList[index],
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Leave type",
              enabled: leaveTypesList.isNotEmpty,
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: AppColors.primaryColor,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(
                  color: Colors.grey,
                  width: 1.5,
                ),
                borderRadius: BorderRadius.circular(
                  12.0,
                ),
              ),
              isDense: true,
            ),
          ),
          onChanged: (var data) async {
            setState(() {
              sandwichLeaveList[index] = LeaveAuthModel(
                  leaveTranId: data!.leaveTranId!,
                  leaveId: data.leaveId,
                  leaveName: data.leaveName,
                  days: sandwichLeaveList[index].days,
                  date: sandwichLeaveList[index].date,
                  canEdit: true);
            });
          },
          itemAsString: (LeaveAuthModel? value) => "${value?.leaveName ?? ''}",
          items: leaveTypesList),
    );
  }

  String getAuthStatus(int? status) {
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

  String getStatus(int? status) {
    if (status == 0) {
      return "Rejected";
    } else if (status == 2) {
      return "Pending";
    } else if (status == 1) {
      return "Approved";
    } else {
      return "Approved";
    }
  }

  Color getStatusColor(int? status) {
    if (status == 0) {
      return Colors.red;
    } else if (status == 2) {
      return Colors.amber;
    } else if (status == 1) {
      return Colors.green;
    } else {
      return Colors.green;
    }
  }
}

class LeaveAuthModel {
  bool canEdit;
  String? date;
  double? days;
  int? leaveTranId;
  int? leaveId;
  String? leaveName;
  String validationMessage = "";
  TextEditingController leaveTypes = TextEditingController();

  LeaveAuthModel({
    this.date,
    this.days,
    this.leaveTranId,
    required this.leaveId,
    this.leaveName,
    this.canEdit = true,
  });
}
