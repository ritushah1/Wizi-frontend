import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:hrms/base/permission_const.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/models/attendance_summary_model.dart' as te;
import '../../../base/app_colors.dart';
import '../../../base/constants.dart';
import '../../../base/session_expire_alert.dart';
import '../../../custom_widgets/misc/custom_button.dart';
import '../../../main.dart';
import '../../../network/network.dart';
import '../../../responsive_ui/responsive_ui.dart';

class AttedanceSummaryScreen extends StatefulWidget {
  final bool showAppbar;
  const AttedanceSummaryScreen({super.key, required this.showAppbar});

  @override
  State<AttedanceSummaryScreen> createState() => _AttedanceSummaryScreenState();
}

class _AttedanceSummaryScreenState extends State<AttedanceSummaryScreen> {
  bool _loading = false;
  String? _selectedMonth, _selectedYear;
  List<te.Data> dataList = [];
  List<String?> monthOptions = [];
  List<String?> yearOptions = [];

  @override
  void initState() {
    super.initState();
    Network.currentPermission = FromPermissionName.myAttendanceSummary;

    monthOptions.addAll(["01", "02", "03", "04", "05", "06", "07", "08", "09", "10", "11", "12"]);

    var date = DateTime.now();
    var beforeFiveYear = date.year - 4;

    for (int i = 1; i <= 5; i++) {
      yearOptions.add(beforeFiveYear.toString());
      beforeFiveYear = beforeFiveYear + 1;
    }

    setState(() {
      if (date.month == 1) {
        _selectedMonth = "12";
        _selectedYear = (date.year - 1).toString();
      } else {
        _selectedMonth = (date.month - 1).toString().padLeft(2, '0');
        _selectedYear = date.year.toString();
      }
    });
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? userId = prefs.getString("userid");
      String? companyId = prefs.getInt("companyId").toString();
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + AttendanceSummary;

      Map req = {
        paramUserMasterId: userId,
        "month": _selectedYear.toString() + _selectedMonth.toString(),
        paramCompanyMasterId: companyId,
        "createBy": userId,
        "createByIp": ""
      };

      await Network.postRequest<te.AttendanceSummaryModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => te.AttendanceSummaryModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          dataList.clear();

          resp.data?.forEach((element) {
            dataList.add(element);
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
          customToast(resp.message.toString());
        }
      }).catchError((e) {
        debugPrint(e.toString());
        setState(() {
          _loading = false;
        });
        customToast(e.toString());
      });
    } else {
      connectionToast(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: widget.showAppbar
          ? AppBar(
              title: Text(
                "Attendance Summary",
                style: setAppBarStyle(context),
              ),
              centerTitle: true,
              leadingWidth: MediaQuery.of(context).size.width * 0.10,
              toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
              iconTheme: setIconThemeStyle(context),
            )
          : null,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12.0),
            child: Column(
              children: [
                const SizedBox(height: 40.0),
                _getYearDropdown(),
                const SizedBox(height: 15),
                _getMonthDropdown(),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.only(
                      top: 20.0,
                    ),
                    child: CustomButton(
                      onPressed: () async {
                        var result = await checkConnectivity();
                        if (result) {
                          FocusScope.of(context).unfocus();
                          _loadData();
                        } else {
                          customToast(AppColors.connectError);
                        }
                      },
                      title: "     SUBMIT",
                    ),
                  ),
                ),
                dataList.length != 0 && dataList[0].userLeave?.length != 0
                    ? Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: dataList[0].userLeave?.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: EdgeInsets.symmetric(
                                vertical: MediaQuery.of(context).size.height * 0.01,
                              ),
                              child: Container(
                                decoration: primaryDecoration(),
                                padding: EdgeInsets.symmetric(
                                  horizontal: MediaQuery.of(context).size.width * 0.03,
                                ),
                                child: ListTile(
                                  title: Text(
                                    dataList[0].userLeave![index].leaveName.toString(),
                                    style: setTitleStyle(context),
                                  ),
                                  subtitle: Text(
                                    dataList[0].userLeave?[index].leaveDec ?? '',
                                    style: setSubTitleStyle(context),
                                  ),
                                  trailing: Text(
                                    dataList[0].userLeave![index].values.toString(),
                                    style: setTitleStyle(context),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      )
                    : Container(),
              ],
            ),
          ),
          Visibility(
            visible: _loading,
            child: Container(
              color: Colors.transparent,
              height: MediaQuery.of(context).size.height,
              width: MediaQuery.of(context).size.width,
              child: const Center(child: CircularProgressIndicator()),
            ),
          ),
        ],
      ),
    );
  }

  _getYearDropdown() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownButtonFormField<dynamic>(
          isExpanded: true,
          value: _selectedYear,
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
          style: setTeamTextStyle(context),
          decoration: InputDecoration(
            labelText: "Salary Year",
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
            isDense: true,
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
          ),
          onChanged: (var data) async {
            _selectedYear = data;
            setState(() {});
          },
          items: yearOptions.map<DropdownMenuItem<String>>((var value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text('$value'),
            );
          }).toList(),
        ),
      );

  _getMonthDropdown() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownButtonFormField<dynamic>(
          value: _selectedMonth,
          style: setTeamTextStyle(context),
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
          decoration: InputDecoration(
            labelText: "Salary Month",
            labelStyle: setTitleStyle(context),
            errorStyle: setErrorTextStyle(context),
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
            isDense: true,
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
          ),
          onChanged: (var data) async {
            _selectedMonth = data;
            setState(() {});
          },
          items: monthOptions.map<DropdownMenuItem<String>>((var value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text('$value'),
            );
          }).toList(),
        ),
      );
}
