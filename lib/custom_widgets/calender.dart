import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:hrms/base/common_methods.dart';
import 'package:provider/provider.dart';
import 'package:hrms/base/session_expire_alert.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../base/app_colors.dart';
import '../base/constants.dart';
import '../base/permission_const.dart';
import '../main.dart';
import '../network/network.dart';
import '../models/attendance_calander_model.dart';
import 'package:intl/intl.dart';
import '../provider/permission/permission_provider.dart';
import '../responsive_ui/responsive_ui.dart';
import '../screens/menu_screens/attendance/add_leave_screen.dart';
import '../screens/menu_screens/attendance/attendance_correction/add_attendance_correction_req.dart';
import '../screens/menu_screens/attendance/short_leave/my_short_leave/add_short_leave.dart';
import '../screens/menu_screens/attendance/work_from_home/my_work_from_home/add_edit_wfh_screen.dart';

class calenderScreen extends StatefulWidget {
  final String? empName;
  final String? empId;
  final List<EventData> attendanceList;
  final Function? getAttendanceSummaryData;
  final String? compId;
  final bool showRequestWidget;
  final bool isInternetConnected;
  final bool isFromMyTeam;
  const calenderScreen(
      {super.key,
      this.empName,
      this.empId,
      this.attendanceList = const [],
      this.compId,
      this.getAttendanceSummaryData,
      this.showRequestWidget = false,
      this.isInternetConnected = true,
      this.isFromMyTeam = false});

  @override
  State<calenderScreen> createState() => _calenderScreenState();
}

class _calenderScreenState extends State<calenderScreen> with WidgetsBindingObserver {
  List<EventData> dataList = [];
  UserAttendanceSummaryData? userAttendanceSummaryData;
  bool _loading = false;
  var startdate, enddate;
  final Map<DateTime, AttendanceCalendarModel> _events = {};
  bool isFirstLoad = true;
  bool showLeave = false;
  bool showAttendanceCorrection = false;
  bool showWorkFromHome = false;
  bool showOutdoorDuty = false;
  bool showShortLeave = false;
  bool useLocal = false;
  int _requestCounter = 0;

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
      SharedPreferences prefs = await SharedPreferences.getInstance();
      var provider = Provider.of<PermissionProvider>(context, listen: false);
      useLocal = (prefs.getBool('useLocalCalenderData') ?? false) && widget.showRequestWidget;
      showLeave = provider.leaveApplicationVisible;
      showAttendanceCorrection = provider.attendanceCorrectionVisible;
      showWorkFromHome = provider.workFromHomeVisible;
      showOutdoorDuty = provider.outdoorDutyVisible;
      showShortLeave = provider.shortLeaveVisible;
      companyId =
          widget.attendanceList.isEmpty || widget.compId == null ? prefs.getInt('companyId').toString() : widget.compId;
      WidgetsBinding.instance.addObserver(this);
    });
  }

  DateTime maxDate = DateTime(
    DateTime.now().year,
    DateTime.now().month + 3,
    DateTime.now().day,
  );

  DateTime getFirstDateOfCurrentMonth() {
    DateTime currentDate = DateTime.now();
    return DateTime(currentDate.year, currentDate.month, 1);
  }

  Future<AttendanceCalendarModel?> getAttendanceCalendarModel() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    // Check if cache date matches today's date
    String? cacheDate = prefs.getString('attendanceCalendarCacheDate');
    String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    if (cacheDate != todayDate) {
      // Cache expired - date has changed
      debugPrint("Cache expired: cached date=$cacheDate, today=$todayDate");
      await prefs.remove('attendanceCalendarModel');
      await prefs.remove('attendanceCalendarCacheDate');
      return null;
    }

    String? jsonString = prefs.getString('attendanceCalendarModel');
    if (jsonString != null) {
      debugPrint("Cache valid: date=$todayDate");
      Map<String, dynamic> jsonMap = jsonDecode(jsonString);
      // Assuming you have a way to get resultMap for fromJson
      Map<String, List<dynamic>> resultMap = {};
      return AttendanceCalendarModel.fromJson(jsonMap, resultMap);
    }
    return null;
  }

  Future<void> saveAttendanceCalendarModel(AttendanceCalendarModel model) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String jsonString = jsonEncode(model.toJson());
    String todayDate = DateFormat('yyyy-MM-dd').format(DateTime.now());

    await prefs.setString('attendanceCalendarModel', jsonString);
    await prefs.setString('attendanceCalendarCacheDate', todayDate);
    debugPrint("Saved cache with date: $todayDate");
  }

  List<DateTime> getDatesInGivenMonth(String dateStr) {
    DateTime givenDate = DateTime.parse(dateStr);
    int totalDays = DateTime(givenDate.year, givenDate.month + 1, 0).day; // Get total days in the month

    List<DateTime> dates = List.generate(totalDays, (index) {
      return DateTime(givenDate.year, givenDate.month, index + 1);
    });

    return dates;
  }

  bool isDateInCurrentMonthOrFuture(String dateStr) {
    DateTime currentDate = DateTime.now();
    DateTime parsedDate = DateTime.parse(dateStr);

    // Check if the date is within the current month or a future date
    return parsedDate.isAfter(DateTime(currentDate.year, currentDate.month, 1).subtract(Duration(days: 1)));
  }

  Future<void> checkCalendar() async {
    // Increment request counter to track this specific request
    _requestCounter++;
    final currentRequestId = _requestCounter;

    // Try to load from cache first (cache-first strategy)
    AttendanceCalendarModel? cachedModel;
    if (widget.showRequestWidget) {
      cachedModel = await getAttendanceCalendarModel();
    }

    if (cachedModel != null) {
      // Cache exists - display it immediately
      debugPrint("Cache found - displaying cached data");

      // Check if this is still the latest request
      if (currentRequestId != _requestCounter) {
        debugPrint("Request $currentRequestId cancelled, latest is $_requestCounter");
        return;
      }

      // Display cached data
      dataList = cachedModel.data!;
      userAttendanceSummaryData = cachedModel.userAttendanceSummaryData;
      _events.clear();
      if (isDateInCurrentMonthOrFuture(startdate)) {
        List<DateTime> dates = getDatesInGivenMonth(startdate);
        for (var element in dataList) {
          DateTime date = DateTime.parse(element.date!);
          if (dates.contains(date)) {
            dates.remove(date);
          }
        }

        for (var date in dates) {
          _events[date] = AttendanceCalendarModel(
            status: 200,
            data: [EventData(title: "no-event", date: "$date")],
          );
        }
      }
      for (var element in dataList) {
        DateTime date = DateTime.parse(element.date!);
        if (_events[date] == null) {
          _events[date] = AttendanceCalendarModel(
            status: 200,
            data: [
              EventData(
                  title: "${element.title}",
                  date: "${element.date}",
                  penaltyDeduction: element.penaltyDeduction,
                  goEarlyPanaltyDeduction: element.goEarlyPanaltyDeduction,
                  isShift: element.isShift,
                  isAttendanceLock: element.isAttendanceLock,
                  lockMessage: element.lockMessage)
            ],
          );
        } else {
          _events[date]!.data!.add(EventData(
            title: "${element.title}",
            date: "${element.date}",
            penaltyDeduction: element.penaltyDeduction,
            goEarlyPanaltyDeduction: element.goEarlyPanaltyDeduction,
            isShift: element.isShift,
            isAttendanceLock: element.isAttendanceLock,
            lockMessage: element.lockMessage,
          ));
        }
      }

      if (mounted && currentRequestId == _requestCounter) {
        setState(() {
          _loading = false;
        });
      }

      // Now decide whether to call API based on useLocal flag and updateCalendar
      SharedPreferences prefs = await SharedPreferences.getInstance();
      bool updateCalendar = prefs.getBool('updateCalendar') ?? false;
      bool updateCalendar3Days = prefs.getBool('updateCalendar3Days') ?? false;

      if (updateCalendar3Days) {
        // 3-day partial refresh for punch in/out scenarios
        debugPrint("updateCalendar3Days is true - fetching 3-day data");
        await _load3DaysData(currentRequestId);
        return;
      } else if (useLocal && !updateCalendar) {
        // useLocal == true and updateCalendar == false: Use cache only, don't call API
        debugPrint("useLocal is true and updateCalendar is false - skipping API call");
        return;
      } else if (updateCalendar) {
        // updateCalendar == true: Force API call to refresh data
        debugPrint("updateCalendar is true - forcing API call");
        await _loadData(currentRequestId);
      } else {
        // useLocal == false: Call API to refresh cache in background
        debugPrint("useLocal is false - calling API to refresh cache");
        await _loadData(currentRequestId);
      }
    } else {
      // Check if 3-day update is requested even without cache
      SharedPreferences prefs = await SharedPreferences.getInstance();
      bool updateCalendar3Days = prefs.getBool('updateCalendar3Days') ?? false;
      if (updateCalendar3Days) {
        debugPrint("updateCalendar3Days is true (no cache) - fetching 3-day data");
        await _load3DaysData(currentRequestId);
        return;
      }
      // No cache - must call API
      debugPrint("No cache found - calling API");
      await _loadData(currentRequestId);
    }
  }

  String? companyId;
  Future<void> _loadData(int requestId) async {
    debugPrint("using live - Request ID: $requestId");

    var result = await checkConnectivity();
    if (result) {
      // Check if this request is still valid before setting loading state
      if (requestId != _requestCounter) {
        debugPrint("Request $requestId cancelled before starting, latest is $_requestCounter");
        return;
      }
      if (mounted) {
        setState(() {
          _loading = true;
        });
      }
      String url = widget.isFromMyTeam
          ? "${AppColors.baseURL}teamPermissionApi/v1/teamDailyAttendance"
          : "${AppColors.baseURL}myDetails/v1/getCalenderMonthwiseUserCalender";
      SharedPreferences prefs = await SharedPreferences.getInstance();

      String? userId;
      if (widget.empId == null) {
        userId = prefs.getString("userid");
      } else {
        userId = widget.empId!;
      }
      Map req = {"userMasterID": userId, "calendarstartdate": "$startdate", "calendarenddate": "$enddate","exportData":false};

      await Network().calender(url, jsonEncode(req)).then((resp) async {
        // Check if this request is still the latest one
        if (requestId != _requestCounter) {
          debugPrint("Request $requestId completed but cancelled, latest is $_requestCounter");
          return;
        }

        if (resp.status == 200) {
          dataList = resp.data!;
          userAttendanceSummaryData = resp.userAttendanceSummaryData;
          // infoControllers.clear();
          // infoControllersIndex.clear();
          _events.clear();
          if (isDateInCurrentMonthOrFuture(startdate)) {
            List<DateTime> dates = getDatesInGivenMonth(startdate);
            for (var element in dataList) {
              DateTime date = DateTime.parse(element.date!);
              if (dates.contains(date)) {
                dates.remove(date);
              }
            }

            for (var date in dates) {
              _events[date] = AttendanceCalendarModel(
                status: 200,
                data: [EventData(title: "no-event", date: "$date")],
              );
            }
          }

          for (var element in dataList) {
            DateTime date = DateTime.parse(element.date!);

            if (_events[date] == null) {
              _events[date] = AttendanceCalendarModel(
                status: 200,
                data: [
                  EventData(
                      title: "${element.title}",
                      date: "${element.date}",
                      penaltyDeduction: element.penaltyDeduction,
                      goEarlyPanaltyDeduction: element.goEarlyPanaltyDeduction,
                      isShift: element.isShift,
                      isAttendanceLock: element.isAttendanceLock,
                      lockMessage: element.lockMessage)
                ],
              );
            } else {
              //adds multiple event in a single day if exists
              _events[date]!.data!.add(EventData(
                title: "${element.title}",
                date: "${element.date}",
                penaltyDeduction: element.penaltyDeduction,
                goEarlyPanaltyDeduction: element.goEarlyPanaltyDeduction,
                isShift: element.isShift,
                isAttendanceLock: element.isAttendanceLock,
                lockMessage: element.lockMessage,
              ));
            }
          }

          if (mounted && requestId == _requestCounter) {
            setState(() {
              _loading = false;
            });
          }

          // Always save current month data to cache (removed useLocal check)
          DateTime currentDate = DateTime.now();
          DateTime givenDate = DateTime.parse(startdate);
          if (widget.showRequestWidget && givenDate.month == currentDate.month && givenDate.year == currentDate.year) {
            debugPrint("Saving current month data to cache");
            print("updating local");
            SharedPreferences prefs = await SharedPreferences.getInstance();
            prefs.setBool('updateCalendar', false);
            await saveAttendanceCalendarModel(resp);
          }
        } else if (resp.status == sessionTimeout) {
          if (mounted && requestId == _requestCounter) {
            setState(() {
              _loading = false;
            });
          }
          SessionExpireAlert().show(context);
        }
      }).catchError((e) {
        debugPrint(e.toString());
        if (mounted && requestId == _requestCounter) {
          setState(() {
            _loading = false;
          });
        }
      }).whenComplete(() {
        if (mounted && requestId == _requestCounter) {
          setState(() {
            _loading = false;
          });
        }
      });
    } else {
      if (mounted && requestId == _requestCounter) {
        setState(() {
          _loading = false;
        });
      }
      // if (widget.attendanceList.isNotEmpty) connectionToast();
    }
  }

  /// Fetches only 3 days of data (yesterday, today, tomorrow) and merges into existing events.
  /// This is used for punch in/out scenarios to reduce API load.
  Future<void> _load3DaysData(int requestId) async {
    debugPrint("_load3DaysData - Request ID: $requestId");

    var result = await checkConnectivity();
    if (!result) {
      if (mounted && requestId == _requestCounter) {
        setState(() {
          _loading = false;
        });
      }
      return;
    }

    // Check if this request is still valid
    if (requestId != _requestCounter) {
      debugPrint("Request $requestId cancelled before starting 3-day load, latest is $_requestCounter");
      return;
    }

    if (mounted) {
      setState(() {
        _loading = true;
      });
    }

    // Calculate 3-day range: yesterday, today, tomorrow
    DateTime today = DateTime.now();
    DateTime yesterday = today.subtract(const Duration(days: 1));
    DateTime tomorrow = today.add(const Duration(days: 1));

    String startDate3Days = DateFormat('yyyy-MM-dd').format(yesterday);
    String endDate3Days = DateFormat('yyyy-MM-dd').format(tomorrow);

    debugPrint("3-day range: $startDate3Days to $endDate3Days");

    String url = widget.isFromMyTeam
        ? "${AppColors.baseURL}teamPermissionApi/v1/teamDailyAttendance"
        : "${AppColors.baseURL}myDetails/v1/getCalenderMonthwiseUserCalender";
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String userId;
    if (widget.empId == null) {
      userId = prefs.getString("userid")!;
    } else {
      userId = widget.empId!;
    }

    Map req = {"userMasterID": userId, "calendarstartdate": startDate3Days, "calendarenddate": endDate3Days};

    await Network().calender(url, jsonEncode(req)).then((resp) async {
      // Check if this request is still the latest one
      if (requestId != _requestCounter) {
        debugPrint("Request $requestId completed but cancelled, latest is $_requestCounter");
        return;
      }

      if (resp.status == 200) {
        List<EventData> threeDayData = resp.data!;

        // Create a set of dates we're updating (for merging)
        Set<DateTime> datesToUpdate = {
          DateTime(yesterday.year, yesterday.month, yesterday.day),
          DateTime(today.year, today.month, today.day),
          DateTime(tomorrow.year, tomorrow.month, tomorrow.day),
        };

        // Remove only the 3 days from existing _events (keep the rest)
        _events.removeWhere((key, value) => datesToUpdate.contains(key));

        // Also update the dataList - remove old 3-day entries and add new ones
        dataList.removeWhere((element) {
          DateTime elementDate = DateTime.parse(element.date!);
          return datesToUpdate.contains(DateTime(elementDate.year, elementDate.month, elementDate.day));
        });
        dataList.addAll(threeDayData);

        // Add the new 3-day data to _events
        for (var element in threeDayData) {
          DateTime date = DateTime.parse(element.date!);
          DateTime normalizedDate = DateTime(date.year, date.month, date.day);

          if (_events[normalizedDate] == null) {
            _events[normalizedDate] = AttendanceCalendarModel(
              status: 200,
              data: [
                EventData(
                    title: "${element.title}",
                    date: "${element.date}",
                    penaltyDeduction: element.penaltyDeduction,
                    goEarlyPanaltyDeduction: element.goEarlyPanaltyDeduction,
                    isShift: element.isShift,
                    isAttendanceLock: element.isAttendanceLock,
                    lockMessage: element.lockMessage)
              ],
            );
          } else {
            // Add to existing events for that date
            _events[normalizedDate]!.data!.add(EventData(
              title: "${element.title}",
              date: "${element.date}",
              penaltyDeduction: element.penaltyDeduction,
              goEarlyPanaltyDeduction: element.goEarlyPanaltyDeduction,
              isShift: element.isShift,
              isAttendanceLock: element.isAttendanceLock,
              lockMessage: element.lockMessage,
            ));
          }
        }

        // Handle "no-event" for any of the 3 days that have no data
        for (DateTime dateToCheck in datesToUpdate) {
          if (!_events.containsKey(dateToCheck)) {
            // Check if this date is within the current month being displayed
            if (startdate != null) {
              DateTime displayedMonth = DateTime.parse(startdate);
              if (dateToCheck.month == displayedMonth.month && dateToCheck.year == displayedMonth.year) {
                _events[dateToCheck] = AttendanceCalendarModel(
                  status: 200,
                  data: [EventData(title: "no-event", date: "$dateToCheck")],
                );
              }
            }
          }
        }

        if (mounted && requestId == _requestCounter) {
          setState(() {
            _loading = false;
          });
        }

        // Reset the updateCalendar3Days flag
        await prefs.setBool('updateCalendar3Days', false);
        debugPrint("3-day data merged successfully, flag reset");

        // Update cache with merged dataList if showing current month
        DateTime currentDate = DateTime.now();
        if (startdate != null) {
          DateTime givenDate = DateTime.parse(startdate);
          if (widget.showRequestWidget && givenDate.month == currentDate.month && givenDate.year == currentDate.year) {
            debugPrint("Updating cache with merged 3-day data");
            // Create a new model with merged dataList to save to cache
            AttendanceCalendarModel mergedModel = AttendanceCalendarModel(
              status: 200,
              data: dataList,
            );
            await saveAttendanceCalendarModel(mergedModel);
          }
        }
      } else if (resp.status == sessionTimeout) {
        if (mounted && requestId == _requestCounter) {
          setState(() {
            _loading = false;
          });
        }
        SessionExpireAlert().show(context);
      }
    }).catchError((e) {
      debugPrint("3-day load error: ${e.toString()}");
      if (mounted && requestId == _requestCounter) {
        setState(() {
          _loading = false;
        });
      }
    }).whenComplete(() {
      if (mounted && requestId == _requestCounter) {
        setState(() {
          _loading = false;
        });
      }
    });
  }

  (String, String) getMonthStartAndEnd(String dateString) {
    DateTime inputDate = DateTime.parse(dateString);
    DateTime startDate = DateTime(inputDate.year, inputDate.month, 1);
    DateTime endDate = DateTime(inputDate.year, inputDate.month + 1, 0);

    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    return (formatter.format(startDate), formatter.format(endDate));
  }

  Future<void> _getAttendanceSummary() async {
    if (widget.getAttendanceSummaryData != null) {
      widget.getAttendanceSummaryData!(userAttendanceSummaryData);
    }
  }

  final CalendarController calendarController = CalendarController();

  DateTime getLastDateOfMonth(DateTime specificDate) {
    // Get the year and month from the specific date
    int year = specificDate.year;
    int month = specificDate.month;

    // Calculate the last day of the month
    int lastDay = DateTime(year, month + 1, 0).day;

    // Create a new DateTime object with the last day of the month
    DateTime lastDate = DateTime(year, month, lastDay);

    return lastDate;
  }

  String formatDateTime(DateTime dateTime) {
    final DateFormat formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(dateTime);
  }

  DateTime currentDate = DateTime.now();

  bool getShowCorrectionBool(details) {
    DateTime currentDate = DateTime.now();

    // Return false if the date is in the future
    if (details.date.isAfter(currentDate)) {
      return false;
    }
    return true;
  }

  void showLockedBottomSheet(BuildContext context, CalendarTapDetails details, String? lockMessage) {
    showModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withOpacity(0.2),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      isScrollControlled: true,
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0).copyWith(top: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Colors.grey.shade300,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Flexible(
                          child: Text(
                            'Request for ${DateFormat('dd-MM-yyyy').format(details.date!)}',
                            style: setTitleStyle(context).copyWith(
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.shade200,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Icon(
                            Icons.close,
                            size: 20,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20.0),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red.shade200, width: 1.0),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.lock_outline,
                        color: Colors.red.shade700,
                        size: 22,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          (lockMessage != null && lockMessage.trim().isNotEmpty)
                              ? lockMessage
                              : "Attendance is locked for this date.",
                          style: setTitleStyle(context).copyWith(
                            fontSize: 13,
                            color: Colors.red.shade900,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12.0),
              ],
            ),
          ),
        );
      },
    );
  }

  void showOptionsBottomSheet(BuildContext context, CalendarTapDetails details) {
    showModalBottomSheet(
      context: context,
      barrierColor: Colors.black.withOpacity(0.2), // Reduced barrier darkness
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
      ),
      isScrollControlled: true, // Allows the modal to expand if needed
      builder: (BuildContext context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0).copyWith(top: 6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 30,
                      height: 6,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(
                            30,
                          ),
                          color: Colors.grey.shade200),
                    )
                  ],
                ),
                const SizedBox(height: 16.0),
                Stack(
                  alignment: Alignment.centerRight,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Request for ${DateFormat('dd-MM-yyyy').format(details.date!)}',
                          style: setTitleStyle(context).copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.grey.shade200,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Icon(
                            Icons.close,
                            size: 20,
                            color: Colors.grey.shade600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16.0),

                // Scrollable section for buttons
                Column(
                  children: [
                    _buildBottomSheetButton(
                      title: "Work From Home",
                      color: Colors.deepPurple.shade700,
                      onTap: () => workFromHomeCallback(details),
                      show: showWorkFromHome,
                    ),
                    _buildBottomSheetButton(
                      title: "Attendance Correction",
                      color: Colors.blue.shade700,
                      onTap: () => attendanceCorrectionCallback(details),
                      show: getShowCorrectionBool(details) && showAttendanceCorrection,
                    ),
                    _buildBottomSheetButton(
                      title: "Leave Application",
                      color: Colors.red.shade600,
                      onTap: () => leaveCallback(details),
                      show: showLeave,
                    ),
                    _buildBottomSheetButton(
                      title: "Short Leave",
                      color: Colors.pink.shade700,
                      onTap: () => shortLeaveCallback(details),
                      show: showShortLeave,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

// Helper function to create styled buttons
  Widget _buildBottomSheetButton({
    required String title,
    required Color color,
    required VoidCallback onTap,
    required bool show,
  }) {
    if (!show) return SizedBox.shrink(); // Hide button if `show` is false
    return Column(
      children: [
        Divider(),
        GestureDetector(
          onTap: onTap,
          child: Container(
            color: Colors.grey.shade50.withOpacity(0.1),
            width: double.infinity,
            padding: const EdgeInsets.all(12.0),
            child: Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: color.withOpacity(0.9),
                  fontWeight: FontWeight.bold,
                  fontSize: 14.0,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Timer? _debounce;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            if (!widget.isInternetConnected) {
              connectionToast(context);
            }
          },
          child: IgnorePointer(
            ignoring: !widget.isInternetConnected,
            child: SfCalendar(
              headerHeight: MediaQuery.of(context).size.height * 0.035,
              viewHeaderHeight: MediaQuery.of(context).size.height * 0.030,
              view: CalendarView.month,
              controller: calendarController,
              onTap: (calendarTapDetails) async {
                if (widget.showRequestWidget) {
                  DateTime date = DateTime.parse(calendarController.displayDate.toString());
                  int month = date.month;

                  // Ensure calendarTapDetails.date is not null
                  if (calendarTapDetails.date != null && !_loading) {
                    // Ensure that the selected date matches the current displayed month
                    if (calendarTapDetails.date!.month == month) {
                      EventData? selectedEvent;
                      try {
                        selectedEvent = dataList.firstWhere(
                          (element) {
                            DateTime d = DateTime.parse(element.date!);
                            return d.year == calendarTapDetails.date!.year &&
                                d.month == calendarTapDetails.date!.month &&
                                d.day == calendarTapDetails.date!.day;
                          },
                        );
                      } catch (_) {}

                      if (selectedEvent != null && selectedEvent.isAttendanceLock == true) {
                        showLockedBottomSheet(context, calendarTapDetails, selectedEvent.lockMessage);
                        return;
                      }

                      if (showLeave ||
                          showOutdoorDuty ||
                          showWorkFromHome ||
                          (showAttendanceCorrection && getShowCorrectionBool(calendarTapDetails)) ||
                          (showShortLeave)) {
                        showOptionsBottomSheet(context, calendarTapDetails);
                      }
                    }
                  }
                }
              },
              onViewChanged: (viewChangedDetails) async {
                // Check connectivity before allowing navigation (skip on first load)
                if (!isFirstLoad) {
                  var hasConnection = await checkConnectivity();
                  if (!hasConnection) {
                    // No internet - prevent navigation and show toast
                    if (mounted) {
                      connectionToast(context);
                    }
                    print("Exit early to prevent navigation");
                    return; // Exit early to prevent navigation
                  }
                }

                _events.clear();
                dataList.clear(); // Clear old data to prevent flash when switching months
                _requestCounter++; // Invalidate previous requests immediately
                // infoControllers.clear();
                // infoControllersIndex.clear();
                if (isFirstLoad) {
                  var startdateData = getFirstDateOfCurrentMonth();

                  DateTime lastDate = getLastDateOfMonth(startdateData);

                  String formattedStartDate = formatDateTime(startdateData);
                  String formattedLastDate = formatDateTime(lastDate);
                  startdate = formattedStartDate;
                  enddate = formattedLastDate;
                  isFirstLoad = false;
                } else {
                  DateTime date = DateTime.parse(calendarController.displayDate.toString());

                  int year = date.year; // Get the year (e.g., 2023)
                  int month = date.month;
                  int day = date.day;

                  DateTime specificDate = DateTime(year, month, day); // Replace with your specific date
                  DateTime lastDate = getLastDateOfMonth(specificDate);
                  String formattedLastDate = formatDateTime(lastDate);
                  String formattedStartDate = formatDateTime(calendarController.displayDate!);

                  startdate = formattedStartDate;
                  enddate = formattedLastDate;
                }
                DateTime currentDate = DateTime.now();
                if (startdate != null) {
                  DateTime givenDate = DateTime.parse(startdate);
                  if (widget.showRequestWidget &&
                      (givenDate.month != currentDate.month || givenDate.year != currentDate.year)) {
                    // Different month - clear cache to force fresh API call
                    debugPrint("Navigating to different month - clearing cache");
                    SharedPreferences prefs = await SharedPreferences.getInstance();
                    await prefs.remove('attendanceCalendarModel');
                  }
                }
                if (_debounce?.isActive ?? false) _debounce?.cancel();
                _debounce = Timer(const Duration(milliseconds: 700), () async {
                  await checkCalendar();
                  _getAttendanceSummary();
                });
              },
              showNavigationArrow: true,
              allowAppointmentResize: true,
              viewNavigationMode: ViewNavigationMode.none,
              dataSource: MeetingDataSource(_getDataSource()),
              monthViewSettings: const MonthViewSettings(
                appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
              ),
              maxDate: maxDate,
              headerStyle: CalendarHeaderStyle(textAlign: TextAlign.center, textStyle: setTitleStyle(context)),
              appointmentBuilder: (context, details) {
                final EventData eventData = details.appointments.first;
                final (
                  Color eventColor,
                  String eventText,
                ) = getEventInfo(context, eventData);

                return Visibility(
                  visible: eventText != 'no-event',
                  child: Container(
                    color: eventColor,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        FittedBox(
                          fit: BoxFit.contain,
                          child: Text(
                            eventText,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        if (eventData.isAttendanceLock == true)
                          Positioned(
                            top: 1,
                            right: 1,
                            child: Icon(
                              Icons.lock,
                              size: MediaQuery.of(context).size.width / 42,
                              color: Colors.white.withOpacity(0.9),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
        Positioned.fill(
            child: Align(
          alignment: Alignment.topRight,
          child: Padding(
            padding: const EdgeInsets.only(top: 2, right: 40.0),
            child: InkWell(
              onTap: () async {
                var checkInternet = await checkConnectivity();
                if (!checkInternet) {
                  connectionToast(context);
                  return;
                }
                if (useLocal) {
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('updateCalendar', true);
                  // Force a fresh API call by incrementing counter and calling _loadData directly
                  _requestCounter++;
                  _loadData(_requestCounter);
                } else {
                  _events.clear();
                  checkCalendar();
                }
              },
              child: _loading
                  ? Icon(
                      Icons.refresh,
                      color: AppColors.primaryBtnColor,
                      size: MediaQuery.of(context).size.height * 0.03,
                    ).animate(onPlay: (controller) => controller.repeat()).shimmer(
                        duration: const Duration(milliseconds: 500),
                      )
                  : Icon(
                      Icons.refresh,
                      color: AppColors.primaryBtnColor,
                      size: MediaQuery.of(context).size.height * 0.03,
                    ),
            ),
          ),
        )),
        Visibility(
          visible: _loading,
          child: Positioned.fill(
            top: MediaQuery.of(context).size.height * 0.07,
            child: const Align(alignment: Alignment.topCenter, child: CircularProgressIndicator()),
          ),
        ),
      ],
    );
  }

  bool _hasPenaltyDeduction(dynamic val) {
    if (val == null) return false;
    final s = val.toString().trim();
    return s.isNotEmpty && s != '-' && s != '0' && s != 'false' && s != 'null';
  }

  (
    Color,
    String,
  ) getEventInfo(BuildContext context, EventData eventData) {
    final String title = eventData.title ?? "";
    Color eventColor;
    String eventText;

    if (title == "Absent") {
      eventColor = absentColor;
      eventText = "A";
    } else if (title == "WeekOff") {
      eventColor = weekOffColor;
      eventText = "WO";
    } else if (title == "Half Day") {
      eventColor = halfDayColor;
      eventText = "HFD";
    } else if (title == "Present") {
      eventColor = presentColor;
      eventText = "P";
    } else if (title == "Holiday") {
      eventColor = holidayColor;
      eventText = "HD";
    } else if (title == "Miss Punch") {
      eventColor = missPunchColor;
      eventText = title;
    } else if (title == "Optional Holiday") {
      eventColor = holidayColor;
      eventText = "Optional Holiday";
    } else if (title == "Leave") {
      eventColor = leaveColor;
      eventText = title;
    } else if (title == "PL") {
      eventColor = leaveColor;
      eventText = title;
    } else if (eventData.isShift == true) {
      eventColor = shiftNameColor;
      eventText = title;
    } else if (title.contains("Present")) {
      if (_hasPenaltyDeduction(eventData.penaltyDeduction) ||
          _hasPenaltyDeduction(eventData.goEarlyPanaltyDeduction)) {
        eventColor = penaltyWithDeductionColor;
        eventText = replaceWord(title);
      } else if (title.contains("LC") || title.contains("EG")) {
        eventColor = penaltyWithoutDeductionColor;
        eventText = replaceWord(title);
      } else {
        eventColor = presentColor;
        eventText = replaceWord(title);
      }
    } else {
      eventColor = leaveColor;
      eventText = title;
    }

    return (eventColor, eventText);
  }

  List<EventData> _getDataSource() {
    final List<EventData> meetings = <EventData>[];

    _events.forEach((key, value) {
      for (var eventData in value.data!) {
        meetings.add(
          EventData(
            date: eventData.date,
            title: eventData.title,
            goEarlyPanaltyDeduction: eventData.goEarlyPanaltyDeduction,
            penaltyDeduction: eventData.penaltyDeduction,
            isShift: eventData.isShift,
            isAttendanceLock: eventData.isAttendanceLock,
            lockMessage: eventData.lockMessage,
          ),
        );
      }
    });
    return meetings;
  }

  void attendanceCorrectionCallback(CalendarTapDetails details) async {
    // final EventData eventData = details.appointments?.first;

    var result = await checkConnectivity();
    if (result) {
      // calenderInfoController.dismissInfoPopup();
      Navigator.pop(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Network().setCurrentMenuPermission(
          FromPermissionName.attendanceCorrectionRequest,
        );
      });
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AddAttendanceCorrectionReq(
            date: details.date.toString(),
          ),
        ),
      ).then((value) async {
        Network.currentPermission = "";
        if (useLocal) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('updateCalendar', true);
        }
        _events.clear();

        checkCalendar();
      });
    } else {
      connectionToast(context);
    }
  }

  void workFromHomeCallback(CalendarTapDetails details) async {
    // final EventData eventData = details.appointments?.first;

    var result = await checkConnectivity();
    if (result) {
      // calenderInfoController.dismissInfoPopup();
      Navigator.pop(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Network().setCurrentMenuPermission(
          FromPermissionName.myWorkFromHome,
        );
      });
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AddWFHScreen(
            date: details.date.toString(),
          ),
        ),
      ).then((value) async {
        Network.currentPermission = "";
        if (useLocal) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('updateCalendar', true);
        }
        _events.clear();

        checkCalendar();
      });
    } else {
      connectionToast(context);
    }
  }

  void shortLeaveCallback(CalendarTapDetails details) async {
    final EventData eventData = details.appointments?.first;

    var result = await checkConnectivity();
    if (result) {
      Navigator.pop(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Network().setCurrentMenuPermission(
          FromPermissionName.myShortLeaveApplication,
        );
      });
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AddShortLeave(
            date: eventData.date.toString(),
          ),
        ),
      ).then((value) async {
        Network.currentPermission = "";
        if (useLocal) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('updateCalendar', true);
        }
        _events.clear();
        checkCalendar();
      });
    } else {
      connectionToast(context);
    }
  }

  void leaveCallback(CalendarTapDetails details) async {
    final EventData eventData = details.appointments?.first;

    var result = await checkConnectivity();
    if (result) {
      // calenderInfoController.dismissInfoPopup();
      Navigator.pop(context);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Network().setCurrentMenuPermission(
          FromPermissionName.leaveApplication,
        );
      });
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AddLeavePage(
            date: eventData.date.toString(),
          ),
          settings: const RouteSettings(
            arguments: {"isEdit": false},
          ),
        ),
      ).then((value) async {
        Network.currentPermission = "";
        if (useLocal) {
          SharedPreferences prefs = await SharedPreferences.getInstance();
          await prefs.setBool('updateCalendar', true);
        }
        _events.clear();

        checkCalendar();
      });
    } else {
      connectionToast(context);
    }
  }
}

class MeetingDataSource extends CalendarDataSource {
  MeetingDataSource(List<EventData> source) {
    appointments = source;
  }

  @override
  List<dynamic> get appointments => super.appointments!;

  @override
  DateTime getStartTime(int index) {
    final EventData eventData = appointments[index] as EventData;
    final DateTime date = DateTime.parse(eventData.date.toString());
    return date;
  }

  @override
  DateTime getEndTime(int index) {
    final EventData eventData = appointments[index] as EventData;
    final DateTime date = DateTime.parse(eventData.date.toString());
    return date.add(const Duration(hours: 2));
  }
}

String replaceWord(
  String originalString,
) {
  return originalString.replaceAll("Present", "P");
}
