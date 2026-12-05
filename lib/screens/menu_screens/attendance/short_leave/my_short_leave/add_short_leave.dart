import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:hrms/base/permission_const.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import '../../../../../models/base_model.dart';
import '../../../../../models/menu/attendance/short_leave/sl_edit_model.dart';

class AddShortLeave extends StatefulWidget {
  final bool isEdit;
  final String? leaveId;
  final String? date;

  const AddShortLeave({
    super.key,
    this.isEdit = false,
    this.leaveId,
    this.date,
  });

  @override
  State<AddShortLeave> createState() => _AddShortLeaveState();
}

class LeaveListData {
  DateTime date = DateTime.now();
  TextEditingController reason = TextEditingController();
}

class _AddShortLeaveState extends State<AddShortLeave> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _loading = false;
  List<LeaveListData> leaveList = [LeaveListData()];

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      if (widget.date != null && widget.date.toString().trim() != '') {
        leaveList.first.date = DateTime.parse(widget.date.toString());
      }

      var result = await checkConnectivity();
      if (result) {
        if (widget.isEdit) {
          await _loadEditData();
        }
        setState(() {
          _loading = false;
        });
      } else {
        setState(() {
          _loading = false;
        });
        connectionToast(context);
      }
    });
  }

  _loadEditData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String url = AppColors.baseURL + "userShortLeave/v1/getById/${widget.leaveId}";

      await Network.getRequest<ShortLeaveEditModel>(
        url: url,
        fromJson: (json) => ShortLeaveEditModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          Data? editOdData = resp.data;
          if (editOdData != null) {
            LeaveListData leave = LeaveListData();
            leave.date = DateTime.parse(editOdData.date!);
            leave.reason.text = editOdData.remarks ?? '';
            leaveList.first = leave;
          }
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
          if (mounted) customToast(AppColors.baseError);
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isEdit ? "Edit Short Leave Application" : "Add Short Leave Application",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
      ),
      body: Stack(
        children: [
          Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: height * 0.01,
                  ),
                  ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: leaveList.length,
                      itemBuilder: (BuildContext context, int index) {
                        LeaveListData leaveData = leaveList[index];
                        return Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 15.0,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 15.0,
                            vertical: 10.0,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              12.0,
                            ),
                            border: Border.all(
                              color: AppColors.primaryColor,
                              width: 1,
                            ),
                            color: Colors.white,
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
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Date *",
                                    style: setTitleStyle(context),
                                  ),
                                  const SizedBox(height: 5.0),
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(
                                        8,
                                      ),
                                      border: Border.all(
                                        color: AppColors.primaryColor,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        IconButton(
                                          onPressed: () {
                                            _selectDate(context, index);
                                          },
                                          icon: const Icon(
                                            Icons.date_range,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(right: 12.0),
                                          child: Text(
                                            DateFormat('dd-MM-yyyy').format(leaveData.date),
                                            style: setTitleStyle(context),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10.0),
                              TextFormField(
                                controller: leaveData.reason,
                                style: setTitleStyle(context),
                                decoration: InputDecoration(
                                  labelText: "Reason",
                                  labelStyle: setTeamTextStyle(context),
                                  hintText: "Enter Reason",
                                  hintStyle: setTitleStyle(context),
                                  errorStyle: setErrorTextStyle(context),
                                ),
                              ),
                              const SizedBox(height: 10.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Center(
                                    child: ElevatedButton(
                                      onPressed: _loading
                                          ? null
                                          : () async {
                                              if (leaveList.isNotEmpty) {
                                                if (_formKey.currentState!.validate()) {
                                                  if (widget.isEdit) {
                                                    _editApiCall();
                                                  } else {
                                                    _addApiCall();
                                                  }
                                                }
                                              }
                                            },
                                      child: Text(
                                        widget.isEdit ? "Update Leave" : "Submit Leave",
                                        style: setButtonTextStyle(context),
                                      ),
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
          ),
          Visibility(
              visible: _loading,
              child: SizedBox(
                height: MediaQuery.of(context).size.height,
                width: MediaQuery.of(context).size.width,
                child: const Center(
                  child: CircularProgressIndicator(),
                ),
              ))
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context, int index) async {
    LeaveListData leaveData = leaveList[index];

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: leaveData.date,
      firstDate: DateTime(2015),
      lastDate: DateTime(2050),
    );
    if (pickedDate != null && pickedDate != leaveData.date) {
      setState(() {
        leaveData.date = pickedDate;
      });
    }
  }

  Future _addApiCall() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      var prefUserid = prefs.getString('userid');
      String cmpId = prefs.getInt("companyId").toString();

      String url = AppColors.baseURL + "userShortLeave/v1/add";
      LeaveListData leave = leaveList.first;
      Map req = {
        "userMasterIDs": [prefUserid],
        "date": DateFormat('yyyy-MM-dd').format(leave.date).toString(),
        "remarks": leave.reason.text,
      };

      await Network.postRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          customToast('${resp.message}');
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
          customToast('${resp.message}');
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  Future _editApiCall() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      var prefUserid = prefs.getString('userid');
      String cmpId = prefs.getInt("companyId").toString();

      String url = AppColors.baseURL + "userShortLeave/v1/update/${widget.leaveId}";
      LeaveListData leave = leaveList.first;
      Map req = {
        "userMasterIDs": [prefUserid],
        "date": DateFormat('yyyy-MM-dd').format(leave.date).toString(),
        "remarks": leave.reason.text,
      };
      await Network.putRequest<BaseModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => BaseModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          customToast('${resp.message}');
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
          customToast('${resp.message}');
        }
      }).catchError((e) {
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }
}
