import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/screens/menu_screens/attendance/view_image_screen.dart';
import 'package:skeletonizer/skeletonizer.dart';
import '../../../../models/leave_authData_show_model.dart';
import '../../../base/app_colors.dart';
import '../../../base/common_methods.dart';
import '../../../base/session_expire_alert.dart';
import '../../../main.dart';
import '../../../models/LeaveList.dart' as ll;
import '../../../models/used_coff_model.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';

class ViewLeaveApplication extends StatefulWidget {
  final ll.Data leaveListData;
  const ViewLeaveApplication({
    super.key,
    required this.leaveListData,
  });

  @override
  State<ViewLeaveApplication> createState() => _ViewLeaveApplicationState();
}

class _ViewLeaveApplicationState extends State<ViewLeaveApplication> {
  bool _loading = true;
  List<Data> dataList = [];
  List<UsedCoffData> usedCoffList = [];
  TextEditingController fromDateCtrl = TextEditingController();
  TextEditingController toDateCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      var result = await checkConnectivity();
      if (result) {
        _loadData();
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

  Future<void> _loadData() async {
    String url = "${AppColors.baseURL}$leaveDataShow${widget.leaveListData.userLeaveApplicationID}";
    await Network().getleavAuthdatashow(url).then((response) async {
      if (response.status == 200) {
        dataList.clear();
        for (var element in response.data!) {
          dataList.add(element);
        }

        // Fetch used COFF details if leave type is CO
        String coffUrl =
            "${AppColors.baseURL}userleave/v1/getUsedCoffByLeaveId/${widget.leaveListData.userLeaveApplicationID}";
        try {
          var coffResponse = await Network.getRequest<UsedCoffModel>(
            url: coffUrl,
            fromJson: (json) => UsedCoffModel.fromJson(json),
          );
          if (coffResponse.status == 200 && coffResponse.data != null) {
            usedCoffList = coffResponse.data!;
          }
        } catch (_) {}

        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
      } else if (response.status == sessionTimeout) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          SessionExpireAlert().show(context);
        }
      }
    }).catchError((e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
        customToast("Not able to fetch leave data");
      }
    });
  }

  bool attachmentLoading = false;
  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    var userMaster = widget.leaveListData.userMaster;

    // Collect approved leaves: prefer approvedLeaveAuthorizations from approved auth item in dataList, else fallback to widget.leaveListData.approvedLeaveAuthorizations / userLeaveTransactions
    List<ApprovedLeaveAuthorizations> approvedLeaves = [];
    String lastAuthorizerName = '';
    String? lastAuthorizedDate;

    for (var item in dataList) {
      if (item.approvedLeaveAuthorizations != null && item.approvedLeaveAuthorizations!.isNotEmpty) {
        approvedLeaves = item.approvedLeaveAuthorizations!;
      }
      if (item.authstatus == 1 && item.username != null && item.username!.isNotEmpty) {
        lastAuthorizerName = item.username!;
        lastAuthorizedDate = item.updatedAt;
      }
    }

    if (lastAuthorizerName.isEmpty &&
        dataList.isNotEmpty &&
        dataList.first.userLeave?.authorizer?.displayName != null) {
      lastAuthorizerName = dataList.first.userLeave!.authorizer!.displayName!;
      lastAuthorizedDate = dataList.first.userLeave!.authorizedAt ?? dataList.first.userLeave!.updatedAt;
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Show Data",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: _loading
          ? Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              child: Container(
                width: double.infinity,
                decoration: primaryDecoration(),
                margin: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.03,
                  vertical: MediaQuery.of(context).size.height * 0.02,
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: MediaQuery.of(context).size.width * 0.04,
                  vertical: MediaQuery.of(context).size.height * 0.01,
                ),
                child: Column(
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
                              formatIndianDateAndTime(widget.leaveListData.createdAt),
                              style:
                                  setMenuTextStyle(context).copyWith(fontWeight: FontWeight.bold, color: Colors.black),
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
                          "Employee : ",
                          style: setTitleStyle(context),
                        ),
                        Flexible(
                          child: Text(
                            "${userMaster?.displayName ?? ''}${userMaster?.userNumber != null && userMaster!.userNumber!.isNotEmpty ? ' (${userMaster.userNumber})' : ''}",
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
                            (userMaster?.employeeJoiningDetails != null &&
                                    userMaster!.employeeJoiningDetails!.isNotEmpty)
                                ? userMaster.employeeJoiningDetails!.first.employeeCode ?? ''
                                : '',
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
                          "Designation : ",
                          style: setTitleStyle(context),
                        ),
                        Flexible(
                          child: Text(
                            (userMaster?.employeeDesignations != null && userMaster!.employeeDesignations!.isNotEmpty)
                                ? userMaster.employeeDesignations!.first.designation?.designationName ?? ''
                                : '',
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
                          "Branch : ",
                          style: setTitleStyle(context),
                        ),
                        Flexible(
                          child: Text(
                            (userMaster?.employeeBranches != null && userMaster!.employeeBranches!.isNotEmpty)
                                ? userMaster.employeeBranches!.first.branchMaster?.branchName ?? ''
                                : '',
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
                          "Department : ",
                          style: setTitleStyle(context),
                        ),
                        Flexible(
                          child: Text(
                            (userMaster?.employeeDepartments != null && userMaster!.employeeDepartments!.isNotEmpty)
                                ? userMaster.employeeDepartments!.first.department?.departmentName ?? ''
                                : '',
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
                          "Division : ",
                          style: setTitleStyle(context),
                        ),
                        Flexible(
                          child: Text(
                            (userMaster?.employeeDivisions != null && userMaster!.employeeDivisions!.isNotEmpty)
                                ? userMaster.employeeDivisions!.first.division?.divisionName ?? ''
                                : '',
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
                          "Working Area : ",
                          style: setTitleStyle(context),
                        ),
                        Flexible(
                          child: Text(
                            (userMaster?.employeeWorkingAreas != null && userMaster!.employeeWorkingAreas!.isNotEmpty)
                                ? userMaster.employeeWorkingAreas!.first.workingArea?.workingAreaName ?? ''
                                : '',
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
                          "Leave Type : ",
                          style: setTitleStyle(context),
                        ),
                        Flexible(
                          child: Text(
                            widget.leaveListData.hrLeaveType?.leaveMaster?.leaveDesc ?? "",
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
                            widget.leaveListData.hrLeaveType?.leaveMaster?.leaveName ?? "",
                            style: setTitleStyle(context),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      "Remark : ${widget.leaveListData.remark ?? ''}",
                      style: setTitleStyle(context),
                    ),
                    const SizedBox(height: 3),
                    if (widget.leaveListData.attachment != null && widget.leaveListData.attachment!.isNotEmpty)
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
                                          "${AppColors.baseURL}uploads/employee-leave-attachment/${widget.leaveListData.attachment}");
                                      attachmentLoading = false;
                                      Navigator.of(context)
                                          .push(
                                            MaterialPageRoute(
                                              builder: (context) => ViewImageScreen(
                                                file: file,
                                                doc: widget.leaveListData.attachment,
                                                title: widget.leaveListData.attachment,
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
                    if (widget.leaveListData.attachment != null && widget.leaveListData.attachment!.isNotEmpty)
                      const SizedBox(height: 3),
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
                                  convertYYYYToDD(widget.leaveListData.fromDate),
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
                                  convertYYYYToDD(widget.leaveListData.toDate),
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
                                  "${widget.leaveListData.dayType}",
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
                                  "${widget.leaveListData.leaveDays}",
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
                    Row(
                      children: [
                        Text(
                          "Authorization Criteria : ",
                          style: setBigTitleStyle1(context).copyWith(fontWeight: FontWeight.bold),
                        ),
                        Row(
                          children: [
                            Text(
                              widget.leaveListData.userMaster == null ||
                                      widget.leaveListData.userMaster!.authorizationDetails == null ||
                                      widget.leaveListData.userMaster!.authorizationDetails!.isEmpty ||
                                      widget.leaveListData.userMaster?.authorizationDetails?.first
                                              .authorizationCriteriaMaster ==
                                          null
                                  ? ''
                                  : widget.leaveListData.userMaster?.authorizationDetails?.first
                                          .authorizationCriteriaMaster?.authorizationCriteria ??
                                      '',
                              style: setBigTitleStyle1(context),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ListView.builder(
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
                                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.stretch,
                                          children: [
                                            ...dataList[index].approvedLeaveAuthorizations!.map((e) {
                                              return Container(
                                                margin: const EdgeInsets.only(bottom: 8),
                                                padding: const EdgeInsets.all(12),
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius: BorderRadius.circular(8),
                                                  border: Border.all(color: Colors.grey.shade300),
                                                ),
                                                child: Column(
                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                  children: [
                                                    Text(
                                                      convertYYYYToDD(e.date),
                                                      style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold),
                                                    ),
                                                    const SizedBox(height: 8),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text("Leave Type", style: setSubTitleStyle(context)),
                                                              const SizedBox(height: 2),
                                                              Text(e.leaveName ?? '', style: setTitleStyle(context)),
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Column(
                                                            crossAxisAlignment: CrossAxisAlignment.start,
                                                            children: [
                                                              Text("Days", style: setSubTitleStyle(context)),
                                                              const SizedBox(height: 2),
                                                              Text(e.days.toString(), style: setTitleStyle(context)),
                                                            ],
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              );
                                            }),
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
                    ),
                    if (approvedLeaves.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Divider(thickness: 1.5, color: Colors.grey.shade400),
                      const SizedBox(height: 5),
                      Text(
                        "Approved Leave Status",
                        style: setBigTitleStyle1(context).copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ...approvedLeaves.map((e) {
                            UsedCoffData? matchedCoff;
                            if (usedCoffList.isNotEmpty && e.date != null) {
                              for (var u in usedCoffList) {
                                if (u.leaveDate == e.date ||
                                    (u.leaveDate != null &&
                                        DateTime.tryParse(u.leaveDate!) == DateTime.tryParse(e.date!))) {
                                  matchedCoff = u;
                                  break;
                                }
                              }
                            }

                            return Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        convertYYYYToDD(e.date),
                                        style: setTitleStyle(context).copyWith(fontWeight: FontWeight.bold),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: e.status == 1 ? const Color(0xFFDBF9E8) : const Color(0xFFFFC3BF),
                                          borderRadius: BorderRadius.circular(4),
                                          border: Border.all(
                                            color: e.status == 1 ? const Color(0xFF4FA365) : const Color(0xFFF64D43),
                                          ),
                                        ),
                                        child: Text(
                                          getAuthStatus(e.status),
                                          style: setLeaveApplicationTextStyle(
                                            context, 
                                            e.status == 1 ? const Color(0xFF4FA365) : const Color(0xFFF64D43)
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Leave Type", style: setSubTitleStyle(context)),
                                            const SizedBox(height: 2),
                                            Text(e.leaveName ?? '', style: setTitleStyle(context)),
                                          ],
                                        ),
                                      ),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text("Days", style: setSubTitleStyle(context)),
                                            const SizedBox(height: 2),
                                            Text(e.days.toString(), style: setTitleStyle(context)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  if (matchedCoff != null &&
                                      matchedCoff.coffData != null &&
                                      matchedCoff.coffData!.isNotEmpty) ...[
                                    const SizedBox(height: 8),
                                    Divider(color: Colors.grey.shade300, height: 1),
                                    const SizedBox(height: 8),
                                    ...matchedCoff.coffData!.map((coff) {
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 2),
                                        child: Text(
                                          "${coff.leaveDays} from ${formatIndianDate(coff.coffDate)} generation",
                                          style: setSubTitleStyle(context).copyWith(fontSize: 11),
                                        ),
                                      );
                                    }),
                                  ],
                                ],
                              ),
                            );
                          }),
                        ],
                      ),
                    ],
                    if (lastAuthorizerName.isNotEmpty) ...[
                      const SizedBox(height: 10),
                      Divider(thickness: 1.5, color: Colors.grey.shade400),
                      const SizedBox(height: 5),
                      Padding(
                        padding: const EdgeInsets.only(top: 4.0),
                        child: Text(
                          "Last Authorized By: $lastAuthorizerName , On ${formatIndianDateAndTime(lastAuthorizedDate)}",
                          style: setTitleStyle(context),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
    );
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

  String getAuthStatus(int? status) {
    if (status == 10) {
      return "Cancelled";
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
