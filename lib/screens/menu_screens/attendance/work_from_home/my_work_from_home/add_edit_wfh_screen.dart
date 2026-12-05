import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/permission_const.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:hrms/main.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/provider/permission/permission_provider.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../../models/base_model.dart';
import 'models/my_wfh_edit_model.dart';

class AddWFHScreen extends StatefulWidget {
  final bool isEdit;
  final String? id;
  final String? date;

  const AddWFHScreen({
    super.key,
    this.isEdit = false,
    this.id,
    this.date,
  });

  @override
  State<AddWFHScreen> createState() => _AddWFHScreenState();
}

class _AddWFHScreenState extends State<AddWFHScreen> {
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
        leaveList.first.fromDate = DateTime.parse(widget.date.toString());
        leaveList.first.toDate = DateTime.parse(widget.date.toString());
      }
      for (var i = 0; i < leaveList.length; i++) {
        leaveList[i].days = daysBetween(leaveList[i].fromDate, leaveList[i].toDate).toString();
      }
      var result = await checkConnectivity();
      if (result) {
        if (widget.isEdit) {
          await _loadData();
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

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "workFromHome/v1/edit/${widget.id}";

      await Network.getRequest<MyWfhEditModel>(
        url: url,
        fromJson: (json) => MyWfhEditModel.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          Data? editOdData = resp.data;
          if (editOdData != null) {
            LeaveListData leave = LeaveListData();
            leave.fromDate = DateTime.parse(editOdData.fromDate!);
            leave.toDate = DateTime.parse(editOdData.toDate!);
            leave.reason.text = editOdData.remark ?? '';
            leave.days = editOdData.workFromHomeDays ?? "0";
            leave.dropdownvalue = editOdData.dayType ?? '';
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
          widget.isEdit ? "Edit Work From Home Application" : "Add Work From Home Application",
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
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "From",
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
                                    child: IntrinsicHeight(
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
                                          Text(
                                            DateFormat('dd-MM-yyyy').format(leaveData.fromDate),
                                            style: setTitleStyle(context),
                                          ),
                                          const VerticalDivider(color: Colors.grey),
                                          DropdownButtonHideUnderline(
                                            child: DropdownButton(
                                              // Initial Value
                                              value: leaveData.dropdownvalue,
                                              style: setTeamTextStyle(context),
                                              // Down Arrow Icon
                                              icon: const Icon(Icons.keyboard_arrow_down),

                                              // Array list of items
                                              items: items.map((String items) {
                                                return DropdownMenuItem(
                                                  value: items,
                                                  child: Text(
                                                    items,
                                                    style: setTitleStyle(context),
                                                  ),
                                                );
                                              }).toList(),
                                              onChanged: (String? newValue) {
                                                setState(() {
                                                  leaveData.dropdownvalue = newValue!;
                                                  leaveData.toDate = leaveData.fromDate;
                                                  if (leaveData.dropdownvalue == 'First Half' ||
                                                      leaveData.dropdownvalue == 'Second Half') {
                                                    leaveData.days = '0.5';
                                                  } else {
                                                    leaveData.days = '1';
                                                  }
                                                });
                                              },
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 5.0),
                              Visibility(
                                visible: leaveData.dropdownvalue == "Full Day",
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      "To",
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
                                      child: IntrinsicHeight(
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              onPressed: () {
                                                _selecttoDate(context, index);
                                              },
                                              icon: const Icon(
                                                Icons.date_range,
                                              ),
                                            ),
                                            Text(
                                              DateFormat('dd-MM-yyyy').format(leaveData.toDate),
                                              style: setTitleStyle(context),
                                            ).marginOnly(right: 20),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 5.0),
                              Text(
                                "No of days",
                                style: setTitleStyle(context),
                              ),
                              TextFormField(
                                readOnly: true,
                                controller: TextEditingController(text: leaveData.days),
                                style: setTitleStyle(context),
                              ),
                              const SizedBox(height: 10.0),
                              TextFormField(
                                controller: leaveData.reason,
                                style: setTitleStyle(context),
                                decoration: InputDecoration(
                                  labelText: "Remark *",
                                  labelStyle: setTeamTextStyle(context),
                                  hintText: "Enter Reason",
                                  hintStyle: setTitleStyle(context),
                                  errorStyle: setErrorTextStyle(context),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Remark is required';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 10.0),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Center(
                                    child: ElevatedButton(
                                      onPressed: _loading
                                          ? () {}
                                          : () async {
                                              if (leaveList.isNotEmpty) {
                                                if (_formKey.currentState!.validate()) {
                                                  if (validation()) {
                                                    if (widget.isEdit) {
                                                      _editApiCall();
                                                    } else {
                                                      _addApiCall();
                                                    }
                                                  }
                                                }
                                              }
                                            },
                                      child: Text(
                                        widget.isEdit ? "Update" : "Submit",
                                        style: setButtonTextStyle(context),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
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
        context: context, initialDate: leaveData.fromDate, firstDate: DateTime(2015), lastDate: DateTime(2050));
    if (pickedDate != null && pickedDate != leaveData.fromDate) {
      setState(() {
        leaveData.fromDate = pickedDate;
        if (leaveData.dropdownvalue == 'First Half' || leaveData.dropdownvalue == 'Second Half') {
          leaveData.toDate = leaveData.fromDate;
          leaveData.days = '0.5';
        } else {
          leaveData.days = daysBetween(leaveData.fromDate, leaveData.toDate).toString();
        }

        if (double.parse(leaveData.days) < 0) {
          leaveData.days = '0';
        }
      });
    }
  }

  Future<void> _selecttoDate(BuildContext context, int index) async {
    LeaveListData leaveData = leaveList[index];

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: leaveData.toDate,
      firstDate: DateTime(
        2015,
      ),
      lastDate: DateTime(
        2050,
      ),
    );
    if (pickedDate != null && pickedDate != leaveData.toDate) {
      setState(() {
        leaveData.toDate = pickedDate;
        leaveData.days = daysBetween(leaveData.fromDate, leaveData.toDate).toString();
        if (int.parse(leaveData.days) < 0) {
          leaveData.days = '0';
        }
      });
    }
  }

  var items = [
    'Full Day',
    'First Half',
    'Second Half',
  ];

  bool validation() {
    var reply = false;
    for (var i = 0; i < leaveList.length; i++) {
      LeaveListData leaveData = leaveList[i];

      bool value = double.parse(leaveData.days) < 0;
      DateTime FormattedFromDate = DateFormat('yyyy-MM-dd').parse(leaveData.fromDate.toString());
      DateTime FormattedToDate = DateFormat('yyyy-MM-dd').parse(leaveData.toDate.toString());
      if (FormattedFromDate.isAfter(FormattedToDate) && leaveData.dropdownvalue == items[0]) {
        customToast('Please Select Valid From Date');
        reply = false;
      } else if (leaveData.days == "0") {
        customToast('Please enter valid Leave Days');
        reply = false;
      } else if (value) {
        customToast('Please enter valid Leave Days');
        reply = false;
      } else {
        reply = true;
      }
    }
    return reply;
  }

  Future _addApiCall() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "workFromHome/v1/add";
      LeaveListData leave = leaveList.first;

      Map req = {
        "fromDate": DateFormat('yyyy-MM-dd').format(leave.fromDate).toString(),
        "toDate": leave.dropdownvalue == "Full Day"
            ? DateFormat('yyyy-MM-dd').format(leave.toDate).toString()
            : DateFormat('yyyy-MM-dd').format(leave.fromDate).toString(),
        "workFromHomeDays": leave.days,
        "remark": leave.reason.text,
        "dayType": leave.dropdownvalue,
      };
      await Network.postRequestWithOtherStatus<BaseModel>(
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
      String url = AppColors.baseURL + "workFromHome/v1/update/${widget.id}";
      LeaveListData leave = leaveList.first;
      Map req = {
        "fromDate": DateFormat('yyyy-MM-dd').format(leave.fromDate).toString(),
        "toDate": leave.dropdownvalue == "Full Day"
            ? DateFormat('yyyy-MM-dd').format(leave.toDate).toString()
            : DateFormat('yyyy-MM-dd').format(leave.fromDate).toString(),
        "workFromHomeDays": leave.days,
        "remark": leave.reason.text,
        "dayType": leave.dropdownvalue
      };
      await Network.putRequestWithOtherStatus<BaseModel>(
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
