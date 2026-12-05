class AttendanceCalendarModel {
  int? status;
  List<EventData>? data;
  UserAttendanceSummaryData? userAttendanceSummaryData;

  AttendanceCalendarModel({this.status, this.data, this.userAttendanceSummaryData});

  AttendanceCalendarModel.fromJson(Map<String, dynamic> json, Map<String, List<dynamic>> resultMap) {
    status = json['status'];
    if (json['data'] != null) {
      data = <EventData>[];
      json['data'].forEach((v) {
        data!.add(new EventData.fromJson(v));
      });
    }
    userAttendanceSummaryData = json['userAttendanceSummaryData'] != null
        ? new UserAttendanceSummaryData.fromJson(json['userAttendanceSummaryData'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.userAttendanceSummaryData != null) {
      data['userAttendanceSummaryData'] = this.userAttendanceSummaryData!.toJson();
    }
    return data;
  }
}

class EventData {
  String? title;
  String? date;
  String? shiftName;
  String? shiftHours;
  String? shiftInTime;
  String? shiftOutTime;
  String? inHours;
  String? outHours;
  String? lateBy;
  String? earlyBy;
  String? penalty;
  String? penaltyDeduction;
  String? attendanceTransactionId;
  dynamic goEarlyPanalty;
  dynamic goEarlyPanaltyDeduction;
  dynamic goEarlyUsed;
  dynamic inTime;
  dynamic outTime;
  dynamic otStatus;
  dynamic otAmount;
  dynamic breakStartTime1;
  dynamic breakEndTime1;
  dynamic breakMinutes1;
  dynamic breakStartTime2;
  dynamic breakEndTime2;
  dynamic breakMinutes2;
  bool? isShift;
  String? remarks;
  dynamic withoutOtMinutes;
  dynamic lCPenaltyFrom;
  dynamic eGPenaltyFrom;
  bool? isManual;
  int? visitCount;
  String? visitLabel;
  dynamic shiftShortfallMinutes;
  bool? isAttendanceLock;
  String? lockMessage;

  EventData(
      {this.title,
      this.date,
      this.shiftName,
      this.shiftHours,
      this.shiftInTime,
      this.shiftOutTime,
      this.inHours,
      this.outHours,
      this.lateBy,
      this.earlyBy,
      this.penalty,
      this.penaltyDeduction,
      this.attendanceTransactionId,
      this.goEarlyPanalty,
      this.goEarlyPanaltyDeduction,
      this.goEarlyUsed,
      this.inTime,
      this.outTime,
      this.otStatus,
      this.otAmount,
      this.breakStartTime1,
      this.breakEndTime1,
      this.breakMinutes1,
      this.breakStartTime2,
      this.breakEndTime2,
      this.breakMinutes2,
      this.isShift,
      this.remarks,
      this.withoutOtMinutes,
      this.lCPenaltyFrom,
      this.eGPenaltyFrom,
      this.isManual,
      this.visitCount,
      this.visitLabel,
      this.shiftShortfallMinutes,
      this.isAttendanceLock,
      this.lockMessage});

  EventData.fromJson(Map<String, dynamic> json) {
    title = json['title'] == "" || json['title'] == null ? '' : json['title'];
    date = json['date'];
    shiftName = json['shiftName'] == "" || json['shiftName'] == null ? "-" : json['shiftName'];
    shiftHours = json['shiftHours'] == "" || json['shiftHours'] == null ? "-" : json['shiftHours'];
    shiftInTime = json['shiftInTime'] == "" || json['shiftInTime'] == null ? "-" : json['shiftInTime'];
    shiftOutTime = json['shiftOutTime'] == "" || json['shiftOutTime'] == null ? "-" : json['shiftOutTime'];
    inHours = json['inHours'] == "" || json['inHours'] == null ? "-" : json['inHours'];
    outHours = json['outHours'] == "" || json['outHours'] == null ? "-" : json['outHours'];
    lateBy = json['lateBy'] == "" || json['lateBy'] == null ? "-" : json['lateBy'];
    earlyBy = json['earlyBy'] == "" || json['earlyBy'] == null ? "-" : json['earlyBy'];
    penalty = json['penalty'] == "" || json['penalty'] == null ? "-" : json['penalty'];
    penaltyDeduction =
        json['penaltyDeduction'] == "" || json['penaltyDeduction'] == null ? "-" : json['penaltyDeduction'];
    attendanceTransactionId = json['attendanceTransactionId'] ?? "";
    goEarlyPanalty = json['goEarlyPanalty']?.toString() ?? "";
    goEarlyPanaltyDeduction = json['goEarlyPanaltyDeduction'] ?? "";
    goEarlyUsed = json['goEarlyUsed'] == null || json['goEarlyUsed'] == "" ? 0 : json['goEarlyUsed'];
    inTime = json['inTime']?.toString() ?? "";
    outTime = json['outTime']?.toString() ?? "";
    otStatus = json['otStatus']?.toString() ?? "";
    otAmount = json['otAmount']?.toString() ?? "";
    breakStartTime1 = json['breakStartTime1']?.toString() ?? "";
    breakEndTime1 = json['breakEndTime1']?.toString();
    breakMinutes1 = json['breakMinutes1']?.toString() ?? "";
    breakStartTime2 = json['breakStartTime2']?.toString() ?? "";
    breakEndTime2 = json['breakEndTime2']?.toString() ?? "";
    breakMinutes2 = json['breakMinutes2']?.toString() ?? "";
    isShift = json['isShift'];
    remarks = json['remarks'];
    withoutOtMinutes = json['withoutOtMinutes'];
    lCPenaltyFrom = json['LCPenaltyFrom']?.toString() ?? "";
    eGPenaltyFrom = json['EGPenaltyFrom']?.toString() ?? "";
    isManual = json['isManual'];
    visitCount = json['visitCount'];
    visitLabel = json['visitLabel'];
    shiftShortfallMinutes = json['shiftShortfallMinutes']?.toString() ?? "";
    isAttendanceLock = json['isAttendanceLock'];
    lockMessage = json['lockMessage']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['date'] = this.date;
    data['penaltyDeduction'] = this.penaltyDeduction;
    data['goEarlyPanaltyDeduction'] = this.goEarlyPanaltyDeduction;
    data['inTime'] = this.inTime;
    data['outTime'] = this.outTime;
    data['isAttendanceLock'] = this.isAttendanceLock;
    data['lockMessage'] = this.lockMessage;
    return data;
  }
}

class UserAttendanceSummaryData {
  dynamic presentCount;
  dynamic presentAfterPenaltyCount;
  dynamic presentOnWeekOffHolidayCount;
  dynamic halfDayCount;
  dynamic absentCount;
  dynamic missPunchCount;
  dynamic absentDueToMissPunchCount;
  dynamic lateComeCount;
  dynamic earlyGoCount;
  dynamic weekOffCount;
  dynamic holidayCount;
  dynamic paidLeaveCount;
  dynamic unPaidLeaveCount;
  dynamic pendingLeaveCount;
  dynamic shortDayLeaveCount;
  dynamic actualWorkingHours;
  dynamic paidDaysCount;
  dynamic actualWorkingMinutes;
  dynamic daysBeforeJoiningOrAfterLeft;
  dynamic actualWorkingDays;
  dynamic latePenaltyDays;
  dynamic earlyPenaltyDays;
  dynamic pendingOutDuty;
  dynamic approvedOutDuty;
  dynamic approvedOutDutyOnWeekoffHoliday;
  dynamic approvedWorkFromHome;
  dynamic pendingWorkFromHome;

  UserAttendanceSummaryData(
      {this.presentCount,
      this.presentAfterPenaltyCount,
      this.presentOnWeekOffHolidayCount,
      this.halfDayCount,
      this.absentCount,
      this.missPunchCount,
      this.absentDueToMissPunchCount,
      this.lateComeCount,
      this.earlyGoCount,
      this.weekOffCount,
      this.holidayCount,
      this.paidLeaveCount,
      this.unPaidLeaveCount,
      this.pendingLeaveCount,
      this.shortDayLeaveCount,
      this.actualWorkingHours,
      this.paidDaysCount,
      this.actualWorkingMinutes,
      this.daysBeforeJoiningOrAfterLeft,
      this.actualWorkingDays,
      this.latePenaltyDays,
      this.earlyPenaltyDays,
      this.pendingOutDuty,
      this.approvedOutDuty,
      this.approvedOutDutyOnWeekoffHoliday,
      this.approvedWorkFromHome,
      this.pendingWorkFromHome});

  UserAttendanceSummaryData.fromJson(Map<String, dynamic> json) {
    presentCount = json['presentCount'];
    presentAfterPenaltyCount = json['presentAfterPenaltyCount'];
    presentOnWeekOffHolidayCount = json['presentOnWeekOffHolidayCount'];
    halfDayCount = json['halfDayCount'];
    absentCount = json['absentCount'];
    missPunchCount = json['missPunchCount'];
    absentDueToMissPunchCount = json['absentDueToMissPunchCount'];
    lateComeCount = json['lateComeCount'];
    earlyGoCount = json['earlyGoCount'];
    weekOffCount = json['weekOffCount'];
    holidayCount = json['holidayCount'];
    paidLeaveCount = json['paidLeaveCount'];
    unPaidLeaveCount = json['unPaidLeaveCount'];
    pendingLeaveCount = json['pendingLeaveCount'];
    shortDayLeaveCount = json['shortDayLeaveCount'];
    actualWorkingHours = json['actualWorkingHours'];
    paidDaysCount = json['paidDaysCount'];
    actualWorkingMinutes = json['actualWorkingMinutes'];
    daysBeforeJoiningOrAfterLeft = json['daysBeforeJoiningOrAfterLeft'];
    actualWorkingDays = json['actualWorkingDays'];
    latePenaltyDays = json['latePenaltyDays'];
    earlyPenaltyDays = json['earlyPenaltyDays'];
    pendingOutDuty = json['pendingOutDuty'];
    approvedOutDuty = json['approvedOutDuty'];
    approvedOutDutyOnWeekoffHoliday = json['approvedOutDutyOnWeekoffHoliday'];
    approvedWorkFromHome = json['approvedWorkFromHome'];
    pendingWorkFromHome = json['pendingWorkFromHome'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['presentCount'] = this.presentCount;
    data['presentAfterPenaltyCount'] = this.presentAfterPenaltyCount;
    data['presentOnWeekOffHolidayCount'] = this.presentOnWeekOffHolidayCount;
    data['halfDayCount'] = this.halfDayCount;
    data['absentCount'] = this.absentCount;
    data['missPunchCount'] = this.missPunchCount;
    data['absentDueToMissPunchCount'] = this.absentDueToMissPunchCount;
    data['lateComeCount'] = this.lateComeCount;
    data['earlyGoCount'] = this.earlyGoCount;
    data['weekOffCount'] = this.weekOffCount;
    data['holidayCount'] = this.holidayCount;
    data['paidLeaveCount'] = this.paidLeaveCount;
    data['unPaidLeaveCount'] = this.unPaidLeaveCount;
    data['pendingLeaveCount'] = this.pendingLeaveCount;
    data['shortDayLeaveCount'] = this.shortDayLeaveCount;
    data['actualWorkingHours'] = this.actualWorkingHours;
    data['paidDaysCount'] = this.paidDaysCount;
    data['actualWorkingMinutes'] = this.actualWorkingMinutes;
    data['daysBeforeJoiningOrAfterLeft'] = this.daysBeforeJoiningOrAfterLeft;
    data['actualWorkingDays'] = this.actualWorkingDays;
    data['latePenaltyDays'] = this.latePenaltyDays;
    data['earlyPenaltyDays'] = this.earlyPenaltyDays;
    data['pendingOutDuty'] = this.pendingOutDuty;
    data['approvedOutDuty'] = this.approvedOutDuty;
    data['approvedOutDutyOnWeekoffHoliday'] = this.approvedOutDutyOnWeekoffHoliday;
    data['approvedWorkFromHome'] = this.approvedWorkFromHome;
    data['pendingWorkFromHome'] = this.pendingWorkFromHome;
    return data;
  }
}
