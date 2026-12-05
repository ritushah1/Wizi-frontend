import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/menu/overtime/ShowOverTimeData_Model.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/common_methods.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../main.dart';
import '../../../../network/network.dart';
import '../../../../responsive_ui/responsive_ui.dart';
import 'package:hrms/models/menu/overtime/OvertimeReqList_Model.dart' as overtime;

class ShowOverTimeData extends StatefulWidget {
  final overtime.Data? data;

  ShowOverTimeData({
    super.key,
    this.data,
  });

  @override
  State<ShowOverTimeData> createState() => _ShowOverTimeDataState();
}

class _ShowOverTimeDataState extends State<ShowOverTimeData> {
  List<ShowDataOverTime> datalist = [];
  bool _loading = false;
  TextEditingController remark = TextEditingController();
  TextEditingController updatetimeinctrl = TextEditingController();
  TextEditingController updatetimeoutctrl = TextEditingController();
  TextEditingController updateovertimeinminctrl = TextEditingController();
  int status = 0;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  var updatedOutDate;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      updatedOutDate = widget.data!.overTimeCalculation!.overTimeOutDateTime;
      await _loadData();
    });
  }

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL +
          "authorizationRequest/v1/getAuthorizationRequestByReferanceIdOvertime/${widget.data!.referenceID}";

      Network().ShowOvertime(url).then((response) {
        if (response.status == 200) {
          if (response.data != null) {
            response.data!.forEach((element) {
              datalist.add(element);
            });
          }
        } else if (response.status == sessionTimeout) {
          if (mounted)
            setState(() {
              _loading = false;
            });
          SessionExpireAlert().show(context);
        }
        if (mounted)
          setState(() {
            _loading = false;
          });
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast("Not able to fetch data");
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
    double width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Overtime Details",
          style: setAppBarStyle(context),
        ),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: SingleChildScrollView(
          child: Stack(
            alignment: Alignment.center,
            children: [
              Column(
                children: [
                  Material(
                    elevation: 5,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: width,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          stops: [0.03, 0.02],
                          colors: [
                            AppColors.primaryColor,
                            Colors.white,
                          ],
                        ),
                        color: Colors.white,
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8.0,
                            offset: Offset(0.0, 5.0),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _getField("assets/images/date.png", "Overtime Date ",
                                "${DateFormat("dd-MM-yyyy").format(DateTime.parse(widget.data!.overTimeCalculation!.overTimeDate.toString()))}"),
                            _getField("assets/images/overtime.png", "Overtime In ",
                                "${formatDateTime(widget.data!.overTimeCalculation!.overTimeInDateTime ?? '')}"),
                            _getField("assets/images/overtime.png", "Overtime Out",
                                "${formatDateTime(widget.data!.overTimeCalculation!.overTimeOutDateTime ?? '')}"),
                            _getField("assets/images/clock.png", "Overtime Min",
                                "${widget.data!.overTimeCalculation!.overTimeHourAndMin ?? ''}"),
                            if (widget.data?.overTimeCalculation?.updateTimeInDateTime != null ||
                                widget.data?.overTimeCalculation?.updateTimeInDateTime != "")
                              _getField("assets/images/overtime.png", "Actual Overtime In",
                                  "${widget.data?.overTimeCalculation?.updateTimeInDateTime == null || widget.data?.overTimeCalculation?.updateTimeInDateTime == "" ? "" : formatDateTime(widget.data!.overTimeCalculation!.updateTimeInDateTime!)}"),
                            if (widget.data?.overTimeCalculation?.updateTimeOutDateTime != null ||
                                widget.data?.overTimeCalculation?.updateTimeOutDateTime != "")
                              _getField("assets/images/overtime.png", "Actual Overtime Out",
                                  "${widget.data?.overTimeCalculation?.updateTimeOutDateTime == null || widget.data?.overTimeCalculation?.updateTimeOutDateTime == "" ? "" : formatDateTime(widget.data!.overTimeCalculation!.updateTimeOutDateTime!)}"),
                            if (widget.data?.overTimeCalculation?.updateOverTimeHourAndMin != null &&
                                widget.data?.overTimeCalculation?.updateOverTimeHourAndMin != "")
                              _getField("assets/images/clock.png", "Actual Overtime Min",
                                  "${widget.data!.overTimeCalculation!.updateOverTimeHourAndMin}"),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.03),
                  Material(
                    borderRadius: BorderRadius.circular(10),
                    elevation: 5,
                    child: Container(
                      width: width,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          stops: [0.03, 0.02],
                          colors: [
                            AppColors.primaryColor,
                            Colors.white,
                          ],
                        ),
                        color: Colors.white,
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8.0,
                            offset: Offset(0.0, 5.0),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.only(left: 20),
                        child: Column(
                          children: [
                            SizedBox(height: height * 0.01),
                            Text(
                              "Auth Criteria : ${widget.data!.authCriteria}",
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                            ),
                            const Divider(thickness: 1.5, endIndent: 10),
                            ListView.builder(
                                itemCount: datalist.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.start,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "Name : ${datalist[index].username}",
                                              style: setTitleStyle(context),
                                            ),
                                            datalist[index].authstatus == 0
                                                ? Container(
                                                    alignment: Alignment.center,
                                                    width: width * 0.2,
                                                    decoration: BoxDecoration(
                                                      borderRadius: BorderRadius.circular(10.0),
                                                      color: Colors.red,
                                                    ),
                                                    child: const Padding(
                                                      padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                                      child: Text(
                                                        "Rejected",
                                                        style: TextStyle(fontSize: 13, color: Colors.white),
                                                      ),
                                                    ),
                                                  )
                                                : datalist[index].authstatus == 1
                                                    ? Container(
                                                        alignment: Alignment.center,
                                                        width: width * 0.2,
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(10.0),
                                                          color: Colors.green,
                                                        ),
                                                        child: const Padding(
                                                          padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                                          child: Text(
                                                            "Approved",
                                                            style: TextStyle(fontSize: 13, color: Colors.white),
                                                          ),
                                                        ),
                                                      )
                                                    : datalist[index].authstatus == 2
                                                        ? Container(
                                                            alignment: Alignment.center,
                                                            width: width * 0.2,
                                                            decoration: BoxDecoration(
                                                              borderRadius: BorderRadius.circular(10.0),
                                                              color: AppColors.primaryColor,
                                                            ),
                                                            child: const Padding(
                                                              padding: EdgeInsets.fromLTRB(10, 8, 10, 8),
                                                              child: Text(
                                                                "Pending",
                                                                style: TextStyle(fontSize: 13, color: Colors.white),
                                                              ),
                                                            ),
                                                          )
                                                        : Container()
                                          ],
                                        ),
                                        if (datalist[index].remarks.toString().isNotEmpty)
                                          Text(
                                            "Remarks : ${datalist[index].remarks == null || datalist[index].remarks == "" ? "" : datalist[index].remarks}",
                                            style: setTitleStyle(context),
                                          )
                                      ],
                                    ),
                                  );
                                }),
                            SizedBox(
                              height: height * 0.03,
                            ),
                            approveRejectButton()
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              Visibility(visible: _loading, child: const CircularProgressIndicator())
            ],
          ),
        ),
      ),
    );
  }

  Widget approveRejectButton() => Visibility(
        visible: widget.data!.authstatus == 2 &&
            widget.data!.overTimeCalculation!.authorizationRequired != 3 &&
            widget.data!.overTimeCalculation!.authorizationRequired != 4,
        child: Padding(
          padding: const EdgeInsets.only(right: 8.0, bottom: 8.0),
          child: Column(
            children: [
              const Divider(thickness: 1.5),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      onPressed: () {
                        updatetimeinctrl.text = "${widget.data!.overTimeCalculation!.overTimeIn}";
                        updatetimeoutctrl.text = "${widget.data!.overTimeCalculation!.overTimeOut}";
                        updateovertimeinminctrl.text = "${widget.data!.overTimeCalculation!.overTimeHourAndMin}";
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (BuildContext context) {
                            return ApproveBox();
                          },
                        );
                      },
                      icon: const Icon(Icons.check),
                      label: Text(
                        "Approve",
                        style: setButtonTextStyle(context),
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusDirectional.circular(20),
                      ),
                    ),
                    onPressed: () {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return rejectBox();
                          },
                        );
                      });
                    },
                    label: Text(
                      "Reject ",
                      style: setButtonTextStyle(context),
                    ),
                    icon: const Icon(Icons.close),
                  )
                ],
              ),
            ],
          ),
        ),
      );

  Widget _getField(String image, String title, String value) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.015,
        vertical: MediaQuery.of(context).size.height * 0.01,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            image,
            width: MediaQuery.of(context).size.width * 0.05,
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
          Text(
            "$value",
            style: setTitleStyle(context),
            overflow: TextOverflow.fade,
          ),
        ],
      ),
    );
  }

  String formatDateTime(String dateTimeString) {
    try {
      DateTime dateTime = DateTime.parse(dateTimeString).toLocal();
      // dateTime = dateTime.add(Duration(hours: 5, minutes: 30));

      // Format the time with AM/PM
      String formattedDateTime = DateFormat('dd-MM-yyyy hh:mm a').format(dateTime);

      return formattedDateTime;
    } catch (e) {
      // Handle the exception (e.g., provide a default value)
      print("Error parsing date: $e");
      return "Invalid Date";
    }
  }

  Widget rejectBox() {
    return AlertDialog(
      shape: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "Reject",
            style: setAppBarStyle(context),
          ),
          IconButton(
            onPressed: () {
              Navigator.pop(context);
              remark.clear();
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              KFormField(
                controller: remark,
                label: "Remarks",
              ),
              SizedBox(height: MediaQuery.of(context).size.height * 0.02),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.07,
                width: MediaQuery.of(context).size.width * 0.35,
                child: CustomButton(
                  onPressed: () async {
                    setState(() {
                      status = 0;
                    });
                    await _loadReq();
                    Map data = {
                      'isDataChange': true,
                    };
                    Navigator.pop(context, data);
                  },
                  title: '  Submit',
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget ApproveBox() {
    String originalUpdateTimeOut = widget.data!.overTimeCalculation!.overTimeOut ?? "";
    updatetimeinctrl.text = widget.data!.overTimeCalculation!.overTimeIn ?? "";
    updatetimeoutctrl.text = originalUpdateTimeOut;

    updateovertimeinminctrl.addListener(() {
      String inputValue = updateovertimeinminctrl.text;
      if (inputValue.isNotEmpty) {
        int updateOvertimeMin = int.tryParse(inputValue) ?? 0;
        DateTime timeIn = DateFormat('h:mm a').parse(updatetimeinctrl.text);
        DateTime updatedTimeOut = timeIn.add(Duration(minutes: updateOvertimeMin)); // add minutes into out time
        updatedOutDate = widget.data!.overTimeCalculation!.overTimeOutDateTime;
        updatetimeoutctrl.text = DateFormat('h:mm a').format(updatedTimeOut); // Set overtime out minutes

        //Set Out Overtime in millisecond
        if (widget.data!.overTimeCalculation!.overTimeHourAndMin != updateovertimeinminctrl.text) {
          DateTime originalDate = DateTime.parse(widget.data!.overTimeCalculation!.overTimeInDateTime!).toLocal();
          int minutesToAdd = int.tryParse(updateovertimeinminctrl.text) ?? 0;
          DateTime updatedDate = originalDate.add(Duration(minutes: minutesToAdd));
          updatedOutDate = updatedDate.millisecondsSinceEpoch;
        }
      } else {
        updatetimeoutctrl.text = originalUpdateTimeOut;
        updatedOutDate = widget.data!.overTimeCalculation!.overTimeOutDateTime;
      }
    });

    return Center(
      child: SingleChildScrollView(
        child: AlertDialog(
          shape: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Approve",
                style: setAppBarStyle(context),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                  remark.clear();
                },
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          actions: [
            Form(
              key: _formKey,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    KFormField(
                      readOnly: true,
                      controller: updatetimeinctrl,
                      label: "Update Time In *",
                      validator: (String? val) {
                        if (val!.isEmpty) {
                          return "This field is required";
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    KFormField(
                      readOnly: true,
                      controller: updatetimeoutctrl,
                      label: "Update Time Out *",
                      validator: (String? val) {
                        if (val!.isEmpty) {
                          return "This field is required";
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    KFormField(
                      controller: updateovertimeinminctrl,
                      label: "Update Over Time Min *",
                      inputFormatters: <TextInputFormatter>[
                        FilteringTextInputFormatter.digitsOnly,
                      ],
                      inputType: TextInputType.number,
                      validator: (String? val) {
                        if (val!.isEmpty) {
                          return "This field is required";
                        } else {
                          return null;
                        }
                      },
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    KFormField(
                      controller: remark,
                      label: "Remarks",
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                    Container(
                      alignment: Alignment.centerRight,
                      height: MediaQuery.of(context).size.height * 0.07,
                      width: MediaQuery.of(context).size.width * 0.35,
                      child: CustomButton(
                        onPressed: () async {
                          FocusScope.of(context).unfocus();
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              _loading = true;
                              status = 1;
                            });
                            await _loadReq();
                            Map data = {
                              'isDataChange': true,
                            };
                            Navigator.pop(context, data);
                          }
                        },
                        title: '  Submit',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _loadReq() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = AppColors.baseURL + "authorizationRequest/v1/authorizationacceptrejectovertime";

      Map? req;

      if (status == 1) {
        // Parse the time string into a DateTime object

        req = {
          "AuthorizationRequestId": widget.data!.authorizationRequestId,
          "authstatus": status,
          "remarks": remark.text ?? "",
          "ReferenceID": widget.data!.referenceID,
          "UpdateTimeIn": widget.data!.overTimeCalculation!.overTimeIn,
          "UpdateTimeOut": updatetimeoutctrl.text,
          "UpdateTimeInDateTime": widget.data!.overTimeCalculation!.overTimeInDateTime!,
          "UpdateTimeOutDateTime": updatedOutDate,
          "UpdateOverTimeHourAndMin": updateovertimeinminctrl.text,
          paramCompanyMasterId: widget.data!.overTimeCalculation!.companyMasterID,
          "createBy": userId
        };
      } else {
        req = {
          "AuthorizationRequestId": widget.data!.authorizationRequestId,
          "ReferenceID": widget.data!.referenceID,
          "authstatus": status,
          paramCompanyMasterId: widget.data!.overTimeCalculation!.companyMasterID,
          "createBy": userId,
          "remarks": remark.text ?? ""
        };
      }
      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          Navigator.pop(context);
          setState(() {
            _loading = true;
          });
          customToast(resp.message.toString());
          datalist.clear();
          await _loadData();
          if (mounted)
            setState(() {
              _loading = false;
            });
        } else if (resp.status == sessionTimeout) {
          if (mounted)
            setState(() {
              _loading = false;
            });
          if (mounted) customToast(resp.message.toString());
          Navigator.pop(context);

          SessionExpireAlert().show(context);
        } else {
          if (mounted)
            setState(() {
              _loading = false;
            });
          if (mounted) customToast(resp.message.toString());

          Navigator.pop(context);
        }
      }).catchError((e) {
        if (mounted)
          setState(() {
            _loading = false;
          });
        if (mounted) customToast(e.toString());
        if (mounted) Navigator.pop(context);
      });
    } else {
      connectionToast(context);
    }
  }
}
