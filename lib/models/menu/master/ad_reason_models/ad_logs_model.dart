class AttendanceHistoryLogsModel {
  int? status;
  Data? data;

  AttendanceHistoryLogsModel({this.status, this.data});

  AttendanceHistoryLogsModel.fromJson(Map<String, dynamic> json) {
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
  String? createBy;
  int? status;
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
      this.createBy,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.attendancelogs});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceTransID = json['AttendanceTransID'];
    userMasterID = json['userMasterID'];
    departmentID = json['departmentID']?.toString();
    designationID = json['designationID']?.toString();
    branchID = json['branchID'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    shift = json['Shift']?.toString();
    shifthrs = json['Shifthrs'];
    shiftIntime = json['ShiftIntime'];
    shiftoutTime = json['ShiftoutTime'];
    inHrs = json['InHrs'];
    outHrs = json['OutHrs'];
    createBy = json['createBy'];
    status = json['Status'];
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
    data['createBy'] = this.createBy;
    data['Status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.attendancelogs != null) {
      data['attendancelogs'] = this.attendancelogs!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Attendancelogs {
  String? attendanceLogID;
  String? logDateTime;
  String? direction;

  Attendancelogs({this.attendanceLogID, this.logDateTime, this.direction});

  Attendancelogs.fromJson(Map<String, dynamic> json) {
    attendanceLogID = json['attendanceLogID'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceLogID'] = this.attendanceLogID;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    return data;
  }
}
