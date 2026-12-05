class AttendanceCorrectionHistory {
  int? status;
  List<Data>? data;

  AttendanceCorrectionHistory({this.status, this.data});

  AttendanceCorrectionHistory.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? attendanceTransID;
  int? userMasterID;
  String? departmentID;
  String? designationID;
  String? branchID;
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  String? shift;
  String? shifthrs;
  String? shiftIntime;
  String? shiftoutTime;
  String? inHrs;
  String? outHrs;
  String? lateBy;
  String? earlyBy;
  // dynamic panalty;
  // dynamic panaltyDeduction;
  // dynamic othrs;
  String? fulldayhalfday;
  int? punchINbranch;
  int? punchOUTbranch;
  String? locationTypeIN;
  String? locationTypeOUT;
  int? goEarlyUsed;
  String? createBy;
  String? createByIp;
  int? status;
  String? updateBy;
  // dynamic updateByIp;
  // dynamic goEarlyPanalty;
  // dynamic goEarlyPanaltyDeduction;
  // dynamic latePenaltyMinutes;
  // dynamic earlyPenaltyMinutes;
  // dynamic lunchBreak;
  // dynamic teaBreak;
  // dynamic lunchBreakStartTime;
  // dynamic lunchBreakEndTime;
  // dynamic teaBreakInStartTime;
  // dynamic teaBreakEndTime;
  dynamic roundOffMinutes;
  dynamic remarks;
  dynamic withoutOtMinutes;
  String? createdAt;
  String? updatedAt;
  String? userName;
  String? designationName;
  String? departmentName;
  String? branchName;
  String? shiftName;
  String? createdByName;
  String? updateByName;

  Data(
      {this.attendanceTransID,
      this.userMasterID,
      this.departmentID,
      this.designationID,
      this.branchID,
      this.inDatetime,
      this.outDateTime,
      this.attendanceDate,
      this.shift,
      this.shifthrs,
      this.shiftIntime,
      this.shiftoutTime,
      this.inHrs,
      this.outHrs,
      this.lateBy,
      this.earlyBy,
      // this.panalty,
      // this.panaltyDeduction,
      // this.othrs,
      this.fulldayhalfday,
      this.punchINbranch,
      this.punchOUTbranch,
      this.locationTypeIN,
      this.locationTypeOUT,
      this.goEarlyUsed,
      this.createBy,
      this.createByIp,
      this.status,
      this.updateBy,
      // this.updateByIp,
      // this.goEarlyPanalty,
      // this.goEarlyPanaltyDeduction,
      // this.latePenaltyMinutes,
      // this.earlyPenaltyMinutes,
      // this.lunchBreak,
      // this.teaBreak,
      // this.lunchBreakStartTime,
      // this.lunchBreakEndTime,
      // this.teaBreakInStartTime,
      // this.teaBreakEndTime,
      this.roundOffMinutes,
      this.remarks,
      this.withoutOtMinutes,
      this.createdAt,
      this.updatedAt,
      this.userName,
      this.designationName,
      this.departmentName,
      this.branchName,
      this.shiftName,
      this.createdByName,
      this.updateByName});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceTransID = json['AttendanceTransID'];
    userMasterID = json['userMasterID'];
    departmentID = json['departmentID'].toString();
    designationID = json['designationID'].toString();
    branchID = json['branchID'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    shift = json['Shift'].toString();
    shifthrs = json['Shifthrs'];
    shiftIntime = json['ShiftIntime'];
    shiftoutTime = json['ShiftoutTime'];
    inHrs = json['InHrs'];
    outHrs = json['OutHrs'];
    lateBy = json['LateBy'];
    earlyBy = json['EarlyBy'];
    // panalty = json['Panalty'];
    // panaltyDeduction = json['PanaltyDeduction'];
    // othrs = json['Othrs'];
    fulldayhalfday = json['fulldayhalfday'].toString();
    punchINbranch = json['punchINbranch'];
    punchOUTbranch = json['punchOUTbranch'];
    locationTypeIN = json['locationTypeIN'];
    locationTypeOUT = json['locationTypeOUT'];
    goEarlyUsed = json['goEarlyUsed'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    status = json['Status'];
    updateBy = json['updateBy'];
    // updateByIp = json['updateByIp'];
    // goEarlyPanalty = json['goEarlyPanalty'];
    // goEarlyPanaltyDeduction = json['goEarlyPanaltyDeduction'];
    // latePenaltyMinutes = json['latePenaltyMinutes'];
    // earlyPenaltyMinutes = json['earlyPenaltyMinutes'];
    // lunchBreak = json['lunchBreak'];
    // teaBreak = json['teaBreak'];
    // lunchBreakStartTime = json['lunchBreakStartTime'];
    // lunchBreakEndTime = json['lunchBreakEndTime'];
    // teaBreakInStartTime = json['teaBreakInStartTime'];
    // teaBreakEndTime = json['teaBreakEndTime'];
    roundOffMinutes = json['roundOffMinutes'];
    remarks = json['remarks'];
    withoutOtMinutes = json['withoutOtMinutes'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userName = json['userName'];
    designationName = json['designationName'];
    departmentName = json['departmentName'];
    branchName = json['branchName'];
    shiftName = json['shiftName'];
    createdByName = json['createdByName'];
    updateByName = json['updateByName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AttendanceTransID'] = this.attendanceTransID;
    data['userMasterID'] = this.userMasterID;
    data['departmentID'] = this.departmentID;
    data['designationID'] = this.designationID;
    data['branchID'] = this.branchID;
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['AttendanceDate'] = this.attendanceDate;
    data['Shift'] = this.shift;
    data['Shifthrs'] = this.shifthrs;
    data['ShiftIntime'] = this.shiftIntime;
    data['ShiftoutTime'] = this.shiftoutTime;
    data['InHrs'] = this.inHrs;
    data['OutHrs'] = this.outHrs;
    data['LateBy'] = this.lateBy;
    data['EarlyBy'] = this.earlyBy;
    // data['Panalty'] = this.panalty;
    // data['PanaltyDeduction'] = this.panaltyDeduction;
    // data['Othrs'] = this.othrs;
    data['fulldayhalfday'] = this.fulldayhalfday;
    data['punchINbranch'] = this.punchINbranch;
    data['punchOUTbranch'] = this.punchOUTbranch;
    data['locationTypeIN'] = this.locationTypeIN;
    data['locationTypeOUT'] = this.locationTypeOUT;
    data['goEarlyUsed'] = this.goEarlyUsed;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['Status'] = this.status;
    data['updateBy'] = this.updateBy;
    // data['updateByIp'] = this.updateByIp;
    // data['goEarlyPanalty'] = this.goEarlyPanalty;
    // data['goEarlyPanaltyDeduction'] = this.goEarlyPanaltyDeduction;
    // data['latePenaltyMinutes'] = this.latePenaltyMinutes;
    // data['earlyPenaltyMinutes'] = this.earlyPenaltyMinutes;
    // data['lunchBreak'] = this.lunchBreak;
    // data['teaBreak'] = this.teaBreak;
    // data['lunchBreakStartTime'] = this.lunchBreakStartTime;
    // data['lunchBreakEndTime'] = this.lunchBreakEndTime;
    // data['teaBreakInStartTime'] = this.teaBreakInStartTime;
    // data['teaBreakEndTime'] = this.teaBreakEndTime;
    data['roundOffMinutes'] = this.roundOffMinutes;
    data['remarks'] = this.remarks;
    data['withoutOtMinutes'] = this.withoutOtMinutes;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userName'] = this.userName;
    data['designationName'] = this.designationName;
    data['departmentName'] = this.departmentName;
    data['branchName'] = this.branchName;
    data['shiftName'] = this.shiftName;
    data['createdByName'] = this.createdByName;
    data['updateByName'] = this.updateByName;
    return data;
  }
}
