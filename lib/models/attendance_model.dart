class AttendanceModel {
  int? status;
  List<Data>? data;
  String? attendanceInMobile;
  int? totalcount;

  AttendanceModel({this.status, this.data, this.attendanceInMobile, this.totalcount});

  AttendanceModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    attendanceInMobile = json['attendanceInMobile'];
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['attendanceInMobile'] = this.attendanceInMobile;
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? date;
  String? attendanceDate;
  String? employeeCode;
  int? userMasterID;
  String? inTime;
  String? roundOffHours;
  String? attendanceTransID;
  String? lateBy;
  String? earlyBy;
  String? penalty;
  String? penaltyDeduction;
  String? outTime;
  String? shiftInTime;
  String? shiftOutTime;
  List<String>? title;

  Data({
    this.date,
    this.attendanceDate,
    this.employeeCode,
    this.userMasterID,
    this.inTime,
    this.outTime,
    this.attendanceTransID,
    this.roundOffHours,
    this.lateBy,
    this.earlyBy,
    this.penaltyDeduction,
    this.penalty,
    this.shiftInTime,
    this.shiftOutTime,
    this.title,
  });

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    attendanceDate = json['attendanceDate'];
    employeeCode = json['EmployeeCode'];
    userMasterID = json['userMasterID'];
    attendanceTransID = json['AttendanceTransID'];
    roundOffHours = json['roundOffHours']?.toString();
    lateBy = json['lateBy'];
    earlyBy = json['earlyBy'];
    penalty = json['penalty'];
    penaltyDeduction = json['penaltyDeduction'];
    inTime = json['inTime'];
    outTime = json['outTime'];
    shiftInTime = json['shiftInTime'];
    shiftOutTime = json['shiftOutTime'];
    title = json['title']?.cast<String>();
  }
}
