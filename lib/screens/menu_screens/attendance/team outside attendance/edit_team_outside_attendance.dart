import 'dart:convert';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/models/EmployeeListModel.dart';
import 'package:hrms/models/Outside%20Attendance/GetEditdatepolicy.dart' as ta;
import 'package:hrms/models/dashboardteam_model.dart' as dashboardmyteam;
import 'package:hrms/network/network.dart';
import '../../../../base/app_colors.dart';
import '../../../../base/constants.dart';
import '../../../../base/session_expire_alert.dart';
import '../../../../custom_widgets/custom_form_field.dart';
import '../../../../main.dart';
import '../../../../models/gatepass_company_model.dart';
import '../../../../responsive_ui/responsive_ui.dart';

class EditTeamOutsideAttendanceScreen extends StatefulWidget {
  final int? id;
  const EditTeamOutsideAttendanceScreen({super.key, this.id});

  @override
  State<EditTeamOutsideAttendanceScreen> createState() => _EditTeamOutsideAttendanceScreenState();
}

class _EditTeamOutsideAttendanceScreenState extends State<EditTeamOutsideAttendanceScreen> {
  bool _loading = false;
  var userId, comId;
  List<dashboardmyteam.Data> teamDataList = [];
  final List<CompanyData> companyList = [];
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  TextEditingController disCtrl = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  final List<Data> userList = [];
  dashboardmyteam.Data? _selectedUser;

  ta.Data? DataList;
  var empID;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        _loading = true;
      });
      var result = await checkConnectivity();
      if (result) {
        await _getList();
        await loadmyteam();
      } else {
        connectionToast(context);
      }
    });
  }

  _getList() async {
    var result = await checkConnectivity();
    if (result) {
      setState(() {
        _loading = true;
      });

      String url = AppColors.baseURL + "datewiseattendancepolicy/v1/getid/${widget.id}";

      await Network.getRequest<ta.GetEditdatepolicy>(
        url: url,
        fromJson: (json) => ta.GetEditdatepolicy.fromJson(json),
      ).then((resp) async {
        if (resp.status == 200) {
          DataList = resp.data;
          startDateController.text = DataList!.fromDate == null
              ? ""
              : DateFormat("dd-MM-yyyy").format(DateTime.parse(DataList!.fromDate.toString()));
          endDateController.text = DataList!.toDate == null
              ? ""
              : DateFormat("dd-MM-yyyy").format(DateTime.parse(DataList!.toDate.toString()));
          // companyId = DataList!.companyMasterID == null
          //     ? ""
          //     : DataList!.companyMasterID;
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

  loadmyteam() async {
    setState(() {
      _loading = true;
    });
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
            if (element.userMasterID.toString() == DataList?.userMasterID.toString()) {
              setState(() {
                _selectedUser = element;
                empID = element.userMasterID;
              });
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

  _loadData() async {
    setState(() {
      _loading = true;
    });
    var result = await checkConnectivity();
    if (result) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String? UserId = prefs.getString("userid");
      int? companyId = prefs.getInt("companyId");
      String url = AppColors.baseURL + updateOutsideAttendanceDataUrl;
      DateFormat inputDateFormat = DateFormat('dd-MM-yyyy');
      DateTime startDate = inputDateFormat.parse(startDateController.text);
      DateTime endDate = inputDateFormat.parse(endDateController.text);
      DateFormat outputDateFormat = DateFormat('yyyy-MM-dd');
      String formattedStartDate = outputDateFormat.format(startDate);
      String formattedEndDate = outputDateFormat.format(endDate);
      Map req = {
        "ToDate": formattedEndDate,
        paramCompanyMasterId: companyId,
        "datewiseAttendancepolicyID": widget.id,
        "fromDate": formattedStartDate,
        "updateBy": UserId,
        "updateByIp": "",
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

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: Text("Edit Team Outside Attendance", style: setAppBarStyle(context)),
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
                _loadData();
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
                      SizedBox(height: height * 0.02),
                      _user(),
                      SizedBox(height: height * 0.01),
                      _getDateField(startDateController, "From Date"),
                      SizedBox(height: height * 0.01),
                      _getDateField(endDateController, "End Date"),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget _user() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: DropdownSearch<dashboardmyteam.Data>(
          enabled: false,
          selectedItem: _selectedUser,
          popupProps: PopupProps.menu(
            showSearchBox: true,
            constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height / 3),
          ),
          dropdownButtonProps: DropdownButtonProps(
            icon: const Icon(Icons.arrow_drop_down),
            iconSize: MediaQuery.of(context).size.width / 15,
          ),
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: setTitleStyle(context),
            dropdownSearchDecoration: InputDecoration(
              labelText: "Select Employee",
              labelStyle: setTitleStyle(context),
              focusedBorder: OutlineInputBorder(
                borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.5),
                borderRadius: BorderRadius.circular(12.0),
              ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderSide: const BorderSide(color: Colors.grey, width: 1.5),
                borderRadius: BorderRadius.circular(12.0),
              ),
              isDense: true,
            ),
          ),
          onChanged: (var data) async {
            setState(() {
              _selectedUser = data!;
              empID = data.userMasterID;
            });
          },
          itemAsString: (dashboardmyteam.Data Value) => "${Value.employee?.displayName}",
          items: teamDataList.map<dashboardmyteam.Data>((var value) {
            return value;
          }).toList(),
        ),
      );

  _getDateField(TextEditingController controller, String hint) => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          label: hint + " *",
          controller: controller,
          readOnly: true,
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            final selectedDate = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2050),
            );
            if (selectedDate != null) {
              final formattedDate = DateFormat('dd-MM-yyyy').format(selectedDate);

              setState(() {
                controller.text = formattedDate;
              });
              if (startDateController.text.trim().isNotEmpty && endDateController.text.trim().isNotEmpty) {
                DateTime startDate = DateFormat('dd-MM-yyyy').parse(startDateController.text);
                DateTime endDate = DateFormat('dd-MM-yyyy').parse(endDateController.text);
                if (endDate.isBefore(startDate)) {
                  // Display an error message or handle the invalid selection.
                  customToast("End date cannot be before the start date");
                  print("End date cannot be before the start date");
                  setState(() {
                    controller.text = "";
                  });
                  return;
                }
              }
            }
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
