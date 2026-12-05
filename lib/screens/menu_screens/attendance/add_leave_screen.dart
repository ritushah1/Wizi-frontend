import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import '../../../custom_widgets/file_picker_widget.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/models/LeaveType.dart';
import 'package:hrms/models/leaveDataModel.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import 'package:hrms/screens/menu_screens/attendance/view_image_screen.dart';
import '../../../base/app_colors.dart';
import '../../../base/common_methods.dart';
import '../../../base/constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../../main.dart';
import '../../../models/menu/master/employee_master/emp_leave_policy/available_leave_bal_model.dart' as av;
import '../../../network/network.dart';
import '../../home_screen.dart';
import '../../misc/notification_screen.dart';
import 'package:hrms/models/menu/master/employee_master/emp_leave_policy/emp_leave_policy.dart' as te;

class AddLeavePage extends StatefulWidget {
  final bool isFromDailyAttendance;
  final String? userId;
  final String? companyId;
  final String? userName;
  final String? date;

  const AddLeavePage({
    super.key,
    this.isFromDailyAttendance = false,
    this.userId,
    this.companyId,
    this.userName,
    this.date,
  });

  @override
  State<AddLeavePage> createState() => _AddLeavePageState();
}

class _AddLeavePageState extends State<AddLeavePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  List<DateTime> fromDate = [DateTime.now()];
  List<DateTime> toDate = [DateTime.now()];
  bool _loading = false;
  String name = "";
  LeaveData leaveData = LeaveData();
  int leaveIndex = 1;
  String id = "";
  bool isEdit = false;
  var arg = {};
  List<LeaveType> leaveTypeList = [];
  List<LeaveType> altLeaveTypeList = [];
  List<TextEditingController> days = [];
  List<TextEditingController> reason = [];
  List<dynamic> attachment = [];
  List<bool> attachmentFromCamera = [];
  List<TextEditingController> attachmentName = [];
  List<bool> attachmentReq = [];
  List<List<String>> optionalHolidayDate = [[]];
  List<String> dropdownvalue = ['Full Day'];
  List<int> dropdownvalue1 = [0];
  List<String> dropdownvalue2 = ["Full Day"];
  final regExp = RegExp(r'[\^$*.\[\]{}()?\-"!@#%&/\,><:;_~`+='
      "'"
      ']');
  int removeFile = 0;
  var inputDays = [];

  bool checkLeaveType = false;
  List<LeaveListDataModel> leaveList = [LeaveListDataModel()];

  @override
  void initState() {
    super.initState();
    setState(() {
      _loading = true;
    });
    for (var i = 0; i < leaveIndex; i++) {
      days.add(TextEditingController(text: daysBetween(fromDate[i], toDate[i]).toString()));
      reason.add(TextEditingController());
      attachmentName.add(TextEditingController());
      attachmentReq.add(false);
      attachment.add('');
      attachmentFromCamera.add(false);
      reason.add(TextEditingController());
      fromDate[i] = DateTime.now();
      toDate[i] = DateTime.now();
    }
    if (widget.date != null && widget.date.toString().trim() != '') {
      fromDate.first = DateTime.parse(widget.date.toString());
      toDate.first = DateTime.parse(widget.date.toString());
    }
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      arg = ModalRoute.of(context)!.settings.arguments! as Map;
      isEdit = arg['isEdit'];
      if (!widget.isFromDailyAttendance) {
        await getLeavePolicy();
      }
      await _getOptionalLeaveDates();
      await getLeaveType();
      await getAvailableLeaveBal();
      await callOptionHoliday(fromDate[0], toDate[0], 0);
      checkRequiredAttachment(0);
      SharedPreferences prefs = await SharedPreferences.getInstance();
      if (widget.isFromDailyAttendance) {
        name = widget.userName ?? "";
      } else {
        name = "${prefs.getString("user_fname")!} ${prefs.getString("user_lname")!}";
      }
      setState(() {
        _loading = false;
      });
    });
  }

  List<te.Data> leaveDataList = [];
  List<av.Data> availableLeaveBalList = [];

  getLeavePolicy() async {
    setState(() {
      _loading = true;
    });

    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      String url = "${AppColors.baseURL}empLeavePolicy/v1/getEmpLeavePolicyByUserId/$userId";

      await Network.getRequest<te.EmpLeavePolicyModel>(
        url: url,
        fromJson: (json) => te.EmpLeavePolicyModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          leaveDataList.clear();

          resp.data?.forEach((element) {
            leaveDataList.add(element);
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(e.toString());
        }
      });
    } else {
      setState(() {
        _loading = false;
      });

      connectionToast(context);
    }
  }

  num totalLeaveBalance = 0;
  Future<void> getAvailableLeaveBal() async {
    setState(() => _loading = true);

    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userId = prefs.getString("userid");
    int? companyId = prefs.getInt('companyId');

    String url =
        "${AppColors.baseURL}userleave/v1/getUserLeaveBalance?companyMasterID=${companyId}&userMasterID=${userId}";

    try {
      var resp = await Network.getRequest<av.AvailableLeaveBalModel>(
        url: url,
        fromJson: (json) => av.AvailableLeaveBalModel.fromJson(json),
      );

      if (resp.status == 200) {
        setState(() {
          availableLeaveBalList = resp.data ?? [];
          totalLeaveBalance = calculateTotalBalance();
          _loading = false;
        });
      } else if (resp.status == sessionTimeout) {
        setState(() => _loading = false);
        SessionExpireAlert().show(context);
      } else {
        setState(() => _loading = false);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _loading = false);
        customToast(e.toString());
      }
    }
  }

  num calculateTotalBalance() {
    return availableLeaveBalList.fold(0, (sum, e) => sum + (e.balance ?? 0));
  }

  List<String> optionalLeaveList = [];

  _getOptionalLeaveDates() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? UserId = prefs.getString("userid");
      String url = '${AppColors.baseURL}userleave/v1/getOptionalLeaveByUserId?userMasterID=$UserId';
      await Network().getOptionalLeave(url).then((response) {
        if (response.status == 200) {
          optionalLeaveList.clear();
          response.data!.forEach((element) {
            optionalLeaveList.add(element.date!);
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
          customToast("Not able to Leave Data");
        }
      });
    } else {
      connectionToast(context);
    }
  }

  getLeaveType() async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      int? companyId = prefs.getInt('companyId');
      String? userId = prefs.getString("userid");

      String url = "${AppColors.baseURL}$leaveTypesByUserDropdownUrl";

      Map req = {
        "companyMasterID": widget.companyId ?? companyId,
        "userMasterID": widget.userId ?? userId,
      };
      await Network().getLeaveType(url, jsonEncode(req)).then((resp) async {
        if (resp.status == 200) {
          LeaveType? optionalLeave;
          bool optionalLeavePresent = false;
          leaveTypeList.clear();
          altLeaveTypeList.clear();
          resp.data!.forEach((element) {
            if (element.leaveid.toString() == '24') {
              optionalLeavePresent = true;
              optionalLeave = element;
            }
            if (element.leaveid.toString() != '24') {
              leaveTypeList.add(element);
              altLeaveTypeList.add(element);
            }
          });
          if (optionalLeave != null && optionalLeavePresent) {
            leaveTypeList.add(optionalLeave!);
          }
          if (isEdit) {
            id = arg['id'];
            await getLeaveData();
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
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _loading = false;
          });
          customToast(e.toString());
        }
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  getLeaveData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + getLeave + id;

      await Network().getLeave(url).then((resp) {
        if (resp.status == 200) {
          setState(() {
            leaveData = resp.data!;
            fromDate[0] = leaveData.fromDate!;
            toDate[0] = leaveData.toDate!;
            days[0].text = leaveData.leaveDays!;
            dropdownvalue[0] = leaveData.dayType!;
            attachmentName[0].text = '';
            attachment[0] = '';
            attachmentFromCamera.add(false);
            for (var i = 0; i < leaveTypeList.length; i++) {
              if (leaveTypeList[i].leavetran.toString() == leaveData.leaveTranId) {
                dropdownvalue1[0] = i;
              }
            }
            reason[0].text = leaveData.remark!;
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
        if (mounted) customToast(e.toString());
      });
    } else {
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
          isEdit == true ? "Edit Leave" : "Apply Leave",
          style: setAppBarStyle(context),
        ),
        centerTitle: true,
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationScreen(fromNotification: false),
                    ),
                  ).then((_) {
                    setState(() {
                      totalNotifications = 0;
                    });
                  });
                },
                child: Stack(
                  children: [
                    const Icon(
                      Icons.notifications,
                    ),
                    Visibility(
                      visible: totalNotifications > 0,
                      child: Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          height: responsiveUi().adjustWidth(width) * 0.035,
                          width: responsiveUi().adjustWidth(width) * 0.035,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black,
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.all(2.0),
                              child: FittedBox(
                                child: Text(
                                  "$totalNotifications",
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 15,
              ),
            ],
          )
        ],
      ),
      body: Form(
        key: _formKey,
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8.0,
                      vertical: 15.0,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15.0,
                        vertical: 8.0,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          stops: [
                            0.03,
                            0.02,
                          ],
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
                            offset: Offset(
                              0.0,
                              5.0,
                            ),
                          ),
                        ],
                        borderRadius: BorderRadius.circular(
                          10,
                        ),
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 20),
                            child: Row(
                              children: [
                                Image.asset(
                                  'assets/images/me.png',
                                  width: responsiveUi().adjustHeight(width) * 0.1,
                                ),
                                const SizedBox(width: 10.0),
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        name,
                                        style: setTitleStyle(context),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          if (availableLeaveBalList.isNotEmpty)
                            Column(
                              children: [
                                Divider(),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Available ($totalLeaveBalance)"),
                                      SizedBox(
                                        height: 8,
                                      ),
                                      Wrap(
                                        runSpacing: 4,
                                        children: availableLeaveBalList.map((e) {
                                          return IntrinsicHeight(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  "${e.leaveName}: ",
                                                  style: setTitleStyle(context),
                                                ),
                                                Text(
                                                  "${e.balance}",
                                                  style: setTitleStyle(context).copyWith(fontWeight: FontWeight.w900),
                                                ),
                                                if (availableLeaveBalList.indexOf(e) !=
                                                    availableLeaveBalList.length - 1)
                                                  VerticalDivider()
                                              ],
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            )
                        ],
                      ),
                    ),
                  ),
                  for (var index = 0; index < leaveIndex; index++)
                    Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20.0,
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
                          Visibility(
                            visible: leaveIndex != 1,
                            child: Align(
                              child: IconButton(
                                onPressed: () {
                                  setState(() {
                                    optionalHolidayDate.removeAt(index);
                                    leaveIndex--;
                                  });
                                },
                                icon: const Icon(
                                  Icons.clear,
                                ),
                              ),
                              alignment: Alignment.topRight,
                            ),
                          ),
                          Text(
                            "Leave Type",
                            style: setTitleStyle(context),
                          ),
                          LeaveTypeWidget(index),
                          const SizedBox(height: 30),
                          checkLeaveType
                              ? Text(
                                  "No Leave types available please contact your HR !",
                                  style: setErrorTextStyle(context),
                                )
                              : Container(),
                          checkLeaveType ? const SizedBox(height: 10) : Container(),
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
                                          _selectDate(context, index).then((value) {
                                            if (leaveTypeList[dropdownvalue1[index]].leaveid.toString() == '24') {
                                              dropdownvalue1[index] = 0;
                                            }
                                            callOptionHoliday(fromDate[index], toDate[index], index);
                                            checkRequiredAttachment(index);
                                          });
                                        },
                                        icon: const Icon(
                                          Icons.date_range,
                                        ),
                                      ),
                                      Text(
                                        DateFormat('dd-MM-yyyy').format(fromDate[index]),
                                        style: setTitleStyle(context),
                                      ),
                                      const VerticalDivider(color: Colors.grey),
                                      DropdownButtonHideUnderline(
                                        child: DropdownButton(
                                          // Initial Value
                                          value: dropdownvalue[index],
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
                                          // After selecting the desired option,it will
                                          // change button value to selected value
                                          onChanged: (String? newValue) {
                                            setState(() {
                                              dropdownvalue[index] = newValue!;
                                              toDate[index] = fromDate[index];
                                              if (dropdownvalue[index] == 'First Half' ||
                                                  dropdownvalue[index] == 'Second Half') {
                                                days[index].text = '0.5';
                                              } else {
                                                days[index].text = '1';
                                              }
                                            });
                                            callOptionHoliday(fromDate[index], toDate[index], index);
                                            checkRequiredAttachment(index);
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
                          inputDays != '0.5'
                              ? Visibility(
                                  visible: dropdownvalue[index] == "Full Day",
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
                                                  _selecttoDate(context, index).then((value) {
                                                    if (leaveTypeList[dropdownvalue1[index]].leaveid.toString() ==
                                                        '24') {
                                                      dropdownvalue1[index] = 0;
                                                    }
                                                    callOptionHoliday(fromDate[index], toDate[index], index);
                                                    checkRequiredAttachment(index);
                                                  });
                                                },
                                                icon: const Icon(
                                                  Icons.date_range,
                                                ),
                                              ),
                                              Text(
                                                DateFormat('dd-MM-yyyy').format(toDate[index]),
                                                style: setTitleStyle(context),
                                              ).marginOnly(right: 20),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              : const SizedBox(height: 0, width: 0),
                          const SizedBox(height: 5.0),
                          Text(
                            "Leave Days",
                            style: setTitleStyle(context),
                          ),
                          TextFormField(
                            readOnly: true,
                            controller: days[index],
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            style: setTitleStyle(context),
                            onChanged: (value) {
                              setState(() {
                                inputDays[index] = value;
                                toDate[index] = DateTime.now();

                                if (inputDays != '' && !inputDays.contains(regExp)) {
                                  if (int.parse(inputDays[index]) >= 1) {
                                    toDate[index] = fromDate[index].add(Duration(days: int.parse(inputDays[index])));
                                  }
                                }
                              });
                            },
                          ),
                          const SizedBox(height: 10.0),
                          TextFormField(
                            controller: reason[index],
                            style: setTitleStyle(context),
                            decoration: InputDecoration(
                              labelText: "Reason *",
                              labelStyle: setTeamTextStyle(context),
                              hintText: "Enter Reason",
                              hintStyle: setTitleStyle(context),
                              errorStyle: setErrorTextStyle(context),
                            ),
                            validator: (args) {
                              if (args.toString().isEmpty) {
                                return "This field is required";
                              } else {
                                return null;
                              }
                            },
                          ),
                          const SizedBox(height: 20.0),
                          KFormField(
                            label: attachmentReq[index] ? "Attachment *" : "Attachment ",
                            hint: 'Select File',
                            controller: attachmentName[index],
                            readOnly: true,
                            onTap: () => selectAttachment(index),
                            validator: attachmentReq[index] &&
                                    !(isEdit &&
                                        leaveData.attachment != '' &&
                                        leaveData.attachment != null &&
                                        removeFile == 0)
                                ? (args) {
                                    if (args.toString().isEmpty) {
                                      return "This field is required";
                                    } else {
                                      return null;
                                    }
                                  }
                                : null,
                          ),
                          isEdit && leaveData.attachment != '' && leaveData.attachment != null && removeFile == 0
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  child: Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        border: Border.all(),
                                        borderRadius: const BorderRadius.all(Radius.circular(16))),
                                    child: Row(
                                      children: [
                                        KElevatedBtn(
                                          btnText: "View Attachment",
                                          onPressed: () {
                                            displayImage(leaveData.attachment!);
                                          },
                                        ),
                                        IconButton(
                                            onPressed: () {
                                              setState(() {
                                                removeFile = 1;
                                              });
                                            },
                                            icon: const Icon(Icons.clear))
                                      ],
                                    ),
                                  ),
                                )
                              : Container(),
                          const SizedBox(height: 10.0),
                          Visibility(
                            visible: optionalHolidayDate[index].isNotEmpty,
                            child: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                "Note : You can also apply optional holiday for ${optionalHolidayDate[index].join(",")}",
                                style: setBigTitleStyle(context).copyWith(color: Colors.green),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10.0),
                          Row(
                            mainAxisAlignment: index == leaveIndex - 1 && isEdit == false
                                ? MainAxisAlignment.spaceBetween
                                : MainAxisAlignment.center,
                            children: [
                              Visibility(
                                visible: index == leaveIndex - 1 && isEdit == false,
                                child: Flexible(
                                  child: Padding(
                                    padding: const EdgeInsets.only(right: 4.0),
                                    child: ElevatedButton(
                                      onPressed: _loading
                                          ? () {}
                                          : () {
                                              setState(() {
                                                leaveIndex++;
                                                dropdownvalue.add("Full Day");
                                                dropdownvalue1.add(0);
                                                dropdownvalue2.add("Full Day");
                                                attachmentName.add(TextEditingController());
                                                attachmentReq.add(false);
                                                attachmentFromCamera.add(false);
                                                attachment.add('');
                                                reason.add(TextEditingController());
                                                fromDate.add(DateTime.now());
                                                toDate.add(DateTime.now());
                                                optionalHolidayDate.add([]);
                                                days.add(TextEditingController(
                                                    text: daysBetween(fromDate[leaveIndex - 1], toDate[leaveIndex - 1])
                                                        .toString()));
                                                callOptionHoliday(fromDate[index + 1], toDate[index + 1], index + 1);
                                                checkRequiredAttachment(index);
                                              });
                                            },
                                      child: FittedBox(
                                        child: Text("Add Another Leave",
                                            overflow: TextOverflow.ellipsis,
                                            maxLines: 1,
                                            style: setButtonTextStyle(context)),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Visibility(
                                visible: index == leaveIndex - 1,
                                child: ElevatedButton(
                                  onPressed: _loading
                                      ? null
                                      : () async {
                                          if (leaveTypeList.isNotEmpty) {
                                            if (_formKey.currentState!.validate()) {
                                              if (validation()) {
                                                if (!isEdit) {
                                                  _addApiCall();
                                                } else {
                                                  _UpdateApiCall();
                                                }
                                              }
                                            } else {
                                              customToast("Please fill in all the required fields");
                                            }
                                          } else {
                                            setState(() {
                                              checkLeaveType = true;
                                            });
                                          }
                                        },
                                  child: Text(
                                    !isEdit ? "Submit Leave" : "Update Leave",
                                    style: setButtonTextStyle(context),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Visibility(
                visible: _loading,
                child: SizedBox(
                  height: MediaQuery.of(context).size.height * 0.8,
                  width: MediaQuery.of(context).size.width,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ),
                ))
          ],
        ),
      ),
    );
  }

  void checkRequiredAttachment(int leaveIndex) {
    final selectedLeaveId = leaveTypeList[dropdownvalue1[leaveIndex]].leaveid.toString();
    final daysValue = days[leaveIndex].text.toString().trim();

    final hasMatchingPolicy = leaveDataList.any((leaveData) {
      final matchingLeave = leaveData.leavePolicy?.firstWhereOrNull(
        (leave) => leave.leaveId.toString() == selectedLeaveId,
      );

      if (matchingLeave != null && matchingLeave.minLeaveAttachment != null && daysValue.isNotEmpty) {
        if (double.parse(daysValue) >= matchingLeave.minLeaveAttachment!) {
          attachmentReq[leaveIndex] = true;
          return true; // Found a match, no need to continue
        }
      }
      return false;
    });

    if (!hasMatchingPolicy) {
      attachmentReq[leaveIndex] = false;
    }
    if (mounted) setState(() {});
  }

  displayImage(String attachment) async {
    if (attachment != null && attachment != "") {
      var file = await PDFApi.loadNetwork("${AppColors.baseURL}uploads/employee-leave-attachment/$attachment");
      attachment.split('.')[1] == 'pdf' ||
              attachment.split('.')[1] == 'jpg' ||
              attachment.split('.')[1] == 'png' ||
              attachment.split('.')[1] == 'jpeg'
          ? Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => ViewImageScreen(
                  file: file,
                  doc: attachment,
                  title: attachment,
                ),
              ),
            )
          : customToast('File format not supported!');
    } else {
      customToast("Employee Document not found !");
    }
  }

  bool checkIfOptional(int index) {
    DateTime fmDate = DateFormat('yyyy-MM-dd').parse(fromDate[index].toString());
    DateTime tDate = DateFormat('yyyy-MM-dd').parse(toDate[index].toString());
    String formattedFmDate = DateFormat('yyyy-MM-dd').format(fmDate);
    String formattedToDate = DateFormat('yyyy-MM-dd').format(tDate);
    if (formattedFmDate == formattedToDate) {
      for (var o in optionalLeaveList) {
        if (o.toString() == formattedFmDate) {
          return true;
        }
      }
    }
    return false;
  }

  LeaveTypeWidget(int index) {
    if (checkIfOptional(index)) {
      return leaveTypeList.isNotEmpty
          ? DropdownButtonFormField(
              value: dropdownvalue1[index],
              style: setTeamTextStyle(context),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: leaveTypeList.map((LeaveType items) {
                return DropdownMenuItem(
                  value: leaveTypeList.indexOf(items),
                  child: Text(
                    items.leavedesc ?? "",
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  dropdownvalue1[index] = int.parse(newValue.toString());
                });
                checkRequiredAttachment(index);
              },
            )
          : const SizedBox.shrink();
    } else {
      return altLeaveTypeList.isNotEmpty
          ? DropdownButtonFormField(
              value: dropdownvalue1[index],
              style: setTeamTextStyle(context),
              icon: const Icon(Icons.keyboard_arrow_down),
              items: altLeaveTypeList.map((LeaveType items) {
                return DropdownMenuItem(
                  value: altLeaveTypeList.indexOf(items),
                  child: Text(
                    items.leavedesc ?? "",
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  dropdownvalue1[index] = int.parse(newValue.toString());
                });
                checkRequiredAttachment(index);
              },
            )
          : const SizedBox.shrink();
    }
  }

  String extractDate(DateTime dateTime) {
    try {
      return DateFormat('yyyy-MM-dd').format(dateTime);
    } catch (e) {
      return dateTime.toString();
    }
  }

  Future callOptionHoliday(startDateData, endDateData, int index) async {
    if (mounted) {
      setState(() {
        _loading = true;
      });
    }
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");

      var usersId = widget.isFromDailyAttendance ? widget.userId : userId;

      String url =
          '${AppColors.baseURL}$getOptionalLeaveUrl?userMasterID=$usersId&startDate=${extractDate(startDateData)}&endDate=${extractDate(endDateData)}';

      await Network().getOptionalHoliday(url).then((resp) async {
        if (resp.status == 200) {
          optionalHolidayDate[index].clear();
          resp.data?.forEach((date) {
            DateTime dateTime = DateFormat('yyyy-MM-dd').parse(date.date!);
            String formattedDate = DateFormat('dd-MM-yyyy').format(dateTime);
            optionalHolidayDate[index].add(formattedDate);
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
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

  Future<void> _selectDate(BuildContext context, int index) async {
    final DateTime? pickedDate = await showDatePicker(
        context: context, initialDate: fromDate[index], firstDate: DateTime(2015), lastDate: DateTime(2050));
    if (pickedDate != null && pickedDate != fromDate[index]) {
      setState(() {
        fromDate[index] = pickedDate;
        if (dropdownvalue[index] == 'First Half' || dropdownvalue[index] == 'Second Half') {
          toDate[index] = fromDate[index];
          days[index].text = '0.5';
        } else {
          days[index].text = daysBetween(fromDate[index], toDate[index]).toString();
        }

        if (double.parse(days[index].text) < 0) {
          days[index].text = '0';
        }
      });
    }
  }

  Future<void> _selecttoDate(BuildContext context, int index) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: toDate[index],
      firstDate: DateTime(
        2015,
      ),
      lastDate: DateTime(
        2050,
      ),
    );
    if (pickedDate != null && pickedDate != toDate) {
      setState(() {
        toDate[index] = pickedDate;
        days[index].text = daysBetween(fromDate[index], toDate[index]).toString();
        if (int.parse(days[index].text) < 0) {
          days[index].text = '0';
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
    for (var i = 0; i < leaveIndex; i++) {
      bool value = double.parse(days[i].text) < 0;
      DateTime FormattedFromDate = DateFormat('yyyy-MM-dd').parse(fromDate[i].toString());
      DateTime FormattedToDate = DateFormat('yyyy-MM-dd').parse(toDate[i].toString());
      if (FormattedFromDate.isAfter(FormattedToDate) && dropdownvalue[i] == items[0]) {
        customToast('Please Select Valid From Date');
        reply = false;
      } else if (days[i].text == "0") {
        customToast('Please enter valid Leave Days');
        reply = false;
      } else if (value) {
        customToast('Please enter valid Leave Days');
        reply = false;
      } else {
        reply = true;
      }
    }

    // Check for duplicate/overlapping leaves
    if (reply && !checkForDuplicateLeaves()) {
      return false;
    }

    return reply;
  }

  bool checkForDuplicateLeaves() {
    for (var i = 0; i < leaveIndex; i++) {
      DateTime fromDate1 = DateFormat('yyyy-MM-dd').parse(fromDate[i].toString());
      DateTime toDate1 = DateFormat('yyyy-MM-dd').parse(toDate[i].toString());
      String dayType1 = dropdownvalue[i];

      for (var j = i + 1; j < leaveIndex; j++) {
        DateTime fromDate2 = DateFormat('yyyy-MM-dd').parse(fromDate[j].toString());
        DateTime toDate2 = DateFormat('yyyy-MM-dd').parse(toDate[j].toString());
        String dayType2 = dropdownvalue[j];

        // Check if date ranges overlap
        bool datesOverlap = !(toDate1.isBefore(fromDate2) || fromDate1.isAfter(toDate2));

        if (datesOverlap) {
          // Check for conflicts based on day types
          if (hasConflict(fromDate1, toDate1, dayType1, fromDate2, toDate2, dayType2)) {
            customToast('Cannot add duplicate or conflicting leaves for the same date');
            return false;
          }
        }
      }
    }
    return true;
  }

  bool hasConflict(DateTime from1, DateTime to1, String type1, DateTime from2, DateTime to2, String type2) {
    // Get all dates in each range
    List<DateTime> dates1 = getDatesInRange(from1, to1);
    List<DateTime> dates2 = getDatesInRange(from2, to2);

    // Check each overlapping date
    for (var date1 in dates1) {
      for (var date2 in dates2) {
        if (isSameDay(date1, date2)) {
          // Same date found, check for conflicts
          if (type1 == 'Full Day' || type2 == 'Full Day') {
            // Full day conflicts with any other leave on same day
            return true;
          } else if (type1 == type2) {
            // Same half day selected twice
            return true;
          }
          // First Half and Second Half on same day is allowed
        }
      }
    }
    return false;
  }

  List<DateTime> getDatesInRange(DateTime start, DateTime end) {
    List<DateTime> dates = [];
    DateTime current = start;
    while (current.isBefore(end) || isSameDay(current, end)) {
      dates.add(current);
      current = current.add(const Duration(days: 1));
    }
    return dates;
  }

  bool isSameDay(DateTime date1, DateTime date2) {
    return date1.year == date2.year && date1.month == date2.month && date1.day == date2.day;
  }

  Future _addApiCall() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      int? companyId = prefs.getInt('companyId');
      String? userid;
      String createdBy = prefs.getString('userid')!;
      if (widget.isFromDailyAttendance) {
        userid = widget.userId;
      } else {
        userid = prefs.getString('userid');
      }
      String url = AppColors.baseURL + addNewLeaveUrl;
      leaveList.clear();
      for (int i = 0; i < leaveIndex; i++) {
        leaveList.add(
          LeaveListDataModel(
              dayType: dropdownvalue[i],
              fromDate: DateFormat('yyyy-MM-dd').format(fromDate[i]).toString(),
              leaveDays: double.parse(days[i].text.toString()),
              leaveTranId: leaveTypeList[dropdownvalue1[i]].leavetran,
              leaveId: leaveTypeList[dropdownvalue1[i]].leaveid,
              remark: reason[i].text.toString(),
              toDate: dropdownvalue[i] == "Full Day"
                  ? DateFormat('yyyy-MM-dd').format(toDate[i]).toString()
                  : DateFormat('yyyy-MM-dd').format(fromDate[i]).toString(),
              compId: companyId,
              createBy: createdBy,
              createByIp: "",
              status: 1,
              attachment: attachment[i] ?? '',
              attachmentFromCamera: attachmentFromCamera[i],
              attachmentName: attachmentName[i].text,
              userId: userid),
        );
        // await Future.delayed(const Duration(seconds: 2));
      }

      await Network()
          .addLeave(url: url, leaveList: leaveList, fromAttendance: !widget.isFromDailyAttendance)
          .then((resp) async {
        if (resp.status == 200) {
          prefs.setBool('updateCalendar', true);
          setState(() {
            _loading = false;
          });
          customToast('${resp.message}');
          Navigator.pop(context, true);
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

  Future _UpdateApiCall() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      int? companyId = prefs.getInt('companyId');
      String? userid = prefs.getString('userid');
      String url = AppColors.baseURL + updateLeaveUrl;
      await Network()
          .updateLeave(
        url: url,
        UserLeaveApplicationID: id,
        DayType: dropdownvalue[0],
        FromDate: DateFormat('yyyy-MM-dd').format(fromDate[0]).toString(),
        LeaveDays: days[0].text.toString(),
        LeaveTranId: leaveTypeList[dropdownvalue1[0]].leavetran.toString(),
        LeaveId: leaveTypeList[dropdownvalue1[0]].leaveid.toString(),
        Remark: reason[0].text.toString(),
        ToDate: dropdownvalue[0] == "Full Day"
            ? DateFormat('yyyy-MM-dd').format(toDate[0]).toString()
            : DateFormat('yyyy-MM-dd').format(fromDate[0]).toString(),
        companyId: companyId.toString(),
        userid: userid.toString(),
        attachment: attachment[0] ?? '',
        attachmentName: attachmentName[0].text,
        attachmentFromCamera: attachmentFromCamera[0],
        removeFile: removeFile,
      )
          .then((resp) async {
        if (resp.status == 200) {
          prefs.setBool('updateCalendar', true);
          setState(() {
            _loading = false;
          });
          customToast('${resp.message}');
          Navigator.pop(context, true);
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
        if (mounted) {
          setState(() {
            _loading = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      setState(() {
        _loading = false;
      });
      connectionToast(context);
    }
  }

  void selectAttachment(int index) {
    FocusScope.of(context).unfocus();
    FilePickerWidget.show(
      context: context,
      showCamera: true,
      showGallery: true,
      showFiles: true,
      onFilePicked: (result) {
        setState(() {
          attachmentName[index].text = result.file!.path.split('/').last;
          if (result.source == PickedFileSource.camera) {
            attachmentFromCamera[index] = true;
            attachment[index] = result.file;
          } else {
            attachmentFromCamera[index] = false;
            attachment[index] = [result.file];
          }
        });
      },
    );
  }
}

class LeaveListDataModel {
  String? dayType;
  String? fromDate;
  double? leaveDays;
  int? leaveTranId;
  int? leaveId;
  String? remark;
  String? toDate;
  int? compId;
  String? createBy;
  String? createByIp;
  int? status;
  String? userId;
  var attachment;
  String? attachmentName;
  bool attachmentFromCamera;

  TextEditingController attachmentController = TextEditingController();

  LeaveListDataModel({
    this.dayType,
    this.fromDate,
    this.leaveDays,
    this.leaveTranId,
    this.leaveId,
    this.remark,
    this.toDate,
    this.compId,
    this.createBy,
    this.createByIp,
    this.status,
    this.userId,
    this.attachment,
    this.attachmentName,
    this.attachmentFromCamera = false,
  });
}
