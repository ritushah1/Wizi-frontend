import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/dialog_utils.dart';
import 'package:provider/provider.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../main.dart';
import '../../../../../network/network.dart';
import '../../../../../provider/permission/field_visibility_provider.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'models/view_admin_comp_off_model.dart';

class ViewAdminCompOffScreen extends StatefulWidget {
  final bool fromAuth;
  final int leaveApplicationId;

  const ViewAdminCompOffScreen({
    super.key,
    required this.leaveApplicationId,
    this.fromAuth = false,
  });

  @override
  State<ViewAdminCompOffScreen> createState() => _ViewAdminCompOffScreenState();
}

class _ViewAdminCompOffScreenState extends State<ViewAdminCompOffScreen> {
  bool _loading = true;
  Data? viewModelData;
  TextEditingController FromDateCtrl = TextEditingController();
  TextEditingController ToDateCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      var result = await checkConnectivity();
      if (result) {
        _loadData();
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _loadData() async {
    String url =
        "${AppColors.baseURL}compensatoryOffAuthorizationRequest/getcompensatoryOffAuthorizationRequestById/${widget.leaveApplicationId}";
    await Network.getRequest<ViewCompOffAuthModel>(
      url: url,
      fromJson: (json) => ViewCompOffAuthModel.fromJson(json),
    ).then((response) {
      if (response.status == 200) {
        viewModelData = response.data;
        setState(() {
          _loading = false;
        });
      } else if (response.status == sessionTimeout) {
        setState(() {
          _loading = false;
        });
        SessionExpireAlert().show(context);
      }
    }).catchError((e) {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      customToast(AppColors.baseError);
    });
  }

  bool attachmentLoading = false;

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

  @override
  Widget build(BuildContext context) {
    final profileFields = Provider.of<ProfileFieldsProvider>(context);
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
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
          : viewModelData == null
              ? Center(
                  child: Text("Data not found"),
                )
              : Stack(
                  children: [
                    Positioned.fill(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Padding(
                              padding: widget.fromAuth ? const EdgeInsets.only(bottom: 100.0) : EdgeInsets.zero,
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
                                          style: setMenuTextStyle(context)
                                              .copyWith(fontWeight: FontWeight.bold, color: Colors.black),
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              formatIndianDateAndTime(viewModelData?.createdAt),
                                              style: setMenuTextStyle(context)
                                                  .copyWith(fontWeight: FontWeight.bold, color: Colors.black),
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
                                            viewModelData?.displayName ?? '',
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
                                            viewModelData?.employeeCode ?? "",
                                            style: setTitleStyle(context),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 3),
                                    if (profileFields.shouldShow(ProfileFieldKeys.branch))
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "Branch : ",
                                            style: setTitleStyle(context),
                                          ),
                                          Flexible(
                                            child: Text(
                                              viewModelData?.branch ?? "",
                                              style: setTitleStyle(context),
                                            ),
                                          ),
                                        ],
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
                                                viewModelData?.department ?? "",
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
                                                viewModelData?.designation ?? "",
                                                style: setTitleStyle(context),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (viewModelData?.division != null)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 3.0),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Division : ",
                                              style: setTitleStyle(context),
                                            ),
                                            Flexible(
                                              child: Text(
                                                viewModelData?.division ?? "",
                                                style: setTitleStyle(context),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (viewModelData?.workingArea != null)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 3.0),
                                        child: Row(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "Working Area : ",
                                              style: setTitleStyle(context),
                                            ),
                                            Flexible(
                                              child: Text(
                                                viewModelData?.workingArea ?? "",
                                                style: setTitleStyle(context),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    const SizedBox(height: 8),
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
                                                  "Coff Date",
                                                  style: setSubTitleStyle(context),
                                                ),
                                                Text(
                                                  viewModelData?.leaveCreatedDate ?? "",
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
                                                  "Coff Expiry Date",
                                                  style: setSubTitleStyle(context),
                                                ),
                                                Text(
                                                  viewModelData?.expiryDate ?? "",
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
                                                  "In Time",
                                                  style: setSubTitleStyle(context),
                                                ),
                                                Text(
                                                  "${formatIndianDateAndTime(viewModelData?.inDateTime)}",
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
                                                  "Out Time",
                                                  style: setSubTitleStyle(context),
                                                ),
                                                Text(
                                                  "${formatIndianDateAndTime(viewModelData?.outDateTime)}",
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
                                                  "Requested Coff",
                                                  style: setSubTitleStyle(context),
                                                ),
                                                Text(
                                                  "${viewModelData?.leaveAddNew}",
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
                                                  "Created By",
                                                  style: setSubTitleStyle(context),
                                                ),
                                                Text(
                                                  "${viewModelData?.createdByUser}",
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
                                                  "Authorization Status",
                                                  style: setSubTitleStyle(context),
                                                ),
                                                Text(
                                                  "${getAuthStatus(viewModelData?.authorizationStatus)}",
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
                                    if (viewModelData?.authUserStatus?.isNotEmpty == true) const SizedBox(height: 10),
                                    if (viewModelData?.authUserStatus?.isNotEmpty == true)
                                      Row(
                                        children: [
                                          Text(
                                            "Authorization Criteria : ",
                                            style: setBigTitleStyle1(context).copyWith(fontWeight: FontWeight.bold),
                                          ),
                                          Row(
                                            children: [
                                              Text(
                                                viewModelData?.authorizationCriteria ?? '',
                                                style: setBigTitleStyle1(context),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    if (viewModelData?.authUserStatus?.isNotEmpty == true) const SizedBox(height: 10),
                                    ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: viewModelData?.authUserStatus?.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        var authData = viewModelData?.authUserStatus?[index];
                                        return Column(
                                          children: [
                                            Divider(thickness: 1.5, color: Colors.grey.shade400),
                                            Row(
                                              children: [
                                                Expanded(
                                                  child: Row(
                                                    children: [
                                                      OutlinedButton(
                                                        style: OutlinedButton.styleFrom(
                                                          shape: StadiumBorder(),
                                                          side: BorderSide(color: getStatusColor(authData?.authstatus)),
                                                        ),
                                                        onPressed: () {},
                                                        child: Text(
                                                          getStatus(authData?.authstatus),
                                                          style: TextStyle(color: getStatusColor(authData?.authstatus)),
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
                                                        "Authorizer:\n${authData?.displayName ?? ''}",
                                                        style: setTitleStyle(context),
                                                      ),
                                                      SizedBox(
                                                        height: 4,
                                                      ),
                                                      if (getStatus(authData?.authstatus) != 'Pending')
                                                        Text(
                                                          "${getStatus(authData?.authstatus)} On: ${formatIndianDateAndTime(authData?.updatedAt)}",
                                                          style: setTitleStyle(context),
                                                        ),
                                                      if (authData?.remarks != null && authData?.remarks != '')
                                                        Text(
                                                          "Remark: ${authData?.remarks ?? ''}",
                                                          style: setTitleStyle(context),
                                                        ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            )
                                          ],
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (widget.fromAuth && getAuthStatus(viewModelData?.authorizationStatus) == "Pending")
                      Positioned(
                        bottom: 0,
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Container(
                            width: width,
                            color: Colors.grey.shade50,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(0, 0, 6, 6),
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.approveBtnColor,
                                            shape: const StadiumBorder(),
                                          ),
                                          onPressed: () {
                                            showOkCancelAlertDialog(
                                              context: context,
                                              message: "Are you sure you want to approve this request?",
                                              okButtonTitle: 'Yes',
                                              okButtonAction: () {
                                                getExpenseRequestAccept(context);
                                              },
                                              cancelButtonAction: () {},
                                            );
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                            child: Text("Approve"),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.fromLTRB(0, 0, 6, 6),
                                        child: ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.rejectBtnColor,
                                            shape: const StadiumBorder(),
                                          ),
                                          onPressed: () {
                                            showOkCancelAlertDialog(
                                              context: context,
                                              message: "Are you sure you want to reject this request?",
                                              okButtonTitle: 'Yes',
                                              okButtonAction: () {
                                                getExpenseRequestReject(context);
                                              },
                                              cancelButtonAction: () {},
                                            );
                                          },
                                          child: const Padding(
                                            padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                            child: Text("Reject"),
                                          ),
                                        ),
                                      ),
                                    ],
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

  getExpenseRequestAccept(BuildContext dialogcontext) async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}compensatoryOffAuthorizationRequest/v1/coffApproveRejectAdmin';
      Map req = {"authstatus": 1, "coffMasterID": widget.leaveApplicationId};

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
          Navigator.pop(context, true);
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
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
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
      connectionToast(context);
    }
  }

  getExpenseRequestReject(BuildContext dialogcontext) async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    String url = '${AppColors.baseURL}compensatoryOffAuthorizationRequest/v1/coffApproveRejectAdmin';

    Map req = {"authstatus": 0, "coffMasterID": widget.leaveApplicationId};

    await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
      if (resp.status == 200) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }

        Navigator.pop(context, true);
      } else if (resp.status == sessionTimeout) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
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
      }
      if (mounted) customToast(e.toString());
    });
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
