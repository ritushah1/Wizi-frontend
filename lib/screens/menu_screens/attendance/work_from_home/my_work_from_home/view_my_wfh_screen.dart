import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:provider/provider.dart';
import '../../../../../base/app_colors.dart';
import '../../../../../base/common_methods.dart';
import '../../../../../base/constants.dart';
import '../../../../../base/session_expire_alert.dart';
import '../../../../../main.dart';
import '../../../../../network/network.dart';
import '../../../../../provider/permission/field_visibility_provider.dart';
import '../../../../../responsive_ui/responsive_ui.dart';
import 'models/view_wfh_model.dart';

class ViewWFHScreen extends StatefulWidget {
  final bool fromAuth;
  final String leaveApplicationId;
  final String? authId;

  const ViewWFHScreen({
    super.key,
    required this.leaveApplicationId,
    this.authId,
    this.fromAuth = false,
  });

  @override
  State<ViewWFHScreen> createState() => _ViewWFHScreenState();
}

class _ViewWFHScreenState extends State<ViewWFHScreen> {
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
    String url = AppColors.baseURL + "workFromHomeAuthorization/v1/view/" + "${widget.leaveApplicationId}";
    await Network.getRequest<ViewWfhModel>(
      url: url,
      fromJson: (json) => ViewWfhModel.fromJson(json),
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
      if (mounted)
        setState(() {
          _loading = false;
        });
      customToast(AppColors.baseError);
    });
  }

  bool attachmentLoading = false;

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
                                              "${formatIndianDateAndTime(viewModelData?.createdAt)}",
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
                                            "${viewModelData?.userMaster?.displayName ?? ''}",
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
                                            "${getEmployeeCode(viewModelData?.userMaster)}",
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
                                              getEmployeeBranch(viewModelData?.userMaster),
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
                                                getEmployeeDepartment(viewModelData?.userMaster),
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
                                                getEmployeeDesignation(viewModelData?.userMaster),
                                                style: setTitleStyle(context),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    const SizedBox(height: 3),
                                    Text(
                                      "Remark : ${viewModelData?.remark ?? ''}",
                                      style: setTitleStyle(context),
                                    ),
                                    const SizedBox(height: 8),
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
                                                  "${convertYYYYToDD(viewModelData?.fromDate)}",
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
                                                  "${convertYYYYToDD(viewModelData?.toDate)}",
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
                                                  "${viewModelData?.dayType}",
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
                                                  "${viewModelData?.workFromHomeDays}",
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
                                              "${viewModelData?.authorizationCriteriaMaster?.authorizationCriteria ?? ''}",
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
                                      itemCount: viewModelData?.workFromHomeAuthorizations?.length,
                                      itemBuilder: (BuildContext context, int index) {
                                        var authData = viewModelData?.workFromHomeAuthorizations?[index];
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
                                                          side: BorderSide(color: getStatusColor(authData?.authStatus)),
                                                        ),
                                                        onPressed: () {},
                                                        child: Text(
                                                          getStatus(authData?.authStatus),
                                                          style: TextStyle(color: getStatusColor(authData?.authStatus)),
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
                                                        "Authorizer:\n${authData?.userMaster?.displayName ?? ''}",
                                                        style: setTitleStyle(context),
                                                      ),
                                                      SizedBox(
                                                        height: 4,
                                                      ),
                                                      if (getStatus(authData?.authStatus) != 'Pending')
                                                        Text(
                                                          "${getStatus(authData?.authStatus)} On: ${formatIndianDateAndTime(authData?.updatedAt)}",
                                                          style: setTitleStyle(context),
                                                        ),
                                                      if (authData?.remark != null && authData?.remark != '')
                                                        Text(
                                                          "Remark: ${authData?.remark ?? ''}",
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
                    if (widget.fromAuth)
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
                                            _acceptDialog(context);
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
                                            _rejectDialog(context);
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

  Future<void> _acceptDialog(
    BuildContext context,
  ) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, dialogState) => AlertDialog(
            title: const Text("Approve Request"),
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("Are you sure ?"),
                TextFormField(
                  controller: acceptCtrl,
                  minLines: 1,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Remark',
                    contentPadding: EdgeInsets.only(top: 20),
                  ),
                ),
              ],
            ),
            actions: _loading
                ? [const Center(child: CircularProgressIndicator())]
                : <Widget>[
                    // No Button
                    TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      child: const Text('No'),
                      onPressed: () {
                        Navigator.of(context).pop();
                        acceptCtrl.clear();
                      },
                    ),
                    // Yes Button
                    TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      child: const Text('Yes'),
                      onPressed: () async {
                        FocusScope.of(context).unfocus();
                        if (mounted) {
                          setState(() {
                            _loading = true;
                          });
                        }
                        dialogState(() {});
                        var result = await checkConnectivity();
                        if (result) {
                          getExpenseRequestAccept(context);
                        } else {
                          if (mounted) {
                            setState(() {
                              _loading = false;
                            });
                          }
                          Navigator.of(context).pop();
                          connectionToast(context);
                        }
                      },
                    ),
                  ],
          ),
        );
      },
    );
  }

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  Future<void> _rejectDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, dialogState) => AlertDialog(
            title: const Text("Reject Request"),
            content: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Are you sure ?"),
                  TextFormField(
                    controller: rejectCtrl,
                    minLines: 1,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      hintText: 'Remark *',
                      contentPadding: EdgeInsets.only(top: 20),
                    ),
                    validator: (String? args) {
                      if (args!.isEmpty || rejectCtrl.text.trim().isEmpty) {
                        return 'This field is required';
                      } else {
                        return null;
                      }
                    },
                  ),
                ],
              ),
            ),
            actions: _loading
                ? [const Center(child: CircularProgressIndicator())]
                : [
                    // No Button
                    TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      child: const Text('No'),
                      onPressed: () {
                        Navigator.of(context).pop();
                        rejectCtrl.clear();
                      },
                    ),
                    // Yes Button
                    TextButton(
                      style: TextButton.styleFrom(
                        textStyle: Theme.of(context).textTheme.labelLarge,
                      ),
                      child: const Text('Yes'),
                      onPressed: () async {
                        FocusScope.of(context).unfocus();
                        if (_formKey.currentState!.validate()) {
                          if (mounted) {
                            setState(() {
                              _loading = true;
                            });
                          }
                          dialogState(() {});
                          var result = await checkConnectivity();
                          if (result) {
                            getExpenseRequestReject(context);
                          } else {
                            if (mounted) {
                              setState(() {
                                _loading = false;
                              });
                            }
                            Navigator.of(context).pop();
                            connectionToast(context);
                          }
                        }
                      },
                    ),
                  ],
          ),
        );
      },
    );
  }

  TextEditingController acceptCtrl = TextEditingController();
  TextEditingController rejectCtrl = TextEditingController();

  getExpenseRequestAccept(BuildContext dialogcontext) async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      String url = '${AppColors.baseURL}workFromHomeAuthorization/v1/statusupdate';

      Map req = {"authStatus": 1, "remark": acceptCtrl.text, "id": widget.authId};

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          if (mounted) {
            setState(() {
              _loading = false;
            });
          }
          Navigator.of(dialogcontext).pop();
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

    String url = '${AppColors.baseURL}workFromHomeAuthorization/v1/statusupdate';

    Map req = {"authStatus": '0', "remark": rejectCtrl.text, "id": widget.authId};

    await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
      if (resp.status == 200) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }

        Navigator.of(dialogcontext).pop();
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

  String getEmployeeCode(dynamic details) {
    UserMaster? userMaster = details is UserMaster ? details : null;
    if (userMaster == null ||
        userMaster.employeeJoiningDetails == null ||
        userMaster.employeeJoiningDetails!.isEmpty ||
        userMaster.employeeJoiningDetails?.first.employeeCode == null ||
        userMaster.employeeJoiningDetails?.first.employeeCode.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeJoiningDetails!.first.employeeCode!;
    }
  }

  String getEmployeeBranch(dynamic details) {
    UserMaster? userMaster = details is UserMaster ? details : null;

    if (userMaster == null ||
        userMaster.employeeBranches == null ||
        userMaster.employeeBranches!.isEmpty ||
        userMaster.employeeBranches?.first.branchMaster == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName == null ||
        userMaster.employeeBranches?.first.branchMaster?.branchName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeBranches!.first.branchMaster!.branchName!;
    }
  }

  String getEmployeeDesignation(dynamic details) {
    UserMaster? userMaster = details is UserMaster ? details : null;

    if (userMaster == null ||
        userMaster.employeeDesignations == null ||
        userMaster.employeeDesignations!.isEmpty ||
        userMaster.employeeDesignations?.first.designation == null ||
        userMaster.employeeDesignations?.first.designation?.designationName == null ||
        userMaster.employeeDesignations?.first.designation?.designationName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDesignations!.first.designation!.designationName!;
    }
  }

  String getEmployeeDepartment(dynamic details) {
    UserMaster? userMaster = details is UserMaster ? details : null;

    if (userMaster == null ||
        userMaster.employeeDepartments == null ||
        userMaster.employeeDepartments!.isEmpty ||
        userMaster.employeeDepartments?.first.department == null ||
        userMaster.employeeDepartments?.first.department?.departmentName == null ||
        userMaster.employeeDepartments?.first.department?.departmentName.toString().trim() == '') {
      return '';
    } else {
      return userMaster.employeeDepartments!.first.department!.departmentName!;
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
