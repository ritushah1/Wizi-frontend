import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/custom_widgets/misc/user_image_alt.dart';
import 'package:hrms/provider/permission/field_visibility_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../custom_widgets/custom_form_field.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/common_ui_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/image_constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../main.dart';
import '../../../../../models/menu/attendance/short_leave/sl_show_data.dart'
    as sd;
import '../../../../../network/network.dart';
import 'models/admin_s_l_auth_list_model.dart';

class AdminShortLeaveAuthDetailScreen extends StatefulWidget {
  final Data data;

  const AdminShortLeaveAuthDetailScreen({
    super.key,
    required this.data,
  });

  @override
  State<AdminShortLeaveAuthDetailScreen> createState() =>
      _AdminShortLeaveAuthDetailScreenState();
}

class _AdminShortLeaveAuthDetailScreenState
    extends State<AdminShortLeaveAuthDetailScreen> {
  bool _loading = false;
  List<sd.Data> authDataList = [];
  TextEditingController remarkCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await _loadData();
    });
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL +
          'shortLeaveAuthorization/v1/getAuthorizationRequestByReferenceId/' +
          "${widget.data.userShortLeaveId}";

      await Network.getRequest<sd.ShortLeaveShowDataModel>(
        url: url,
        fromJson: (json) => sd.ShortLeaveShowDataModel.fromJson(json),
      ).then((response) {
        if (response.status == 200) {
          authDataList.clear();
          response.data?.forEach((element) {
            authDataList.add(element);
          });
          setState(() {
            _loading = false;
          });
        } else if (response.status == sessionTimeout) {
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
      if (mounted) {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    }
  }

  Future<void> _approveRejectAdmin(
      {required int authstatus, required String remark}) async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url =
          "${AppColors.baseURL}shortLeaveAuthorization/v1/acceptRejectUserShortLeaveRequestAdmin";
      Map req = {
        "userShortLeaveId": widget.data.userShortLeaveId,
        "authstatus": authstatus,
        "rejectionRemarks": remark,
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          customToast(resp.message.toString());
          Navigator.pop(context, true);
        } else if (resp.status == sessionTimeout) {
          SessionExpireAlert().show(context);
        } else {
          customToast(resp.message.toString());
        }
        setState(() {
          _loading = false;
        });
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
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

  String getStatus(int? status) {
    if (status == 0 || status == 1 || status == 2) {
      return "Pending";
    } else if (status == 3) {
      return "Accepted";
    } else if (status == 4) {
      return "Rejected";
    } else {
      return 'Cancelled';
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: Text("Short Leave Detail", style: setAppBarStyle(context)),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                leaveShowData(),
                if (authDataList.isNotEmpty) authorizerList(),
              ],
            ),
          ),
          if (_loading) loadingProgressbar(),
        ],
      ),
      bottomNavigationBar: (getStatus(widget.data.authorizationStatus) ==
              "Pending")
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: const StadiumBorder(),
                        backgroundColor: AppColors.approveBtnColor),
                    onPressed: () => _showDialog("Approve", 1),
                    child: Text("Approve", style: setButtonTextStyle(context)),
                  ),
                  const SizedBox(width: 15),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        shape: const StadiumBorder(),
                        backgroundColor: AppColors.rejectBtnColor),
                    onPressed: () => _showDialog("Reject", 0),
                    child: Text("Reject", style: setButtonTextStyle(context)),
                  ),
                ],
              ),
            )
          : null,
    );
  }

  Widget leaveShowData() {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    Data data = widget.data;
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.015,
      ),
      child: Container(
        padding:
            EdgeInsets.only(left: MediaQuery.of(context).size.width * 0.03),
        decoration: primaryDecoration(),
        child: Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.015,
            right: MediaQuery.of(context).size.width * 0.015,
            top: MediaQuery.of(context).size.height * 0.015,
            bottom: MediaQuery.of(context).size.height * 0.015,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _getWidget(icDate, 'Date :', formatIndianDate(data.date)),
              _getWidget(icDescription, 'Remark:', data.remarks ?? ""),
              _getWidget(icCustomer, 'Employee Name :',
                  "${data.userMaster?.displayName ?? ''} ( ${getEmployeeCode(data.userMaster)} )"),
              if (profileFields.shouldShow(ProfileFieldKeys.branch))
                _getWidget("assets/images/branch.png", "Branch :",
                    getEmployeeBranch(data.userMaster)),
              if (profileFields.shouldShow(ProfileFieldKeys.department))
                _getWidget("assets/images/department.png", "Department :",
                    getEmployeeDepartment(data.userMaster)),
              if (profileFields.shouldShow(ProfileFieldKeys.designation))
                _getWidget("assets/images/designation.png", "Designation :",
                    getEmployeeDesignation(data.userMaster)),
              if (getEmployeeWorkingArea(data.userMaster).isNotEmpty)
                _getWidget("assets/images/workingarea.png", "Working Area :",
                    getEmployeeWorkingArea(data.userMaster)),
              if (getEmployeeDivision(data.userMaster).isNotEmpty)
                _getWidget("assets/images/division.png", "Division :",
                    getEmployeeDivision(data.userMaster)),
              _getWidget(icDate, 'Applied On :',
                  formatIndianDateAndTime(data.createdAt)),
            ],
          ),
        ),
      ),
    );
  }

  Widget authorizerList() {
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
              Text("Authorizer List", style: setMenuTextStyle(context)),
              const Divider(thickness: 1.5),
              ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: authDataList.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      contentPadding: const EdgeInsets.all(0),
                      leading: UserImageAlt(
                        authDataList[index].userMaster?.displayName ?? "",
                        16,
                        radius: 24,
                      ),
                      title: Text(
                        "${authDataList[index].userMaster?.displayName}",
                        style: setTitleStyle(context),
                      ),
                      subtitle: authDataList[index].remarks != null &&
                              authDataList[index]
                                  .remarks
                                  .toString()
                                  .trim()
                                  .isNotEmpty
                          ? Text("Remark: ${authDataList[index].remarks ?? ''}",
                              style: setGreySubTitleStyle(context))
                          : null,
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 6, horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          color: authDataList[index].authstatus.toString() ==
                                  "1"
                              ? Colors.green
                              : authDataList[index].authstatus.toString() == "2"
                                  ? Colors.orange
                                  : Colors.red,
                        ),
                        child: Text(
                            authDataList[index].authstatus.toString() == "1"
                                ? "Approved"
                                : authDataList[index].authstatus.toString() ==
                                        "2"
                                    ? "Pending"
                                    : "Rejected",
                            style: setButtonTextStyle(context)),
                      ),
                    );
                  }),
              const SizedBox(height: 10)
            ],
          ),
        ),
      ),
    );
  }

  Widget _getWidget(String image, String title, String value) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: responsiveUi().adjustWidth(width) * 0.015,
        vertical: responsiveUi().adjustHeight(height) * 0.01,
      ),
      child: Row(
        children: [
          Image.asset(image,
              width: responsiveUi().IncreaseWidth(width) * 0.05,
              fit: BoxFit.cover,
              errorBuilder: (c, o, s) => const Icon(Icons.error)),
          Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.015),
              child: Text(title, style: setTitleStyle(context))),
          Expanded(
              child: Text(value,
                  style: setTitleStyle(context), overflow: TextOverflow.fade)),
        ],
      ),
    );
  }

  void _showDialog(String title, int status) {
    remarkCtrl.clear();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Are you sure you want to $title this request?"),
            const SizedBox(height: 15),
            KFormField(
                controller: remarkCtrl,
                label: 'Remark',
                minLines: 1,
                maxLines: 3),
          ],
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context), child: const Text("No")),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _approveRejectAdmin(
                  authstatus: status, remark: remarkCtrl.text.trim());
            },
            child: const Text("Yes"),
          ),
        ],
      ),
    );
  }
}
