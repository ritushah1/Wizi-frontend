class UserAttendanceLogModel {
  int? status;
  Data? data;

  UserAttendanceLogModel({this.status, this.data});

  UserAttendanceLogModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? attendanceTransID;
  int? userMasterID;
  String? departmentID;
  dynamic designationID;
  String? branchID;
  String? inDatetime;
  dynamic outDateTime;
  String? attendanceDate;
  String? shift;
  String? shifthrs;
  String? shiftIntime;
  String? shiftoutTime;
  dynamic inHrs;
  dynamic outHrs;
  String? lateBy;
  dynamic earlyBy;
  dynamic panalty;
  dynamic panaltyDeduction;
  dynamic othrs;
  dynamic fulldayhalfday;
  int? punchINbranch;
  dynamic punchOUTbranch;
  String? locationTypeIN;
  dynamic locationTypeOUT;
  int? goEarlyUsed;
  String? createBy;
  String? createByIp;
  int? status;
  dynamic updateBy;
  dynamic updateByIp;
  dynamic goEarlyPanalty;
  dynamic goEarlyPanaltyDeduction;
  dynamic latePenaltyMinutes;
  dynamic earlyPenaltyMinutes;
  dynamic lunchBreak;
  dynamic teaBreak;
  dynamic lunchBreakStartTime;
  dynamic lunchBreakEndTime;
  dynamic teaBreakInStartTime;
  dynamic teaBreakEndTime;
  String? createdAt;
  String? updatedAt;
  List<Attendancelogs>? attendancelogs;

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
        this.panalty,
        this.panaltyDeduction,
        this.othrs,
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
        this.updateByIp,
        this.goEarlyPanalty,
        this.goEarlyPanaltyDeduction,
        this.latePenaltyMinutes,
        this.earlyPenaltyMinutes,
        this.lunchBreak,
        this.teaBreak,
        this.lunchBreakStartTime,
        this.lunchBreakEndTime,
        this.teaBreakInStartTime,
        this.teaBreakEndTime,
        this.createdAt,
        this.updatedAt,
        this.attendancelogs});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceTransID = json['AttendanceTransID'];
    userMasterID = json['userMasterID'];
    departmentID = json['departmentID'];
    designationID = json['designationID'];
    branchID = json['branchID'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    shift = json['Shift'];
    shifthrs = json['Shifthrs'];
    shiftIntime = json['ShiftIntime'];
    shiftoutTime = json['ShiftoutTime'];
    inHrs = json['InHrs'];
    outHrs = json['OutHrs'];
    lateBy = json['LateBy'];
    earlyBy = json['EarlyBy'];
    panalty = json['Panalty'];
    panaltyDeduction = json['PanaltyDeduction'];
    othrs = json['Othrs'];
    fulldayhalfday = json['fulldayhalfday'];
    punchINbranch = json['punchINbranch'];
    punchOUTbranch = json['punchOUTbranch'];
    locationTypeIN = json['locationTypeIN'];
    locationTypeOUT = json['locationTypeOUT'];
    goEarlyUsed = json['goEarlyUsed'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    status = json['Status'];
    updateBy = json['updateBy'];
    updateByIp = json['updateByIp'];
    goEarlyPanalty = json['goEarlyPanalty'];
    goEarlyPanaltyDeduction = json['goEarlyPanaltyDeduction'];
    latePenaltyMinutes = json['latePenaltyMinutes'];
    earlyPenaltyMinutes = json['earlyPenaltyMinutes'];
    lunchBreak = json['lunchBreak'];
    teaBreak = json['teaBreak'];
    lunchBreakStartTime = json['lunchBreakStartTime'];
    lunchBreakEndTime = json['lunchBreakEndTime'];
    teaBreakInStartTime = json['teaBreakInStartTime'];
    teaBreakEndTime = json['teaBreakEndTime'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['attendancelogs'] != null) {
      attendancelogs = <Attendancelogs>[];
      json['attendancelogs'].forEach((v) {
        attendancelogs!.add(new Attendancelogs.fromJson(v));
      });
    }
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
    data['Panalty'] = this.panalty;
    data['PanaltyDeduction'] = this.panaltyDeduction;
    data['Othrs'] = this.othrs;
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
    data['updateByIp'] = this.updateByIp;
    data['goEarlyPanalty'] = this.goEarlyPanalty;
    data['goEarlyPanaltyDeduction'] = this.goEarlyPanaltyDeduction;
    data['latePenaltyMinutes'] = this.latePenaltyMinutes;
    data['earlyPenaltyMinutes'] = this.earlyPenaltyMinutes;
    data['lunchBreak'] = this.lunchBreak;
    data['teaBreak'] = this.teaBreak;
    data['lunchBreakStartTime'] = this.lunchBreakStartTime;
    data['lunchBreakEndTime'] = this.lunchBreakEndTime;
    data['teaBreakInStartTime'] = this.teaBreakInStartTime;
    data['teaBreakEndTime'] = this.teaBreakEndTime;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.attendancelogs != null) {
      data['attendancelogs'] =
          this.attendancelogs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Attendancelogs {
  String? attendanceLogID;
  String? userMasterID;
  String? logDateTime;
  String? direction;
  String? photo;
  String? attendnaceFrom;
  String? longitude;
  String? latitude;
  String? address;
  String? attendanceTransID;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;

  Attendancelogs(
      {this.attendanceLogID,
        this.userMasterID,
        this.logDateTime,
        this.direction,
        this.photo,
        this.attendnaceFrom,
        this.longitude,
        this.latitude,
        this.address,
        this.attendanceTransID,
        this.createBy,
        this.updateBy,
        this.createByIp,
        this.updateByIp,
        this.createdAt,
        this.updatedAt});

  Attendancelogs.fromJson(Map<String, dynamic> json) {
    attendanceLogID = json['attendanceLogID'];
    userMasterID = json['userMasterID'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
    photo = json['photo'];
    attendnaceFrom = json['attendnaceFrom'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    address = json['address'];
    attendanceTransID = json['AttendanceTransID'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceLogID'] = this.attendanceLogID;
    data['userMasterID'] = this.userMasterID;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    data['photo'] = this.photo;
    data['attendnaceFrom'] = this.attendnaceFrom;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['address'] = this.address;
    data['AttendanceTransID'] = this.attendanceTransID;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
