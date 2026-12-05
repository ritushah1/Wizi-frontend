import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:open_file/open_file.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:hrms/mixins/connectivity_mixin.dart';
import 'package:hrms/models/menu/HR_Dashboard/gender_data_model.dart' as ga;
import 'package:hrms/models/menu/HR_Dashboard/branch_designation_employee_count_model.dart' as branchdesignation;
import 'package:hrms/models/menu/HR_Dashboard/employee_attrition_ratio_model.dart' as attrition;
import 'package:hrms/models/menu/HR_Dashboard/branch_department_wise_attendance_model.dart' as attendance;
import 'package:hrms/models/menu/HR_Dashboard/attendance_datewise_model.dart' as datewise;
import 'package:hrms/models/menu/HR_Dashboard/misspunchout_report_model.dart';
import 'package:hrms/models/menu/master/food_allowance_policy/active_shift_model.dart' as shift;
import 'package:dropdown_search/dropdown_search.dart';
import 'package:intl/intl.dart';
import 'package:hrms/base/app_colors.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:hrms/base/constants.dart';
import 'package:hrms/base/req_constants.dart';
import 'package:hrms/custom_widgets/misc/custom_button.dart';
import 'package:hrms/custom_widgets/misc/empty_widget.dart';
import 'package:hrms/custom_widgets/custom_elevated_btn.dart';
import 'package:hrms/custom_widgets/custom_form_field.dart';
import 'package:hrms/main.dart';
import 'package:hrms/models/attendance_calander_model.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:hrms/base/common_ui_methods.dart';
import 'package:hrms/models/employee_status_model.dart' as te;
import 'package:hrms/models/attendance_calander_model.dart' as ta;
import 'package:hrms/models/gatepass_company_model.dart';
import 'package:hrms/models/menu/HR_Dashboard/misspunchout_report_model.dart' as miss;
import 'package:hrms/models/menu/HR_Dashboard/punchin_punchout_pie_model.dart' as punchpie;
import 'package:hrms/network/network.dart';
import 'package:hrms/responsive_ui/responsive_ui.dart';
import '../../../../base/session_expire_alert.dart';
import 'package:hrms/models/menu/HR_Dashboard/rayroll_barbargraphmodel.dart' as ta;
import 'package:hrms/models/menu/HR_Dashboard/punchin_punchout_dashboard_model.dart' as punch;
import 'package:hrms/models/menu/HR_Dashboard/request_box_model.dart' as box;

import '../../../../custom_widgets/branch_filter/select_branch_screen.dart';
import '../../../../custom_widgets/designation_filter/designation_filter.dart';
import '../../../../custom_widgets/division_filter/division_filter.dart';
import '../../../../custom_widgets/working_area_filter/working_area_filter.dart';
import '../../../custom_widgets/department_filter/department.dart';
import 'dashboard_view_pages/employee_punch_in_out.dart';
import 'dashboard_view_pages/employee_status_screen.dart';
import 'dashboard_view_pages/common_punch_status.dart';
import 'dashboard_view_pages/components/shared/simple_date_filter.dart';
import 'dashboard_view_pages/components/filters/miss_punch_filtter.dart';
import 'dashboard_view_pages/components/punch_in_out_chart/punch_in_out_chart_view.dart';
import 'dashboard_view_pages/components/employee_status/employee_status_view.dart';
import 'dashboard_view_pages/components/payroll_graph/payroll_graph_view.dart';
import 'dashboard_view_pages/components/attendance_graph/attendance_graph_view.dart';
import 'dashboard_view_pages/components/gender_punch/gender_punch_view.dart';
import 'dashboard_view_pages/components/miss_punch/miss_punch_view.dart';
import 'dashboard_view_pages/components/request_box/request_box_view.dart';
import 'dashboard_view_pages/components/punch_in_out_card/punch_in_out_card_view.dart';
import 'dashboard_view_pages/components/branch_designation_employee_count/branch_designation_employee_count_view.dart';
import 'dashboard_view_pages/components/employee_attrition_ratio/employee_attrition_ratio_view.dart';
import 'dashboard_view_pages/components/branch_department_wise_attendance/branch_department_wise_attendance_view.dart';
import 'dashboard_view_pages/components/attendance_datewise/attendance_datewise_view.dart';
import 'dashboard_view_pages/components/attendance_datewise/attendance_show_fields_screen.dart';

class HRDashboardScreen extends StatefulWidget {
  final bool appBarVisible;
  const HRDashboardScreen({super.key, this.appBarVisible = true});

  @override
  State<HRDashboardScreen> createState() => _HRDashboardScreenState();
}

class _HRDashboardScreenState extends State<HRDashboardScreen> with ConnectivityMixin {
  bool loading = false;
  bool _empStatus = false;
  bool _payrollL = false;
  bool _attendanceStatus = false;
  bool _requestBox = false;
  bool _genderDataBool = false;
  bool _punchInDash = false;
  bool _attendanceGraph = false;
  bool _punchInOutPie = false;
  bool _branchDesignationEmployeeCountLoading = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  var startDate, endDate, datePunchInPunchOut;
  late TooltipBehavior _tooltipBehavior;
  late TooltipBehavior _tooltip;
  late TooltipBehavior _tooltipPayroll;
  List<te.Data> dataList = [];
  ta.Data? payrollData;
  box.Data? requestBox;
  List<miss.Data> missPunchList = [];
  int? cmpId;
  final List<CompanyData> companyList = [];
  TextEditingController MonthYearController = TextEditingController();
  TextEditingController AttendanceMonthYearController = TextEditingController();
  TextEditingController startDateCtrl = TextEditingController();
  TextEditingController endDateCtrl = TextEditingController();
  TextEditingController punchInOutDateController = TextEditingController();
  TextEditingController datePunchInandOutController = TextEditingController();
  List<punch.Data> punchInPunchOutList = [];
  punchpie.Data? punchPieData;
  ga.Data? maleGenderData;
  ga.Data? femaleGenderData;
  ga.Data? otherGenderData;
  List<branchdesignation.BranchDesignationEmployeeCountData> branchDesignationEmployeeCountList = [];
  int branchDesignationTotalEmployees = 0;
  int branchDesignationTotalCount = 0;
  int branchDesignationPage = 1;
  int branchDesignationLimit = 5;
  List<int?> branchDesignationBranchIds = [];
  List<int?> branchDesignationIds = [];
  List<String> branchDesignationBranchNames = [];
  TextEditingController branchDesignationBranchController = TextEditingController();
  TextEditingController branchDesignationController = TextEditingController();

  // ── Employee Attrition Ratio ─────────────────────────────────────────────
  bool _attritionLoading = false;
  attrition.EmployeeAttritionRatioData? _attritionData;
  List<int?> _attritionBranchIds = [];
  List<String> _attritionBranchNames = [];
  final TextEditingController _attritionBranchController = TextEditingController();
  final TextEditingController _attritionTillMonthController = TextEditingController();

  // ── Branch Department Wise Attendance ────────────────────────────────────
  bool _attendanceLoading = false;
  List<attendance.BranchDepartmentAttendanceData> _attendanceData = [];
  Map<String, dynamic>? _attendanceTotals;
  int _attendanceTotalCount = 0;
  int _attendancePage = 1;
  final int _attendanceLimit = 5;
  List<int?> _attendanceBranchIds = [];
  List<String> _attendanceBranchNames = [];
  List<int?> _attendanceDepartmentIds = [];
  List<String> _attendanceDepartmentNames = [];
  List<int?> _attendanceShiftIds = [];
  List<String> _attendanceShiftNames = [];
  final TextEditingController _attendanceBranchController = TextEditingController();
  final TextEditingController _attendanceDepartmentController = TextEditingController();
  final TextEditingController _attendanceShiftController = TextEditingController();
  final TextEditingController _attendanceDateController = TextEditingController();
  final List<shift.Data> _activeShiftList = [];
  shift.Data? _selectedAttendanceShift;

  // ── Attendance Date Wise ─────────────────────────────────────────────────
  bool _dateWiseAttendanceLoading = false;
  datewise.AttendanceDateWiseData? _dateWiseAttendanceData;
  List<int?> _dateWiseAttendanceBranchIds = [];
  List<String> _dateWiseAttendanceBranchNames = [];
  List<int?> _dateWiseAttendanceDepartmentIds = [];
  List<String> _dateWiseAttendanceDepartmentNames = [];
  int? _dateWiseAttendanceShiftId;
  shift.Data? _selectedDateWiseShift;
  List<shift.Data> _dateWiseShiftList = [];
  DateTime? _dateWiseFromDate;
  DateTime? _dateWiseToDate;
  List<String> _dateWiseShowFields = ["P", "A", "W", "H"];
  final TextEditingController _dateWiseBranchController = TextEditingController();
  final TextEditingController _dateWiseDepartmentController = TextEditingController();
  final TextEditingController _dateWiseFromDateController = TextEditingController();
  final TextEditingController _dateWiseToDateController = TextEditingController();

  List<ChartSampleData> chartData = [];
  List label = [];
  List body = [];
  List<ta.EventData> dataListTwo = [];
  List<EventData> mergedDataList = [];
  final Map<DateTime, AttendanceCalendarModel> _events = {};
  var missPunchStartDate;
  var genderDataDate;
  var missPunchEndDate;

  @override
  void dispose() {
    MonthYearController.dispose();
    AttendanceMonthYearController.dispose();
    startDateCtrl.dispose();
    endDateCtrl.dispose();
    punchInOutDateController.dispose();
    datePunchInandOutController.dispose();
    branchDesignationBranchController.dispose();
    branchDesignationController.dispose();
    _attritionBranchController.dispose();
    _attritionTillMonthController.dispose();
    _attendanceBranchController.dispose();
    _attendanceDepartmentController.dispose();
    _attendanceShiftController.dispose();
    _attendanceDateController.dispose();
    _dateWiseBranchController.dispose();
    _dateWiseDepartmentController.dispose();
    _dateWiseFromDateController.dispose();
    _dateWiseToDateController.dispose();
    _branchController.dispose();
    _departmentController.dispose();
    _designationController.dispose();
    _divisionController.dispose();
    _workingAreaController.dispose();
    super.dispose();
  }

  void _setDefaultDateWiseAttendanceRange() {
    final DateTime current = DateTime.now();
    final DateTime toDate = DateTime(current.year, current.month, current.day);
    final DateTime fromDate = toDate.subtract(const Duration(days: 6));

    _dateWiseFromDate = fromDate;
    _dateWiseToDate = toDate;
    _dateWiseFromDateController.text = DateFormat("dd-MM-yyyy").format(fromDate);
    _dateWiseToDateController.text = DateFormat("dd-MM-yyyy").format(toDate);
  }

  bool _hasActiveDateWiseFilters() {
    if (_dateWiseAttendanceBranchIds.isNotEmpty ||
        _dateWiseAttendanceDepartmentIds.isNotEmpty ||
        _dateWiseAttendanceShiftId != null) {
      return true;
    }

    if (_dateWiseFromDate == null || _dateWiseToDate == null) {
      return false;
    }

    final DateTime current = DateTime.now();
    final DateTime defaultToDate = DateTime(current.year, current.month, current.day);
    final DateTime defaultFromDate = defaultToDate.subtract(const Duration(days: 6));

    return DateFormat("yyyy-MM-dd").format(_dateWiseFromDate!) != DateFormat("yyyy-MM-dd").format(defaultFromDate) ||
        DateFormat("yyyy-MM-dd").format(_dateWiseToDate!) != DateFormat("yyyy-MM-dd").format(defaultToDate);
  }

  @override
  void initState() {
    _tooltipBehavior = TooltipBehavior(
      enable: true,
      format: 'point.x : point.y',
      textStyle: const TextStyle(fontSize: 14),
    );
    _tooltipPayroll = TooltipBehavior(
      enable: true,
      format: 'point.x : point.y',
      textStyle: const TextStyle(fontSize: 14),
    );
    _tooltip = TooltipBehavior(
      enable: true,
      format: 'point.x : point.y',
      textStyle: const TextStyle(fontSize: 14),
    );
    DateTime current = DateTime.now();
    datePunchInandOutController.text =
        DateFormat("dd-MM-yyyy").format(DateTime(current.year, current.month, current.day));
    missPunchStartDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month, current.day));
    genderDataDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month, current.day));
    missPunchEndDate = DateFormat("yyyy-MM-dd").format(DateTime(current.year, current.month, current.day));
    // Default attrition tillMonth = current month
    _attritionTillMonthController.text = "${current.year}-${current.month.toString().padLeft(2, '0')}";
    // Default attendance date = today
    _attendanceDateController.text = DateFormat("dd-MM-yyyy").format(current);
    _setDefaultDateWiseAttendanceRange();
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      cmpId = prefs.getInt('companyId');

      if (mounted) {
        setState(() {
          loading = true;
          _empStatus = true;
          _payrollL = true;
          _attendanceStatus = true;
          _requestBox = true;
          _genderDataBool = true;
          _punchInDash = true;
          _attendanceGraph = true;
          _punchInOutPie = true;
          _branchDesignationEmployeeCountLoading = true;
          _attritionLoading = true;
          _attendanceLoading = true;
          _dateWiseAttendanceLoading = true;
        });
      }
      await _loadCompanyData();
      await _punchInPunchOutPieChart();
      await _loadData();
      await _loadPayrollData();
      await _loadRequestBoxData();
      await _loadGenderWiseAttendanceData('male');
      await _loadGenderWiseAttendanceData('female');
      await _loadGenderWiseAttendanceData('other');
      await _loadMissPunchData();
      await _loadPunchinPunchoutDashBoard();
      await _AttendanceGraphdata();
      await _loadBranchDesignationEmployeeCount();
      await _loadAttritionRatio();
      await _loadBranchDepartmentWiseAttendance();
      await _loadDateWiseAttendance();
    });
  }

  @override
  Future<void> onConnectionRestored() async {
    refresh();
  }

  void refresh() async {
    if (mounted) {
      setState(() {
        _dateWiseAttendanceLoading = true;
      });
    }

    await _loadCompanyData();
    await _punchInPunchOutPieChart();
    await _loadData();
    await _loadPayrollData();
    await _loadRequestBoxData();
    await _loadGenderWiseAttendanceData('male');
    await _loadGenderWiseAttendanceData('female');
    await _loadGenderWiseAttendanceData('other');
    await _loadMissPunchData();
    await _loadPunchinPunchoutDashBoard();
    await _AttendanceGraphdata();
    await _loadBranchDesignationEmployeeCount();
    await _loadAttritionRatio();
    await _loadBranchDepartmentWiseAttendance();
    await _loadDateWiseAttendance();
  }

  Future<void> _payrollMonthYearPicker(BuildContext context) async {
    final selectedDate = await showMonthPicker(
      context: context,
      monthPickerDialogSettings: MonthPickerDialogSettings(
          headerSettings: PickerHeaderSettings(
            headerCurrentPageTextStyle: TextStyle(color: Colors.white),
            headerSelectedIntervalTextStyle: TextStyle(color: Colors.white),
          ),
          dateButtonsSettings: PickerDateButtonsSettings(
            unselectedMonthsTextColor: Colors.black,
            selectedMonthBackgroundColor: AppColors.primaryColor,
          )),
      initialDate: DateTime.now(),
      firstDate: DateTime(2021),
      lastDate: DateTime.now(),
    );
    if (selectedDate != null) {
      if (mounted) {
        setState(() {
          MonthYearController.text = "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
          _payrollL = true;
        });
      }
      await _loadPayrollData();
    }
  }

  Future<void> _AttendanceMonthYearPicker(BuildContext context) async {
    final selectedDate = await showMonthPicker(
      context: context,
      monthPickerDialogSettings: MonthPickerDialogSettings(
          headerSettings: PickerHeaderSettings(
            headerCurrentPageTextStyle: TextStyle(color: Colors.white),
            headerSelectedIntervalTextStyle: TextStyle(color: Colors.white),
          ),
          dateButtonsSettings: PickerDateButtonsSettings(
            unselectedMonthsTextColor: Colors.black,
            selectedMonthBackgroundColor: AppColors.primaryColor,
          )),
      initialDate: DateTime.now(),
      firstDate: DateTime(2021),
      lastDate: DateTime.now(),
    );
    if (selectedDate != null) {
      if (mounted) {
        setState(() {
          AttendanceMonthYearController.text = "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
        });
      }
      chartData.clear();
      label.clear();
      body.clear();
      if (mounted) {
        setState(() {
          _attendanceGraph = true;
        });
      }
      await _AttendanceGraphdata();
    }
  }

  _punchInPunchOutPieChart() async {
    var result = await checkConnectivity();
    if (result) {
      DateTime parsedDate = DateFormat("dd-MM-yyyy").parse(datePunchInandOutController.text);
      String formattedDate = DateFormat("yyyy-MM-dd").format(parsedDate);

      String url = "${AppColors.baseURL}attendanceTransaction/v1/genderWiseAttendanceLeaveCalc";

      Map req = {
        "companyMasterID": cmpId,
        "date": formattedDate,
      };

      await Network.postRequest<punchpie.PunchInAndPunchOutPieModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => punchpie.PunchInAndPunchOutPieModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          punchPieData = resp.data;
          if (mounted) {
            setState(() {
              _punchInOutPie = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _punchInOutPie = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              _punchInOutPie = false;
            });
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _punchInOutPie = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  _AttendanceGraphdata() async {
    var result = await checkConnectivity();
    if (result) {
      String monthYear = AttendanceMonthYearController.text;

      if (monthYear == "" || monthYear.isEmpty) {
        final now = DateTime.now();
        final previousMonth = DateTime(now.year, now.month, 2).subtract(const Duration(days: 1));
        monthYear = "${previousMonth.year}-${previousMonth.month.toString().padLeft(2, '0')}";
        if (mounted) AttendanceMonthYearController.text = monthYear;
      }
      String url = AppColors.baseURL +
          "attendanceTransaction/v1/dashboardattendanceNEW?companyMasterID=${cmpId}&YYYYMM=${AttendanceMonthYearController.text.replaceAll("-", '')}";

      await Network().attendancegraph(url).then((resp) {
        if (resp.status == 200) {
          chartData.clear();
          resp.label!.forEach((element) {
            label.add(element);
          });
          resp.data!.forEach((element) {
            body.add(element.data ?? []);
          });
          // Instead of accessing elements from body directly, use a variable to represent the current attendance type.
          for (int i = 0; i < label.length; i++) {
            int present = i < body[0].length ? body[0][i] : 0;
            int halfday = i < body[1].length ? body[1][i] : 0;
            int missPunch = i < body[2].length ? body[2][i] : 0;
            int holiday = i < body[3].length ? body[3][i] : 0;
            int weekoff = i < body[4].length ? body[4][i] : 0;
            int leave = i < body[5].length ? body[5][i] : 0;
            int absent = i < body[6].length ? body[6][i] : 0;
            chartData.add(ChartSampleData(
              x: label[i],
              Present: present,
              Halfday: halfday,
              MissPunch: missPunch,
              Holiday: holiday,
              weekoff: weekoff,
              Leave: leave,
              Absent: absent,
            ));
          }
          if (mounted) {
            setState(() {
              _attendanceGraph = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _attendanceGraph = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              _attendanceGraph = false;
            });
          }
          if (mounted) customToast("${resp.message}");
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _attendanceGraph = false;
          });
        }
        debugPrint(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  _loadData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + "companycontact/v1/dashboardempstatus/$cmpId";
      await Network().employeeAttendanceStatus(url).then((resp) async {
        if (resp.status == 200) {
          dataList.clear();
          resp.data?.forEach((element) {
            dataList.add(element);
          });
          if (mounted) {
            setState(() {
              _attendanceStatus = false;
              _empStatus = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _attendanceStatus = false;
              _empStatus = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              _attendanceStatus = false;
              _empStatus = false;
            });
          }
          if (mounted) customToast("Attendance Status not found!");
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _attendanceStatus = false;
            _empStatus = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  _loadCompanyData() async {
    var result = await checkConnectivity();
    if (result) {
      String url = AppColors.baseURL + getCompanyGatePass;

      Map req = {
        paramCompanyMasterId: cmpId,
      };

      await Network().getCompanyList(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          companyList.clear();

          resp.data?.forEach((element) {
            companyList.add(element);
          });
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
          if (mounted) customToast(resp.message.toString());
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            loading = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  _loadPunchinPunchoutDashBoard() async {
    var result = await checkConnectivity();
    if (result) {
      DateTime now = DateTime.now();
      String _twoDigits(int n) {
        if (n >= 10) {
          return "$n";
        }
        return "0$n";
      }

      String currentStartDate = "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}";
      String _removeTimePart(DateTime? dateTime) {
        DateTime localDateTime = dateTime!.toLocal();
        return "${localDateTime.year}-${_twoDigits(localDateTime.month)}-${_twoDigits(localDateTime.day)}";
      }

      String url = AppColors.baseURL + "attendanceTransaction/v1/dashboardpunchinout";
      Map<String, dynamic> req = {
        paramCompanyMasterId: cmpId,
        "date": datePunchInPunchOut != null ? _removeTimePart(datePunchInPunchOut) : currentStartDate,
        paramBranchMasterID: branchIds,
        "departmentID": departmentIds,
        "designationID": designationIds,
        "divisionId": divisionIds,
        "workingAreaId": workingAreaIds
      };

      await Network().PunchinPunchOutDashboard(url, jsonEncode(req)).then((resp) {
        if (resp.status == 200) {
          punchInPunchOutList.clear();
          resp.data?.forEach((element) {
            punchInPunchOutList.add(element);
          });
          if (mounted) {
            setState(() {
              _punchInDash = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _punchInDash = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              _punchInDash = false;
            });
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _punchInDash = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  _loadPayrollData() async {
    try {
      var result = await checkConnectivity();
      if (result) {
        String url = AppColors.baseURL + "report/v1/getDashboardSalary";
        String monthYear = MonthYearController.text;
        if (monthYear == "" || monthYear.isEmpty) {
          final now = DateTime.now();
          final previousMonth = now.subtract(Duration(days: now.day));
          monthYear = "${previousMonth.year}-${previousMonth.month.toString().padLeft(2, '0')}";
          MonthYearController.text = monthYear;
        }
        Map req = {paramCompanyMasterId: cmpId, "yearMonth": MonthYearController.text.replaceAll("-", '')};

        await Network().payrollbargraph(url, jsonEncode(req)).then((resp) {
          if (resp.status == 200) {
            payrollData = resp.data;
            if (mounted) {
              setState(() {
                _payrollL = false;
              });
            }
          } else if (resp.status == sessionTimeout) {
            if (mounted) {
              setState(() {
                _payrollL = false;
              });
            }
            SessionExpireAlert().show(context);
          } else {
            if (mounted) {
              setState(() {
                _payrollL = false;
              });
            }
          }
        }).catchError((e) {
          if (mounted) {
            setState(() {
              _payrollL = false;
            });
          }
          if (mounted) customToast(e.toString());
        });
      } else {
        if (mounted) {
          connectionToast(context);
        }
      }
    } catch (e) {}
  }

  _loadRequestBoxData() async {
    var result = await checkConnectivity();
    if (result) {
      DateTime now = DateTime.now();
      String _twoDigits(int n) {
        if (n >= 10) {
          return "$n";
        }
        return "0$n";
      }

      String currentStartDate = "${now.year}-${_twoDigits(now.month)}-${_twoDigits(now.day)}";
      String url = AppColors.baseURL +
          "leaveauthorizationRequest/v1/requestCountforHRdashboard?companyMasterID=$cmpId&startdate=$currentStartDate&enddate=$currentStartDate";

      await Network().requestbox(url).then((resp) {
        if (resp.status == 200) {
          requestBox = resp.data;
          if (mounted) {
            setState(() {
              _requestBox = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _requestBox = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              _requestBox = false;
            });
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _requestBox = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  _loadGenderWiseAttendanceData(String gender) async {
    var result = await checkConnectivity();
    if (result) {
      String url = "${AppColors.baseURL}attendanceTransaction/v1/genderWiseAttendanceLeaveCalc";
      Map req = {"companyMasterID": cmpId, "gender": gender, "date": genderDataDate};

      await Network.postRequest<ga.GenderDataModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => ga.GenderDataModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          if (gender == "male") {
            maleGenderData = null;
            maleGenderData = resp.data;
          } else if (gender == "female") {
            femaleGenderData = null;
            femaleGenderData = resp.data;
          } else if (gender == "other") {
            otherGenderData = null;
            otherGenderData = resp.data;
          }
          if (mounted) {
            setState(() {
              _genderDataBool = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              _genderDataBool = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              _genderDataBool = false;
            });
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            _genderDataBool = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  _loadMissPunchData() async {
    var result = await checkConnectivity();
    if (result) {
      // DateTime missPunchFromDate =
      // DateFormat("dd-MM-yyyy").parse(missPunchStartDate);
      // DateTime missPunchToDate =
      // DateFormat("dd-MM-yyyy").parse(missPunchEndDate);
      //
      // // Format the dates into the desired format
      // String fromDate = DateFormat("yyyy-MM-dd").format(missPunchFromDate);
      // String toDate = DateFormat("yyyy-MM-dd").format(missPunchToDate);

      String url = AppColors.baseURL + "attendanceTransaction/v1/dashboardMisspunchReport";

      Map req = {
        "companyMasterID": cmpId,
        "fromDate": missPunchStartDate,
        "toDate": missPunchEndDate,
      };
      if (missPunchBranch != null) {
        req['branchID'] = missPunchBranch;
      }
      await Network.postRequest<MissPunchOutReportModel>(
        url: url,
        body: jsonEncode(req),
        fromJson: (json) => MissPunchOutReportModel.fromJson(json),
      ).then((resp) {
        if (resp.status == 200) {
          missPunchList.clear();
          resp.data!.forEach((element) {
            missPunchList.add(element);
          });
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
          SessionExpireAlert().show(context);
        } else {
          if (mounted) {
            setState(() {
              loading = false;
            });
          }
        }
      }).catchError((e) {
        if (mounted) {
          setState(() {
            loading = false;
          });
        }
        if (mounted) customToast(e.toString());
      });
    } else {
      if (mounted) {
        connectionToast(context);
      }
    }
  }

  Future<void> _loadBranchDesignationEmployeeCount() async {
    if (cmpId == null) return;

    if (mounted) {
      setState(() {
        _branchDesignationEmployeeCountLoading = true;
      });
    }

    final result = await checkConnectivity();
    if (!result) {
      if (mounted) {
        setState(() {
          _branchDesignationEmployeeCountLoading = false;
        });
        connectionToast(context);
      }
      return;
    }

    final request = {
      "companyMasterID": cmpId.toString(),
      "branchMasterID": branchDesignationBranchIds,
      "designationId": branchDesignationIds,
      "page": branchDesignationPage,
      "limit": branchDesignationLimit,
      "exportData": false,
    };

    await Network.postRequest<branchdesignation.BranchDesignationEmployeeCountModel>(
      url: "${AppColors.baseURL}dashboard/v1/branchDesignationWiseEmployeeCount",
      body: jsonEncode(request),
      fromJson: (json) => branchdesignation.BranchDesignationEmployeeCountModel.fromJson(json),
    ).then((resp) {
      if (!mounted) return;

      if (resp.status == 200) {
        setState(() {
          branchDesignationEmployeeCountList = resp.data;
          branchDesignationTotalEmployees = resp.total?.employeeCount ?? 0;
          branchDesignationTotalCount = resp.totalCount;
          _branchDesignationEmployeeCountLoading = false;
        });
      } else if (resp.status == sessionTimeout) {
        setState(() {
          _branchDesignationEmployeeCountLoading = false;
        });
        SessionExpireAlert().show(context);
      } else {
        setState(() {
          _branchDesignationEmployeeCountLoading = false;
          branchDesignationEmployeeCountList = [];
          branchDesignationTotalEmployees = 0;
          branchDesignationTotalCount = 0;
        });
        customToast(resp.message ?? AppColors.baseError);
      }
    }).catchError((e) {
      if (mounted) {
        setState(() {
          _branchDesignationEmployeeCountLoading = false;
        });
        customToast(e.toString());
      }
    });
  }

  Future<void> _loadAttritionRatio() async {
    if (cmpId == null) return;
    if (mounted) setState(() => _attritionLoading = true);

    final result = await checkConnectivity();
    if (!result) {
      if (mounted) {
        setState(() => _attritionLoading = false);
        connectionToast(context);
      }
      return;
    }

    final request = {
      "companyMasterID": cmpId.toString(),
      "branchMasterID": _attritionBranchIds.whereType<int>().toList(),
      "tillMonth": _attritionTillMonthController.text,
    };

    await Network.postRequest<attrition.EmployeeAttritionRatioModel>(
      url: "${AppColors.baseURL}dashboard/v1/employeeAttritionRatio",
      body: jsonEncode(request),
      fromJson: (json) => attrition.EmployeeAttritionRatioModel.fromJson(json),
    ).then((resp) {
      if (!mounted) return;
      if (resp.status == 200) {
        setState(() {
          _attritionData = resp.data;
          _attritionLoading = false;
        });
      } else if (resp.status == sessionTimeout) {
        setState(() => _attritionLoading = false);
        SessionExpireAlert().show(context);
      } else {
        setState(() {
          _attritionData = null;
          _attritionLoading = false;
        });
        customToast(resp.message ?? AppColors.baseError);
      }
    }).catchError((e) {
      if (mounted) {
        setState(() => _attritionLoading = false);
        customToast(e.toString());
      }
    });
  }

  void handleReadOnlyInputClick(context) {
    showBottomSheet(
        context: context,
        builder: (BuildContext context) => SizedBox(
              width: MediaQuery.of(context).size.width,
              child: YearPicker(
                selectedDate: DateTime(1997),
                firstDate: DateTime(1995),
                lastDate: DateTime.now(),
                onChanged: (val) {
                  Navigator.pop(context);
                },
              ),
            ));
  }

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: widget.appBarVisible
          ? AppBar(
              title: Text("HR Dashboard", style: setAppBarStyle(context)),
              leadingWidth: MediaQuery.of(context).size.width * 0.10,
              centerTitle: true,
              toolbarHeight: responsiveUi().adjustHeight(height) * 0.05,
              iconTheme: setIconThemeStyle(context),
            )
          : null,
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 8),
            //  Punch in & out chart
            PunchInOutChartView(
              punchPieData: punchPieData,
              loading: _punchInOutPie,
              dateController: datePunchInandOutController,
              chartBuilder: _punchInpunchout,
              onDatePickerTap: _selectPunchInOutChartDate,
              onViewPressed: _openPunchInOutChartDetails,
            ),
            // Gender Punch
            genderPunchStatus(),
            // Employee Status chart
            EmployeeStatusView(
              dataList: dataList,
              loading: _empStatus,
              chartBuilder: _buildDefaultDoughnutChart,
              onViewPressed: _openEmployeeStatusDetails,
            ),
            // Payroll
            PayrollGraphView(
              payrollData: payrollData,
              loading: _payrollL,
              monthYearController: MonthYearController,
              chartBuilder: _payroll,
              onMonthYearTap: () => _payrollMonthYearPicker(context),
            ),
            // Employee Status Card
            employeeStatusCard(),
            BranchDesignationEmployeeCountView(
              data: branchDesignationEmployeeCountList,
              totalEmployees: branchDesignationTotalEmployees,
              totalCount: branchDesignationTotalCount,
              page: branchDesignationPage,
              limit: branchDesignationLimit,
              loading: _branchDesignationEmployeeCountLoading,
              hasFilters: branchDesignationBranchIds.isNotEmpty || branchDesignationIds.isNotEmpty,
              onFilterPressed: _openBranchDesignationEmployeeCountFilter,
              onClearFilters: _clearBranchDesignationEmployeeCountFilters,
              onPreviousPage: branchDesignationPage > 1
                  ? () {
                      setState(() {
                        branchDesignationPage--;
                      });
                      _loadBranchDesignationEmployeeCount();
                    }
                  : null,
              onNextPage: branchDesignationPage * branchDesignationLimit < branchDesignationTotalCount
                  ? () {
                      setState(() {
                        branchDesignationPage++;
                      });
                      _loadBranchDesignationEmployeeCount();
                    }
                  : null,
              onPageChanged: (newPage) {
                setState(() {
                  branchDesignationPage = newPage;
                });
                _loadBranchDesignationEmployeeCount();
              },
              onExportPressed: _openBranchDesignationExportDialog,
            ),
            // Employee Attrition Ratio
            EmployeeAttritionRatioView(
              data: _attritionData,
              loading: _attritionLoading,
              tillMonthDisplay: _attritionTillMonthController.text,
              hasFilters: _attritionBranchIds.isNotEmpty,
              onFilterPressed: _openAttritionFilter,
              onClearFilters: _clearAttritionFilters,
            ),
            // Branch Department Wise Attendance
            BranchDepartmentWiseAttendanceView(
              data: _attendanceData,
              loading: _attendanceLoading,
              hasFilters: _attendanceBranchIds.isNotEmpty ||
                  _attendanceDepartmentIds.isNotEmpty ||
                  _attendanceShiftIds.isNotEmpty,
              currentPage: _attendancePage,
              totalCount: _attendanceTotalCount,
              pageSize: _attendanceLimit,
              onFilterPressed: _openAttendanceFilter,
              onClearFilters: _clearAttendanceFilters,
              onPreviousPage: _attendancePage > 1 ? _onAttendancePreviousPage : null,
              onNextPage: _attendancePage * _attendanceLimit < _attendanceTotalCount ? _onAttendanceNextPage : null,
              onPageChanged: (newPage) {
                setState(() {
                  _attendancePage = newPage;
                });
                _loadBranchDepartmentWiseAttendance();
              },
              totals: _attendanceTotals,
              onExportPressed: _openAttendanceExportDialog,
            ),
            // Attendance Date Wise
            AttendanceDateWiseView(
              data: _dateWiseAttendanceData,
              loading: _dateWiseAttendanceLoading,
              hasFilters: _hasActiveDateWiseFilters(),
              onFilterPressed: _openDateWiseAttendanceFilter,
              onClearFilters: _clearDateWiseAttendanceFilters,
            ),
            // req box
            reqBox(),
            // Employee Punch in Punch Out Card
            PunchInOutCardView(
              punchInPunchOutList: punchInPunchOutList,
              loading: _punchInDash,
              onFilterPressed: _openPunchInOutCardFilter,
              cardBuilder: (index) => punchInPunchOutCard(index, showHeader: false),
            ),
            // Attendance
            AttendanceGraphView(
              hasData: chartData.isNotEmpty,
              loading: _attendanceGraph,
              monthYearController: AttendanceMonthYearController,
              chartBuilder: _attendance,
              onMonthYearTap: () => _AttendanceMonthYearPicker(context),
            ),
          ],
        ),
      ),
    );
  }

  // ── Navigation helpers ──────────────────────────────────────────────────────

  Future<void> _selectPunchInOutChartDate() async {
    FocusScope.of(context).requestFocus(FocusNode());
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );
    if (selectedDate == null || !mounted) return;
    setState(() {
      datePunchInandOutController.text = DateFormat('dd-MM-yyyy').format(selectedDate);
      _punchInOutPie = true;
    });
    await _punchInPunchOutPieChart();
  }

  void _openPunchInOutChartDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmployeePunchInPunchOutScreen(
          cmpId: cmpId!,
          fromDate: datePunchInandOutController.text,
        ),
      ),
    );
  }

  void _openEmployeeStatusDetails() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EmployeeStatusScreen(cmpId: cmpId!),
      ),
    );
  }

  Future<void> _openPunchInOutCardFilter() async {
    final result = await checkConnectivity();
    if (!result) {
      customToast(AppColors.connectError);
      return;
    }
    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Punch In & Out", style: setFilterTextStyle(context), textAlign: TextAlign.start),
            InkWell(onTap: () => Navigator.pop(context), child: const Icon(Icons.close)),
          ],
        ),
        content: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _branch(),
                _departMent(),
                _designationDrop(),
                _division(),
                _workingArea(),
                _getPunchInOutDashDate(),
              ],
            ),
          ),
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 5, left: 5),
                child: CustomButton(
                  onPressed: () {
                    if (!mounted) return;
                    setState(() {
                      _punchInDash = true;
                      Navigator.pop(context);
                    });
                    _loadPunchinPunchoutDashBoard();
                  },
                  title: "  Submit",
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ── Wrapper widgets still used by build ─────────────────────────────────────

  Widget reqBox() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: primaryDecoration(),
        child: RequestBoxView(
          requestBox: requestBox,
          loading: _requestBox,
        ),
      ),
    );
  }
  Widget genderPunchStatus() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: primaryDecoration(),
        child: GenderPunchView(
          maleGenderData: maleGenderData,
          femaleGenderData: femaleGenderData,
          otherGenderData: otherGenderData,
          loading: _genderDataBool,
          onFilterPressed: _openGenderPunchFilter,
        ),
      ),
    );
  }

  Future<void> _openMissPunchFilter() async {
    final data = await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Miss Punch", style: setFilterTextStyle(context), textAlign: TextAlign.start),
            InkWell(onTap: () => Navigator.pop(context), child: const Icon(Icons.close)),
          ],
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
        content: MissPunchFilter(cmpID: cmpId),
      ),
    );
    if (data == null || !mounted) return;
    setState(() {
      loading = true;
    });
    missPunchBranch = data['branchId'];
    missPunchStartDate = data['startdate'];
    missPunchEndDate = data['enddate'];
    await _loadMissPunchData();
  }

  Future<void> _openGenderPunchFilter() async {
    final data = await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Filter", style: setFilterTextStyle(context), textAlign: TextAlign.start),
            InkWell(onTap: () => Navigator.pop(context), child: const Icon(Icons.close)),
          ],
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
        content: SimpleDateFilter(),
      ),
    );
    if (data == null || !mounted) return;
    setState(() {
      _genderDataBool = true;
    });
    genderDataDate = data['startdate'];
    await _loadGenderWiseAttendanceData('male');
    await _loadGenderWiseAttendanceData('female');
    await _loadGenderWiseAttendanceData('other');
  }

  Future<void> _openBranchDesignationEmployeeCountFilter() async {
    final originalBranchIds = List<int?>.from(branchDesignationBranchIds);
    final originalDesignationIds = List<int?>.from(branchDesignationIds);
    final originalBranchNames = List<String>.from(branchDesignationBranchNames);
    final originalBranchText = branchDesignationBranchController.text;
    final originalDesignationText = branchDesignationController.text;
    final applyFilter = await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Employee Count Filter", style: setFilterTextStyle(context), textAlign: TextAlign.start),
            InkWell(onTap: () => Navigator.pop(context, false), child: const Icon(Icons.close)),
          ],
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
        content: SingleChildScrollView(
          child: Column(
            children: [
              _branchDesignationBranchField(),
              _branchDesignationField(),
            ],
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                onPressed: () => Navigator.pop(context, true),
                title: "  Submit",
              ),
            ],
          ),
        ],
      ),
    );
    if (applyFilter != true) {
      branchDesignationBranchIds = originalBranchIds;
      branchDesignationIds = originalDesignationIds;
      branchDesignationBranchNames = originalBranchNames;
      branchDesignationBranchController.text = originalBranchText;
      branchDesignationController.text = originalDesignationText;
      return;
    }
    if (!mounted) return;

    setState(() {
      branchDesignationPage = 1;
    });
    await _loadBranchDesignationEmployeeCount();
  }

  void _clearBranchDesignationEmployeeCountFilters() {
    setState(() {
      branchDesignationBranchIds.clear();
      branchDesignationIds.clear();
      branchDesignationBranchNames.clear();
      branchDesignationBranchController.clear();
      branchDesignationController.clear();
      branchDesignationPage = 1;
      _branchDesignationEmployeeCountLoading = true;
    });
    _loadBranchDesignationEmployeeCount();
  }

  void _openBranchDesignationExportDialog() {
    final double height = MediaQuery.of(context).size.height;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15.0)),
        ),
        title: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Image.asset('assets/images/login_icon.png', height: 50, width: 200),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 5.0),
              child: Divider(thickness: 1),
            ),
          ],
        ),
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Download Or Share Excel File", style: setTitleStyle(context)),
              SizedBox(height: height * 0.02),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await _downloadBranchDesignationExcel(isDownload: true);
                      },
                      icon: const Icon(Icons.download),
                      label: const Text("Download"),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await _downloadBranchDesignationExcel(isDownload: false);
                      },
                      icon: const Icon(Icons.share),
                      label: const Text("Share"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _downloadBranchDesignationExcel({required bool isDownload}) async {
    var result = await checkConnectivity();
    if (!result) {
      connectionToast(context);
      return;
    }

    // Use the component's existing loader
    setState(() => _branchDesignationEmployeeCountLoading = true);

    final String url = "${AppColors.baseURL}dashboard/v1/branchDesignationWiseEmployeeCount";

    final Map<String, dynamic> req = {
      "companyMasterID": "$cmpId",
      "branchMasterID": branchDesignationBranchIds,
      "designationID": branchDesignationIds,
      "page": branchDesignationPage,
      "limit": branchDesignationLimit,
      "exportData": true,
    };

    await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
      final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final directory = await getTemporaryDirectory();
      final String filePath = "${directory.path}/BranchDesignationEmployeeCount_$timestamp.xlsx";
      final file = File(filePath);
      try {
        await file.writeAsBytes(resp.bodyBytes!);
        if (isDownload) {
          OpenFile.open(file.path);
        } else {
          Share.shareXFiles([XFile(filePath)], text: 'Branch Designation Wise Employee Count');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error saving or opening file'),
              duration: Duration(seconds: 1),
            ),
          );
        }
      }
      if (mounted) setState(() => _branchDesignationEmployeeCountLoading = false);
    }).catchError((e) {
      if (mounted) {
        setState(() => _branchDesignationEmployeeCountLoading = false);
        customToast("Error: ${e.toString()}");
      }
    });
  }

  // ── Employee Attrition Ratio filter methods ──────────────────────────────

  Future<void> _openAttritionFilter() async {
    // Snapshot current values so we can restore on cancel
    final origBranchIds = List<int?>.from(_attritionBranchIds);
    final origBranchNames = List<String>.from(_attritionBranchNames);
    final origBranchText = _attritionBranchController.text;
    final origTillMonth = _attritionTillMonthController.text;

    final apply = await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Attrition Filter", style: setFilterTextStyle(context), textAlign: TextAlign.start),
            InkWell(onTap: () => Navigator.pop(ctx, false), child: const Icon(Icons.close)),
          ],
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _attritionBranchField(),
              _attritionTillMonthField(ctx),
            ],
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(
                onPressed: () {
                  _attritionBranchIds.clear();
                  _attritionBranchNames.clear();
                  _attritionBranchController.clear();
                  Navigator.pop(ctx, true);
                },
                child: const Text("Clear"),
              ),
              CustomButton(
                onPressed: () => Navigator.pop(ctx, true),
                title: "  Apply",
              ),
            ],
          ),
        ],
      ),
    );

    if (apply != true) {
      // Restore on cancel
      _attritionBranchIds = origBranchIds;
      _attritionBranchNames = origBranchNames;
      _attritionBranchController.text = origBranchText;
      _attritionTillMonthController.text = origTillMonth;
      return;
    }
    if (!mounted) return;
    await _loadAttritionRatio();
  }

  void _clearAttritionFilters() {
    setState(() {
      _attritionBranchIds.clear();
      _attritionBranchNames.clear();
      _attritionBranchController.clear();
      // Reset tillMonth to current month
      final now = DateTime.now();
      _attritionTillMonthController.text = "${now.year}-${now.month.toString().padLeft(2, '0')}";
      _attritionLoading = true;
    });
    _loadAttritionRatio();
  }

  Widget _attritionBranchField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _attritionBranchController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
            return;
          }
          final data = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Branches(cmpid: cmpId.toString()),
            ),
          );
          if (data != null) {
            final selected = data as Branchs;
            setState(() {
              _attritionBranchIds = selected.selectedIds;
              _attritionBranchNames = selected.selectedBranch;
              _attritionBranchController.text = selected.selectedBranch.join("\n");
            });
          }
        },
        label: "Select Branch",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }

  Widget _attritionTillMonthField(BuildContext dialogContext) {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _attritionTillMonthController,
        readOnly: true,
        prefix: const Icon(Icons.date_range_sharp),
        label: "Till Month *",
        onTap: () async {
          final selectedDate = await showMonthPicker(
            context: dialogContext,
            monthPickerDialogSettings: MonthPickerDialogSettings(
              headerSettings: PickerHeaderSettings(
                headerCurrentPageTextStyle: const TextStyle(color: Colors.white),
                headerSelectedIntervalTextStyle: const TextStyle(color: Colors.white),
              ),
              dateButtonsSettings: PickerDateButtonsSettings(
                unselectedMonthsTextColor: Colors.black,
                selectedMonthBackgroundColor: AppColors.primaryColor,
              ),
            ),
            initialDate: DateTime.now(),
            firstDate: DateTime(2021),
            lastDate: DateTime.now(),
          );
          if (selectedDate != null && mounted) {
            setState(() {
              _attritionTillMonthController.text =
                  "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}";
            });
          }
        },
      ),
    );
  }

  Widget _branchDesignationBranchField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: branchDesignationBranchController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
            return;
          }

          final data = await Navigator.push(
            context,
            MaterialPageRoute(
              settings: RouteSettings(
                arguments: Branchs(branchDesignationBranchIds, branchDesignationBranchNames),
              ),
              builder: (context) => Branches(cmpid: cmpId.toString()),
            ),
          );
          if (data != null) {
            final selected = data as Branchs;
            branchDesignationBranchIds = selected.selectedIds;
            branchDesignationBranchNames = selected.selectedBranch;
            branchDesignationBranchController.text = selected.selectedBranch.join("\n");
          }
        },
        label: "Select Branch",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }

  Widget _branchDesignationField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: branchDesignationController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
            return;
          }

          final data = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MultipleDesignationFilter(cmpid: cmpId.toString()),
            ),
          );
          if (data != null) {
            final selected = data as multipleDesignations;
            branchDesignationIds = selected.selectedIds;
            branchDesignationController.text = selected.selectedDesignation.join("\n");
          }
        },
        label: "Select Designation",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }

  Widget employeeStatusCard() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: primaryDecoration(),
        child: ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: dataList.length,
          itemBuilder: (BuildContext context, int index) {
            return attendanceStatusCard(index);
          },
        ),
      ),
    );
  }

  // Attendance Status Card
  Widget attendanceStatusCard(int i) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Employee Status",
                style: setTitleStyle(context),
              ),
            ],
          ),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          Stack(
            children: [
              Visibility(
                visible: !_attendanceStatus || dataList.isNotEmpty,
                child: dataList.isNotEmpty
                    ? Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              customcard(
                                image: 'assets/images/total_employee.png',
                                title: "Total Employee",
                                desc: "${dataList[i].totalEmployee}",
                              ),
                              customcard(
                                image: 'assets/images/active_employee.png',
                                title: "Active Employee",
                                desc: "${dataList[i].totalActive}",
                              )
                            ],
                          ),
                          SizedBox(
                            height: MediaQuery.of(context).size.height * 0.01,
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              customcard(
                                image: 'assets/images/deactive_employee.png',
                                title: "Total Deactive",
                                desc: "${dataList[i].totalDeactive}",
                              ),
                              customcard(
                                image: 'assets/images/left_employee.png',
                                title: "Total Left Employee",
                                desc: "${dataList[i].totalLeftEmployee}",
                              )
                            ],
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                KElevatedBtn(
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => EmployeeStatusScreen(
                                            cmpId: cmpId!,
                                          ),
                                        ));
                                  },
                                  btnText: 'View',
                                ),
                              ],
                            ),
                          )
                        ],
                      )
                    : const Center(
                        child: EmptyWidget(msg: "Data Not Found!"),
                      ),
              ),
              Visibility(
                  visible: _attendanceStatus,
                  child: const Center(
                    child: CircularProgressIndicator(),
                  ))
            ],
          )
        ],
      ),
    );
  }

  // Employee Status chart
  SfCircularChart _buildDefaultDoughnutChart(i) {
    return SfCircularChart(
      palette: const [
        Colors.green,
        AppColors.primaryColor,
        Colors.red,
      ],
      legend: Legend(
        isVisible: true,
        overflowMode: LegendItemOverflowMode.wrap,
      ),
      series: _getDefaultDoughnutSeries(i),
      tooltipBehavior: _tooltipBehavior,
    );
  }

  // pie cheart punch in punchout
  SfCircularChart _punchInpunchout() {
    return SfCircularChart(
      tooltipBehavior: _tooltip,
      palette: [
        Colors.green,
        AppColors.primaryColor,
        Colors.grey.shade700,
        Colors.pinkAccent,
        Colors.blue,
        Colors.lightBlue
      ],
      legend: Legend(
        isVisible: true,
        overflowMode: LegendItemOverflowMode.wrap,
      ),
      series: _getpayrolldata(),
    );
  }

  // payroll bar graph
  SfCartesianChart _payroll() {
    return SfCartesianChart(
      tooltipBehavior: _tooltipPayroll,
      palette: const [Colors.green, Colors.red, Colors.yellow, Colors.blue],
      legend: Legend(isVisible: true, overflowMode: LegendItemOverflowMode.scroll, position: LegendPosition.bottom),
      primaryXAxis: CategoryAxis(),
      primaryYAxis: NumericAxis(),
      series: _getColumnSeries(),
    );
  }

  List<int?> branchIds = [];
  List<int?> departmentIds = [];
  List<int?> designationIds = [];
  List<int?> divisionIds = [];
  List<int?> workingAreaIds = [];
  final TextEditingController _branchController = TextEditingController();
  final TextEditingController _departmentController = TextEditingController();
  final TextEditingController _designationController = TextEditingController();
  final TextEditingController _divisionController = TextEditingController();
  final TextEditingController _workingAreaController = TextEditingController();

  // punchIn PunchOut Card
  Widget punchInPunchOutCard(index, {bool showHeader = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (showHeader)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Punch In & Punch Out",
                style: setTitleStyle(context),
              ),
              TextButton(onPressed: _openPunchInOutCardFilter, child: const Text("Filter Data"))
            ],
          ),
        Stack(
          children: [
            Visibility(
              visible: !_punchInDash || punchInPunchOutList.isNotEmpty,
              child: punchInPunchOutList.isNotEmpty
                  ? Column(
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            customCard(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CommonPunchStatusHrScreen(
                                        cmpId: cmpId!,
                                        filterData: datePunchInPunchOut != null
                                            ? DateFormat('yyyy-MM-dd').format(datePunchInPunchOut)
                                            : DateFormat('yyyy-MM-dd').format(DateTime.now()),
                                        appBarTitle: "Total Active Employee",
                                        branchIds: branchIds,
                                        departmentIds: departmentIds,
                                        designationIds: designationIds,
                                        divisionIds: divisionIds,
                                        workingAreaIds: workingAreaIds,
                                        type: '',
                                      ),
                                    ));
                              },
                              image: 'assets/images/total_employee.png',
                              title: "Total Active Employee",
                              desc:
                                  "${punchInPunchOutList[index].totalActive == null || punchInPunchOutList[index].totalActive == "" ? "" : punchInPunchOutList[index].totalActive}",
                            ),
                            customCard(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CommonPunchStatusHrScreen(
                                        cmpId: cmpId!,
                                        filterData: datePunchInPunchOut != null
                                            ? DateFormat('yyyy-MM-dd').format(datePunchInPunchOut)
                                            : DateFormat('yyyy-MM-dd').format(DateTime.now()),
                                        appBarTitle: "Punch In",
                                        branchIds: branchIds,
                                        departmentIds: departmentIds,
                                        designationIds: designationIds,
                                        divisionIds: divisionIds,
                                        workingAreaIds: workingAreaIds,
                                        type: 'in',
                                      ),
                                    ));
                              },
                              image: 'assets/images/punchin.png',
                              title: "Punch In",
                              desc:
                                  "${punchInPunchOutList[index].totalPunchin == null || punchInPunchOutList[index].totalPunchin == "" ? "" : punchInPunchOutList[index].totalPunchin}",
                            )
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.01,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            customCard(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CommonPunchStatusHrScreen(
                                        cmpId: cmpId!,
                                        filterData: datePunchInPunchOut != null
                                            ? DateFormat('yyyy-MM-dd').format(datePunchInPunchOut)
                                            : DateFormat('yyyy-MM-dd').format(DateTime.now()),
                                        appBarTitle: "Punch Out",
                                        branchIds: branchIds,
                                        departmentIds: departmentIds,
                                        designationIds: designationIds,
                                        divisionIds: divisionIds,
                                        workingAreaIds: workingAreaIds,
                                        type: 'out',
                                      ),
                                    ));
                              },
                              image: 'assets/images/punchout.png',
                              title: "Punch Out",
                              desc:
                                  "${punchInPunchOutList[index].totalPunchout == null || punchInPunchOutList[index].totalPunchout == "" ? "" : punchInPunchOutList[index].totalPunchout}",
                            ),
                            customCard(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => CommonPunchStatusHrScreen(
                                        cmpId: cmpId!,
                                        filterData: datePunchInPunchOut != null
                                            ? DateFormat('yyyy-MM-dd').format(datePunchInPunchOut)
                                            : DateFormat('yyyy-MM-dd').format(DateTime.now()),
                                        appBarTitle: "Not Punch In",
                                        branchIds: branchIds,
                                        departmentIds: departmentIds,
                                        designationIds: designationIds,
                                        divisionIds: divisionIds,
                                        workingAreaIds: workingAreaIds,
                                        type: 'notIn',
                                      ),
                                    ));
                              },
                              image: 'assets/images/left_employee.png',
                              title: "Not Punch In",
                              desc:
                                  "${punchInPunchOutList[index].totalNotPunchin == null || punchInPunchOutList[index].totalNotPunchin == "" ? "" : punchInPunchOutList[index].totalNotPunchin}",
                            )
                          ],
                        ),
                      ],
                    )
                  : const Center(
                      child: EmptyWidget(msg: "Data Not Found!"),
                    ),
            ),
            Visibility(
                visible: _punchInDash,
                child: const Center(
                  child: CircularProgressIndicator(),
                ))
          ],
        )
      ],
    );
  }

  int? missPunchBranch;

  // Attendance
  bool isCardView = false;
  SfCartesianChart _attendance() {
    return SfCartesianChart(
      palette: [
        Colors.green,
        Colors.red,
        Colors.purple,
        Colors.pinkAccent.shade100,
        Colors.lightBlue.shade200,
        Colors.blue,
        Colors.orange,
      ],
      legend:
          Legend(position: LegendPosition.bottom, isVisible: !isCardView, overflowMode: LegendItemOverflowMode.scroll),
      primaryXAxis: CategoryAxis(
        majorGridLines: const MajorGridLines(width: 0),
      ),
      primaryYAxis: NumericAxis(),
      series: _getStackedColumnSeries(),
      tooltipBehavior: TooltipBehavior(enable: true),
    );
  }

  _getPunchInOutDashDate() => Padding(
        padding: setTextFormPaddingStyle(context),
        child: KFormField(
          controller: punchInOutDateController,
          readOnly: true,
          alignVertical: TextAlignVertical.bottom,
          onTap: () async {
            FocusScope.of(context).requestFocus(FocusNode());
            showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime(2050),
            ).then((value) {
              if (value != null) {
                if (mounted) {
                  datePunchInPunchOut = value;
                  setState(() {
                    punchInOutDateController.text = DateFormat('dd-MM-yyyy').format(value);
                  });
                }
              }
            });
          },
          hint: "Select Date *",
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

  Widget _branch() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _branchController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
          } else if (cmpId != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => Branches(
                    cmpid: cmpId.toString(),
                  ),
                ));
            if (data != null) {
              Branchs mydata = data as Branchs;
              branchIds = mydata.selectedIds;
              print(branchIds);
              _branchController.text = mydata.selectedBranch.join("\n");
            }
          }
        },
        label: "Select Branch",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _departMent() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _departmentController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
          } else if (cmpId != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DepartmentSelectScreen(
                    cmpid: cmpId.toString(),
                  ),
                ));
            if (data != null) {
              departments mydata = data as departments;
              departmentIds = mydata.selectedIds;
              _departmentController.text = mydata.selectedDepartment.join("\n");
            }
          }
        },
        label: "Select Department",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _designationDrop() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _designationController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
          } else if (cmpId != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MultipleDesignationFilter(
                    cmpid: cmpId.toString(),
                  ),
                ));
            if (data != null) {
              multipleDesignations mydata = data as multipleDesignations;
              designationIds = mydata.selectedIds;
              _designationController.text = mydata.selectedDesignation.join("\n");
            }
          }
        },
        label: "Select Designation",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _division() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _divisionController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
          } else if (cmpId != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MultipleDivisionFilter(
                    cmpId: cmpId.toString(),
                  ),
                ));
            if (data != null) {
              multipleDivision mydata = data as multipleDivision;
              divisionIds = mydata.selectedIds;
              _divisionController.text = mydata.selectedDivision.join("\n");
            }
          }
        },
        label: "Select Division",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget _workingArea() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _workingAreaController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
          } else if (cmpId != null) {
            var data = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MultipleWorkingAreaFilter(
                    cmpId: cmpId.toString(),
                  ),
                ));
            if (data != null) {
              multipleWorkingArea mydata = data as multipleWorkingArea;
              workingAreaIds = mydata.selectedIds;
              _workingAreaController.text = mydata.selectedWorkingArea.join("\n");
            }
          }
        },
        label: "Select Working Area",
        suffix: Icon(
          Icons.arrow_forward_ios,
          size: MediaQuery.of(context).size.height * 0.025,
        ),
      ),
    );
  }

  Widget filterCard() {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: MediaQuery.of(context).size.height * 0.01,
        horizontal: MediaQuery.of(context).size.width * 0.02,
      ),
      child: Container(
        decoration: primaryDecoration(),
        padding: const EdgeInsets.all(5),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.width * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.3,
                    child: TextFormField(
                      readOnly: true,
                      controller: startDateCtrl,
                      style: setTitleStyle(context),
                      decoration: InputDecoration(
                        isDense: true,
                        labelText: 'From Date',
                        labelStyle: setTitleStyle(context),
                        constraints: BoxConstraints.tight(Size(
                          MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                          MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                        )),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.3,
                    child: TextFormField(
                      readOnly: true,
                      controller: endDateCtrl,
                      style: setTitleStyle(context),
                      decoration: InputDecoration(
                        isDense: true,
                        labelText: 'To Date',
                        labelStyle: setTitleStyle(context),
                        constraints: BoxConstraints.tight(Size(
                          MediaQuery.of(context).size.width >= 600 ? 270 : 150,
                          MediaQuery.of(context).size.height >= 1000 ? 90 : 45,
                        )),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.01,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<DoughnutSeries<ChartAttendanceData, String>> _getDefaultDoughnutSeries(int i) {
    return <DoughnutSeries<ChartAttendanceData, String>>[
      DoughnutSeries<ChartAttendanceData, String>(
          radius: '80%',
          explode: true,
          dataSource: <ChartAttendanceData>[
            ChartAttendanceData(
              x: 'Active : ${dataList[i].totalActive}',
              y: dataList[i].totalActive,
            ),
            ChartAttendanceData(
              x: 'Deactive : ${dataList[i].totalDeactive}',
              y: dataList[i].totalDeactive,
            ),
            ChartAttendanceData(
              x: 'Left : ${dataList[i].totalLeftEmployee}',
              y: dataList[i].totalLeftEmployee,
            ),
          ],
          enableTooltip: true,
          xValueMapper: (ChartAttendanceData data, _) => data.x as String,
          yValueMapper: (ChartAttendanceData data, _) => data.y,
          dataLabelMapper: (ChartAttendanceData data, _) => data.text,
          dataLabelSettings: const DataLabelSettings(isVisible: true))
    ];
  }

  List<PieSeries<ChartAttendanceData, String>> _getpayrolldata() {
    return <PieSeries<ChartAttendanceData, String>>[
      PieSeries<ChartAttendanceData, String>(
          radius: '80%',
          explode: true,
          dataSource: <ChartAttendanceData>[
            ChartAttendanceData(
              x: 'Punch In : ${punchPieData?.totalPunchin}',
              y: punchPieData?.totalPunchin,
            ),
            ChartAttendanceData(
              x: 'Punch Out : ${punchPieData?.totalPunchout}',
              y: punchPieData?.totalPunchout,
            ),
            ChartAttendanceData(
              x: 'Not Punch In : ${punchPieData?.totalNotpunchin}',
              y: punchPieData?.totalNotpunchin,
            ),
            ChartAttendanceData(
              x: 'On Leave : ${punchPieData?.totalOnLeave}',
              y: punchPieData?.totalOnLeave,
            ),
            ChartAttendanceData(
              x: 'Week Off : ${punchPieData?.totalWeekoff}',
              y: punchPieData?.totalWeekoff,
            ),
            ChartAttendanceData(
              x: 'Holiday : ${punchPieData?.totalOnHoliday}',
              y: punchPieData?.totalOnHoliday,
            ),
          ],
          enableTooltip: true,
          xValueMapper: (ChartAttendanceData data, _) => data.x as String,
          yValueMapper: (ChartAttendanceData data, _) => data.y,
          dataLabelMapper: (ChartAttendanceData data, _) => data.text,
          dataLabelSettings: const DataLabelSettings(isVisible: true))
    ];
  }

  List<ColumnSeries<ChartSampleData, String>> _getColumnSeries() {
    return <ColumnSeries<ChartSampleData, String>>[
      ColumnSeries<ChartSampleData, String>(
        name: "Gross",
        spacing: 0.5,
        enableTooltip: true,
        pointColorMapper: (ChartSampleData data, _) => data.pointColor,
        xValueMapper: (ChartSampleData data, _) => data.x as String,
        yValueMapper: (ChartSampleData data, _) => data.y,
        dataLabelMapper: (ChartSampleData data, _) => data.text,
        dataLabelSettings: const DataLabelSettings(isVisible: true, alignment: ChartAlignment.center),
        dataSource: <ChartSampleData>[
          ChartSampleData(x: 'Gross', y: payrollData?.gross, pointColor: Colors.green),
        ],
      ),
      ColumnSeries<ChartSampleData, String>(
        name: "Deduction",
        enableTooltip: true,
        spacing: 0.5,
        pointColorMapper: (ChartSampleData data, _) => data.pointColor,
        xValueMapper: (ChartSampleData data, _) => data.x as String,
        yValueMapper: (ChartSampleData data, _) => data.y,
        dataLabelMapper: (ChartSampleData data, _) => data.text,
        dataLabelSettings: const DataLabelSettings(isVisible: true),
        dataSource: <ChartSampleData>[
          ChartSampleData(x: 'Deduction', y: payrollData?.employeeSideDeduction, pointColor: Colors.red),
        ],
      ),
      ColumnSeries<ChartSampleData, String>(
        name: "Net",
        enableTooltip: true,
        spacing: 0.5,
        pointColorMapper: (ChartSampleData data, _) => data.pointColor,
        xValueMapper: (ChartSampleData data, _) => data.x as String,
        yValueMapper: (ChartSampleData data, _) => data.y,
        dataLabelMapper: (ChartSampleData data, _) => data.text,
        dataLabelSettings: const DataLabelSettings(isVisible: true),
        dataSource: <ChartSampleData>[
          ChartSampleData(x: 'Net', y: payrollData?.netpay, pointColor: Colors.yellow),
        ],
      ),
      ColumnSeries<ChartSampleData, String>(
        name: "CTC",
        enableTooltip: true,
        spacing: 1,
        pointColorMapper: (ChartSampleData data, _) => data.pointColor,
        xValueMapper: (ChartSampleData data, _) => data.x as String,
        yValueMapper: (ChartSampleData data, _) => data.y,
        dataLabelMapper: (ChartSampleData data, _) => data.text,
        dataLabelSettings: const DataLabelSettings(isVisible: true),
        dataSource: <ChartSampleData>[
          ChartSampleData(x: 'CTC', y: payrollData?.ctc, pointColor: Colors.blue),
        ],
      ),
    ];
  }

  List<StackedColumnSeries<ChartSampleData, String>> _getStackedColumnSeries() {
    return <StackedColumnSeries<ChartSampleData, String>>[
      StackedColumnSeries<ChartSampleData, String>(
          dataSource: chartData,
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.Present,
          dataLabelMapper: (ChartSampleData data, _) => data.text,
          name: 'Present'),
      StackedColumnSeries<ChartSampleData, String>(
          dataSource: chartData,
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.Absent,
          dataLabelMapper: (ChartSampleData data, _) => data.text,
          name: 'Absent'),
      StackedColumnSeries<ChartSampleData, String>(
          dataSource: chartData,
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.MissPunch,
          dataLabelMapper: (ChartSampleData data, _) => data.text,
          name: 'Missing Punch'),
      StackedColumnSeries<ChartSampleData, String>(
          dataSource: chartData,
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.Leave,
          dataLabelMapper: (ChartSampleData data, _) => data.text,
          name: 'Leave'),
      StackedColumnSeries<ChartSampleData, String>(
          dataSource: chartData,
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.Holiday,
          dataLabelMapper: (ChartSampleData data, _) => data.text,
          name: 'Holiday'),
      StackedColumnSeries<ChartSampleData, String>(
          dataSource: chartData,
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.weekoff,
          dataLabelMapper: (ChartSampleData data, _) => data.text,
          name: 'Weekly Off'),
      StackedColumnSeries<ChartSampleData, String>(
          dataSource: chartData,
          xValueMapper: (ChartSampleData sales, _) => sales.x as String,
          yValueMapper: (ChartSampleData sales, _) => sales.Halfday,
          dataLabelMapper: (ChartSampleData data, _) => data.text,
          name: 'Half Day'),
    ];
  }

  Widget customCard({
    required String title,
    required String desc,
    required String image,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Stack(
        alignment: Alignment.topRight,
        children: [
          Container(
            width: MediaQuery.of(context).size.width * 0.4,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: MediaQuery.of(context).size.height * 0.015,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    image,
                    width: MediaQuery.of(context).size.width / 12,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: setTitleStyle(context),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "$desc",
                    style: setGreyTitleStyle(context),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: null,
            icon: Icon(
              Icons.info_outline,
              size: 19,
              color: AppColors.infoIconColor,
            ),
          )
        ],
      ),
    );
  }

  Widget customcard({
    required String title,
    required String desc,
    required String image,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width * 0.4,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: MediaQuery.of(context).size.height * 0.015,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              width: MediaQuery.of(context).size.width / 12,
            ),
            Text(
              "$title",
              style: setTitleStyle(context),
              textAlign: TextAlign.center,
            ),
            Text(
              "$desc",
              style: setTitleStyle(context),
            ),
          ],
        ),
      ),
    );
  }

  // ── Branch Department Wise Attendance ────────────────────────────────────

  Future<void> _loadBranchDepartmentWiseAttendance() async {
    if (cmpId == null) return;
    if (mounted) setState(() => _attendanceLoading = true);

    final result = await checkConnectivity();
    if (!result) {
      if (mounted) {
        setState(() => _attendanceLoading = false);
        connectionToast(context);
      }
      return;
    }

    // Convert date from dd-MM-yyyy to yyyy-MM-dd for API
    String apiDate = _attendanceDateController.text;
    if (apiDate.isNotEmpty) {
      try {
        DateTime parsedDate = DateFormat("dd-MM-yyyy").parse(apiDate);
        apiDate = DateFormat("yyyy-MM-dd").format(parsedDate);
      } catch (e) {
        apiDate = DateFormat("yyyy-MM-dd").format(DateTime.now());
      }
    }

    final request = {
      "companyMasterID": cmpId.toString(),
      "branchMasterID": _attendanceBranchIds.whereType<int>().toList(),
      "departmentID": _attendanceDepartmentIds.whereType<int>().toList(),
      "designationID": [],
      "shiftID": _attendanceShiftIds.whereType<int>().toList(),
      "page": _attendancePage,
      "limit": _attendanceLimit,
      "attendanceDate": apiDate,
      "exportData": false,
    };

    await Network.postRequest<attendance.BranchDepartmentWiseAttendanceModel>(
      url: "${AppColors.baseURL}dashboard/v1/branchDepartmentWiseAttendanceCount",
      body: jsonEncode(request),
      fromJson: (json) => attendance.BranchDepartmentWiseAttendanceModel.fromJson(json),
    ).then((resp) {
      if (!mounted) return;
      if (resp.status == 200) {
        setState(() {
          _attendanceData = resp.data ?? [];
          _attendanceTotals = resp.total;
          _attendanceTotalCount = resp.totalCount ?? 0;
          _attendanceLoading = false;
        });
      } else if (resp.status == sessionTimeout) {
        setState(() => _attendanceLoading = false);
        SessionExpireAlert().show(context);
      } else {
        setState(() {
          _attendanceData = [];
          _attendanceLoading = false;
        });
        customToast(resp.message ?? AppColors.baseError);
      }
    }).catchError((e) {
      if (mounted) {
        setState(() => _attendanceLoading = false);
        customToast(e.toString());
      }
    });
  }

  Future<void> _openAttendanceFilter() async {
    // Show loading while fetching shifts
    setState(() {
      _attendanceLoading = true;
    });

    // Load shifts before opening dialog
    await _loadAttendanceShifts();

    setState(() {
      _attendanceLoading = false;
    });

    final apply = await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Attendance Filter", style: setFilterTextStyle(context), textAlign: TextAlign.start),
            InkWell(onTap: () => Navigator.pop(ctx, false), child: const Icon(Icons.close)),
          ],
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _attendanceBranchField(),
              _attendanceDepartmentField(),
              _attendanceShiftField(),
              _attendanceDateField(ctx),
            ],
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                onPressed: () => Navigator.pop(ctx, true),
                title: "    SUBMIT",
              ),
            ],
          ),
        ],
      ),
    );

    if (apply != true) {
      return;
    }
    if (!mounted) return;
    _attendancePage = 1;
    await _loadBranchDepartmentWiseAttendance();
  }

  void _clearAttendanceFilters() {
    setState(() {
      _attendanceBranchIds.clear();
      _attendanceBranchNames.clear();
      _attendanceBranchController.clear();
      _attendanceDepartmentIds.clear();
      _attendanceDepartmentNames.clear();
      _attendanceDepartmentController.clear();
      _attendanceShiftIds.clear();
      _attendanceShiftNames.clear();
      _attendanceShiftController.clear();
      _selectedAttendanceShift = null;
      _attendancePage = 1;
      final now = DateTime.now();
      _attendanceDateController.text = DateFormat("dd-MM-yyyy").format(now);
      _attendanceLoading = true;
    });
    _loadBranchDepartmentWiseAttendance();
  }

  Future<void> _loadAttendanceShifts() async {
    if (cmpId == null) return;

    var result = await checkConnectivity();
    if (!result) {
      connectionToast(context);
      return;
    }

    String url = "${AppColors.baseURL}shift/v1/getactiveshiftbycompanyid/$cmpId";

    await Network.getRequest<shift.ActiveShiftModel>(
      url: url,
      fromJson: (json) => shift.ActiveShiftModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        setState(() {
          _activeShiftList.clear();
          resp.data?.forEach((element) {
            _activeShiftList.add(element);
          });
        });
      } else if (resp.status == sessionTimeout) {
        SessionExpireAlert().show(context);
      }
    }).catchError((e) {
      if (mounted) customToast(e.toString());
    });
  }

  Widget _attendanceBranchField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _attendanceBranchController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
            return;
          }
          final data = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Branches(cmpid: cmpId.toString()),
            ),
          );
          if (data != null) {
            final selected = data as Branchs;
            setState(() {
              _attendanceBranchIds = selected.selectedIds;
              _attendanceBranchNames = selected.selectedBranch;
              _attendanceBranchController.text = selected.selectedBranch.join("\n");
            });
          }
        },
        label: "Select Branch",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }

  Widget _attendanceDepartmentField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _attendanceDepartmentController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
            return;
          }
          final data = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => MultipleDesignationFilter(cmpid: cmpId.toString()),
            ),
          );
          if (data != null) {
            final selected = data as multipleDesignations;
            setState(() {
              _attendanceDepartmentIds = selected.selectedIds;
              _attendanceDepartmentNames = selected.selectedDesignation;
              _attendanceDepartmentController.text = selected.selectedDesignation.join("\n");
            });
          }
        },
        label: "Select Department",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }

  Widget _attendanceShiftField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: DropdownSearch<shift.Data>(
        selectedItem: _selectedAttendanceShift,
        popupProps: PopupProps.menu(
          showSearchBox: true,
          searchFieldProps: TextFieldProps(
            style: setTeamTextStyle(context),
          ),
        ),
        dropdownButtonProps: DropdownButtonProps(
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
        ),
        dropdownDecoratorProps: DropDownDecoratorProps(
          baseStyle: setTeamTextStyle(context),
          dropdownSearchDecoration: InputDecoration(
            labelText: "Select Shift",
            labelStyle: setTitleStyle(context),
            focusedBorder: OutlineInputBorder(
              borderSide: const BorderSide(
                color: AppColors.primaryColor,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12.0),
            ),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderSide: const BorderSide(
                color: Colors.grey,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(12.0),
            ),
            isDense: true,
          ),
        ),
        onChanged: (shift.Data? data) {
          setState(() {
            _selectedAttendanceShift = data;
            if (data != null) {
              _attendanceShiftIds = [data.shiftID];
              _attendanceShiftNames = [data.shiftName ?? ''];
            } else {
              _attendanceShiftIds.clear();
              _attendanceShiftNames.clear();
            }
          });
        },
        itemAsString: (shift.Data value) => "${value.shiftName}",
        items: _activeShiftList,
      ),
    );
  }

  Widget _attendanceDateField(BuildContext dialogContext) {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _attendanceDateController,
        readOnly: true,
        onTap: () async {
          FocusScope.of(context).requestFocus(FocusNode());
          showDatePicker(
            context: dialogContext,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2050),
          ).then((value) {
            if (value != null) {
              setState(() {
                _attendanceDateController.text = DateFormat('dd-MM-yyyy').format(value);
              });
            }
          });
        },
        hint: "Date *",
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

  void _onAttendancePreviousPage() {
    if (_attendancePage > 1) {
      setState(() => _attendancePage--);
      _loadBranchDepartmentWiseAttendance();
    }
  }

  void _onAttendanceNextPage() {
    final totalPages = (_attendanceTotalCount / _attendanceLimit).ceil();
    if (_attendancePage < totalPages) {
      setState(() => _attendancePage++);
      _loadBranchDepartmentWiseAttendance();
    }
  }

  void _openAttendanceExportDialog() {
    final double height = MediaQuery.of(context).size.height;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15.0)),
        ),
        title: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Flexible(
                  child: Image.asset('assets/images/login_icon.png', height: 50, width: 200),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(ctx),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 5.0),
              child: Divider(thickness: 1),
            ),
          ],
        ),
        actions: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text("Download Or Share Excel File", style: setTitleStyle(context)),
              SizedBox(height: height * 0.02),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await _downloadAttendanceExcel(isDownload: true);
                      },
                      icon: const Icon(Icons.download),
                      label: const Text("Download"),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        Navigator.pop(ctx);
                        await _downloadAttendanceExcel(isDownload: false);
                      },
                      icon: const Icon(Icons.share),
                      label: const Text("Share"),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _downloadAttendanceExcel({required bool isDownload}) async {
    var result = await checkConnectivity();
    if (!result) {
      connectionToast(context);
      return;
    }

    // Use the component's existing loader
    setState(() => _attendanceLoading = true);

    // Convert dd-MM-yyyy → yyyy-MM-dd for API
    String apiDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    if (_attendanceDateController.text.isNotEmpty) {
      try {
        apiDate = DateFormat('yyyy-MM-dd').format(DateFormat('dd-MM-yyyy').parse(_attendanceDateController.text));
      } catch (_) {}
    }

    final String url = "${AppColors.baseURL}dashboard/v1/branchDepartmentWiseAttendanceCount";

    final Map<String, dynamic> req = {
      "companyMasterID": "$cmpId",
      "branchMasterID": _attendanceBranchIds,
      "departmentID": _attendanceDepartmentIds,
      "designationID": [],
      "shiftID": _attendanceShiftIds.isNotEmpty ? _attendanceShiftIds.first : null,
      "page": _attendancePage,
      "limit": _attendanceLimit,
      "attendanceDate": apiDate,
      "exportData": true,
    };

    await Network().downloadGatePassSheet(url, jsonEncode(req)).then((resp) async {
      final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final directory = await getTemporaryDirectory();
      final String filePath = "${directory.path}/BranchDeptAttendance_$timestamp.xlsx";
      final file = File(filePath);
      try {
        await file.writeAsBytes(resp.bodyBytes!);
        if (isDownload) {
          OpenFile.open(file.path);
        } else {
          Share.shareXFiles([XFile(filePath)], text: 'Branch Department Wise Attendance');
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Error saving or opening file'),
              duration: Duration(seconds: 1),
            ),
          );
        }
      }
      if (mounted) setState(() => _attendanceLoading = false);
    }).catchError((e) {
      if (mounted) {
        setState(() => _attendanceLoading = false);
        customToast("Error: ${e.toString()}");
      }
    });
  }

  // ── Attendance Date Wise ─────────────────────────────────────────────────

  Future<void> _loadDateWiseAttendance() async {
    if (_dateWiseFromDate == null || _dateWiseToDate == null) return;

    setState(() => _dateWiseAttendanceLoading = true);

    var result = await checkConnectivity();
    if (!result) {
      if (mounted) {
        setState(() => _dateWiseAttendanceLoading = false);
        connectionToast(context);
      }
      return;
    }

    final String url = "${AppColors.baseURL}dashboard/v1/branchDepartmentWiseAttendanceDateWiseCount";

    final Map<String, dynamic> req = {
      "companyMasterID": "$cmpId",
      "branchMasterID": _dateWiseAttendanceBranchIds,
      "departmentID": _dateWiseAttendanceDepartmentIds,
      "shiftID": _dateWiseAttendanceShiftId,
      "fromdate": "${_dateWiseFromDate!.toUtc().toIso8601String()}",
      "todate": "${_dateWiseToDate!.toUtc().toIso8601String()}",
      "showFields": _dateWiseShowFields,
    };

    await Network.postRequest<datewise.AttendanceDateWiseModel>(
      url: url,
      body: jsonEncode(req),
      fromJson: (json) => datewise.AttendanceDateWiseModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200) {
        if (mounted) {
          setState(() {
            _dateWiseAttendanceData = resp.data;
            _dateWiseAttendanceLoading = false;
          });
        }
      } else if (resp.status == sessionTimeout) {
        if (mounted) setState(() => _dateWiseAttendanceLoading = false);
        SessionExpireAlert().show(context);
      } else {
        if (mounted) {
          setState(() => _dateWiseAttendanceLoading = false);
          customToast(resp.message ?? AppColors.baseError);
        }
      }
    }).catchError((e) {
      if (mounted) {
        setState(() => _dateWiseAttendanceLoading = false);
        customToast(e.toString());
      }
    });
  }

  Future<void> _openDateWiseAttendanceFilter() async {
    // Load shifts before opening dialog
    setState(() => _dateWiseAttendanceLoading = true);
    await _loadDateWiseShifts();
    setState(() => _dateWiseAttendanceLoading = false);

    final apply = await showDialog<bool>(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext ctx) => AlertDialog(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("Attendance Filter", style: setFilterTextStyle(context)),
            InkWell(onTap: () => Navigator.pop(ctx, false), child: const Icon(Icons.close)),
          ],
        ),
        insetPadding: setPaddingStyle(context),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(15.0))),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _dateWiseBranchField(),
              _dateWiseDepartmentField(),
              _dateWiseShiftField(),
              _dateWiseDateField(_dateWiseFromDateController, "Select Start Date *", isStart: true, dialogContext: ctx),
              _dateWiseDateField(_dateWiseToDateController, "Select End Date *", isStart: false, dialogContext: ctx),
              _dateWiseShowFieldsField(),
            ],
          ),
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomButton(
                onPressed: () => Navigator.pop(ctx, true),
                title: "    SUBMIT",
              ),
            ],
          ),
        ],
      ),
    );

    if (apply != true) return;
    if (_dateWiseFromDate == null || _dateWiseToDate == null) {
      customToast("Please select both start and end dates");
      return;
    }
    if (!mounted) return;
    await _loadDateWiseAttendance();
  }

  void _clearDateWiseAttendanceFilters() {
    setState(() {
      _dateWiseAttendanceBranchIds.clear();
      _dateWiseAttendanceBranchNames.clear();
      _dateWiseBranchController.clear();
      _dateWiseAttendanceDepartmentIds.clear();
      _dateWiseAttendanceDepartmentNames.clear();
      _dateWiseDepartmentController.clear();
      _dateWiseAttendanceShiftId = null;
      _selectedDateWiseShift = null;
      _dateWiseShowFields = ["P", "A", "W", "H"];
      _setDefaultDateWiseAttendanceRange();
    });

    _loadDateWiseAttendance();
  }

  Future<void> _loadDateWiseShifts() async {
    if (cmpId == null) return;
    var result = await checkConnectivity();
    if (!result) return;

    final String url = "${AppColors.baseURL}shift/v1/getactiveshiftbycompanyid/$cmpId";
    await Network.getRequest<shift.ActiveShiftModel>(
      url: url,
      fromJson: (json) => shift.ActiveShiftModel.fromJson(json),
    ).then((resp) {
      if (resp.status == 200 && mounted) {
        setState(() {
          _dateWiseShiftList
            ..clear()
            ..addAll(resp.data ?? []);
        });
      }
    }).catchError((e) {
      if (mounted) customToast(e.toString());
    });
  }

  Widget _dateWiseBranchField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _dateWiseBranchController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
            return;
          }
          final data = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Branches(cmpid: cmpId.toString())),
          );
          if (data != null) {
            final selected = data as Branchs;
            setState(() {
              _dateWiseAttendanceBranchIds = selected.selectedIds;
              _dateWiseAttendanceBranchNames = selected.selectedBranch;
              _dateWiseBranchController.text = selected.selectedBranch.join("\n");
            });
          }
        },
        label: "Select Branch",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }

  Widget _dateWiseDepartmentField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: _dateWiseDepartmentController,
        readOnly: true,
        maxLines: 4,
        onTap: () async {
          if (cmpId == null) {
            customToast("Please Select Your Company !");
            return;
          }
          final data = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DepartmentSelectScreen(cmpid: cmpId.toString())),
          );
          if (data != null) {
            final selected = data as departments;
            setState(() {
              _dateWiseAttendanceDepartmentIds = selected.selectedIds;
              _dateWiseAttendanceDepartmentNames = selected.selectedDepartment;
              _dateWiseDepartmentController.text = selected.selectedDepartment.join("\n");
            });
          }
        },
        label: "Select Department",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }

  Widget _dateWiseShiftField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: DropdownSearch<shift.Data>(
        selectedItem: _selectedDateWiseShift,
        popupProps: PopupProps.menu(
          showSearchBox: true,
          searchFieldProps: TextFieldProps(style: setTeamTextStyle(context)),
        ),
        dropdownButtonProps: DropdownButtonProps(
          icon: const Icon(Icons.arrow_drop_down),
          iconSize: MediaQuery.of(context).size.width / 15,
        ),
        dropdownDecoratorProps: DropDownDecoratorProps(
          baseStyle: setTeamTextStyle(context),
          dropdownSearchDecoration: InputDecoration(
            labelText: "Select Shift",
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
        onChanged: (shift.Data? data) {
          setState(() {
            _selectedDateWiseShift = data;
            _dateWiseAttendanceShiftId = data?.shiftID;
          });
        },
        itemAsString: (shift.Data value) => "${value.shiftName}",
        items: _dateWiseShiftList,
      ),
    );
  }

  Widget _dateWiseDateField(
    TextEditingController controller,
    String hint, {
    required bool isStart,
    required BuildContext dialogContext,
  }) {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: controller,
        readOnly: true,
        onTap: () async {
          FocusScope.of(context).requestFocus(FocusNode());
          showDatePicker(
            context: dialogContext,
            initialDate: DateTime.now(),
            firstDate: DateTime(2000),
            lastDate: DateTime(2050),
          ).then((value) {
            if (value != null) {
              // Validate end date not before start date
              if (!isStart && _dateWiseFromDate != null && value.isBefore(_dateWiseFromDate!)) {
                customToast("End date cannot be before the start date");
                return;
              }
              if (isStart && _dateWiseToDate != null && value.isAfter(_dateWiseToDate!)) {
                customToast("Start date cannot be after the end date");
                return;
              }
              setState(() {
                if (isStart) {
                  _dateWiseFromDate = value;
                } else {
                  _dateWiseToDate = value;
                }
                controller.text = DateFormat('dd-MM-yyyy').format(value);
              });
            }
          });
        },
        hint: hint,
        suffix: Icon(Icons.date_range, size: MediaQuery.of(context).size.height * 0.025),
        validator: (args) {
          if (args.toString().isEmpty) return "This field is required";
          return null;
        },
      ),
    );
  }

  Widget _dateWiseShowFieldsField() {
    return Padding(
      padding: setTextFormPaddingStyle(context),
      child: KFormField(
        controller: TextEditingController(
          text: _dateWiseShowFields.isEmpty ? 'None selected' : _dateWiseShowFields.join(", "),
        ),
        readOnly: true,
        onTap: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AttendanceShowFieldsScreen(
                initialSelected: List<String>.from(_dateWiseShowFields),
              ),
            ),
          );
          if (result != null) {
            final data = result as AttendanceShowFieldsData;
            setState(() {
              _dateWiseShowFields = data.selectedFields;
            });
          }
        },
        label: "Show Fields",
        suffix: Icon(Icons.arrow_forward_ios, size: MediaQuery.of(context).size.height * 0.025),
      ),
    );
  }
}

class ChartSampleData {
  ChartSampleData({
    this.y,
    this.x,
    this.Present,
    this.Halfday,
    this.MissPunch,
    this.Holiday,
    this.weekoff,
    this.Leave,
    this.Absent,
    this.pointColor,
    this.size,
    this.text,
    this.open,
    this.close,
    this.low,
    this.high,
    this.volume,
  });

  final dynamic x;
  final num? Present, y, close, Halfday, MissPunch, Holiday, weekoff, Leave, Absent, size, open, low, high, volume;
  final Color? pointColor;
  final String? text;
}

class ChartAttendanceData {
  ChartAttendanceData(
      {this.x,
      this.y,
      this.xValue,
      this.yValue,
      this.secondSeriesYValue,
      this.thirdSeriesYValue,
      this.pointColor,
      this.size,
      this.text,
      this.open,
      this.close,
      this.low,
      this.high,
      this.volume});

  final dynamic x;
  final num? y;
  final dynamic xValue;
  final num? yValue, close, secondSeriesYValue, thirdSeriesYValue, size, open, low, high, volume;
  final Color? pointColor;
  final String? text;
}
