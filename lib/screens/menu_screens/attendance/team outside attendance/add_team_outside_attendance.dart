import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/network/network.dart';
import 'package:hrms/screens/menu_screens/attendance/team%20outside%20attendance/Filter/team_outside_attendance_filter_user.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/custom_form_field.dart';
import '../../../../main.dart';
import 'package:hrms/models/dashboardteam_model.dart' as dashboardmyteam;
import '../../../../responsive_ui/responsive_ui.dart';

class AddTeamOutsideAttendanceScreen extends StatefulWidget {
  const AddTeamOutsideAttendanceScreen({super.key});

  @override
  State<AddTeamOutsideAttendanceScreen> createState() => _AddTeamOutsideAttendanceScreenState();
}

class _AddTeamOutsideAttendanceScreenState extends State<AddTeamOutsideAttendanceScreen> {
  bool _loading = false;
  var startDate, endDate;
  List<dashboardmyteam.Data> teamDataList = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController disCtrl = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  var empID;
  int? loginid;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      SharedPreferences prefs = await SharedPreferences.getInstance();
      loginid = int.parse(prefs.getString("userid")!);
      await loadmyteam();
    });
  }

  loadmyteam() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString('userid') ?? '';
      String url = AppColors.baseURL + 'reportTo/v2/reportstowithoutchild';

      await Network().getDashboardTeam(url).then((resp) {
        if (resp.status == 200) {
          teamDataList.clear();
          resp.data?.forEach((element) {
            if (element.userMasterID.toString() != userId.toString()) {
              teamDataList.add(element);
            }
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

  submitData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? UserId = prefs.getString("userid");
      int? companyId = prefs.getInt("companyId");
      String url = AppColors.baseURL + AddOutsideAttendanceDataUrl;
      DateFormat inputFormat = DateFormat('dd-MM-yyyy');
      DateFormat outputFormat = DateFormat('yyyy-MM-dd');

      String startDateText = startDateController.text;
      String endDateText = endDateController.text;

      DateTime startDate = inputFormat.parse(startDateText);
      DateTime endDate = inputFormat.parse(endDateText);

      String formattedStartDate = outputFormat.format(startDate);
      String formattedEndDate = outputFormat.format(endDate);
      Map req = {
        "ToDate": formattedEndDate,
        paramCompanyMasterId: companyId,
        "createBy": UserId,
        "createByIp": "",
        "fromDate": formattedStartDate,
        paramUserMasterId: empID
      };

      await Network().postBaseApiCall(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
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
        if (mounted) customToast(e.toString());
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
    return Scaffold(
      appBar: AppBar(
        title: Text("Add Team Outside Attendance", style: setAppBarStyle(context)),
        leadingWidth: MediaQuery.of(context).size.width * 0.10,
        centerTitle: true,
        toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
        iconTheme: setIconThemeStyle(context),
        actions: [
          setActionIconStyle(
            context,
            icon: Icons.done,
            isLoading: _loading,
            onTap: () async {
              FocusScope.of(context).unfocus();
              if (_formKey.currentState!.validate()) {
                submitData();
              } else {
                customToast("Please fill in all the required fields");
              }
            },
          ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      SizedBox(height: height * 0.01),
                      _user(),
                      SizedBox(height: height * 0.01),
                      _getDateField(startDateController, "From Date *"),
                      SizedBox(height: height * 0.01),
                      _getDateField(endDateController, "To Date *"),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  TextEditingController _attendanceEmployeeController = TextEditingController();

// select employee
  Widget _user() {
    return Padding(
      padding: const EdgeInsets.only(top: 15.0),
      child: KFormField(
        controller: _attendanceEmployeeController,
        readOnly: true,
        onTap: () async {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          int? companyId = prefs.getInt("companyId");
          var data = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SelectTeamOutsideEmployeeScreen(cmpid: companyId.toString()),
              ));
          if (data != null) {
            Map mydata = data as Map;
            empID = mydata["userId"];
            _attendanceEmployeeController.text = mydata["userName"];
          }
        },
        label: "Select Employee *",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
        validator: (args) {
          if (args.toString().isEmpty) {
            return "This field is required";
          } else {
            return null;
          }
        },
      ),
    );
  }

  _getDateField(TextEditingController controller, String hint) => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: controller,
          readOnly: true,
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2050),
            ).then((value) {
              if (value != null) {
                if (hint == "From Date *") {
                  startDate = value;
                } else {
                  endDate = value;
                }
                setState(() {
                  controller.text = DateFormat('dd-MM-yyyy').format(value);
                });
                if (startDateController.text.trim().isNotEmpty && endDateController.text.trim().isNotEmpty) {
                  DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                  DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);

                  if (endDate.isBefore(startDate)) {
                    // Display an error message or handle the invalid selection.
                    customToast("End date cannot be before the start date");
                    setState(() {
                      controller.text = "";
                    });
                    return;
                  }
                }
              }
            });
          },
          hint: hint,
          suffix: Icon(
            Icons.date_range,
            size: MediaQuery.of(context).size.height * 0.025,
          ),
          validator: (args) {
            if (args.toString().isEmpty) {
              return "This field is required";
            } else {
              return null;
            }
          },
        ),
      );
}
