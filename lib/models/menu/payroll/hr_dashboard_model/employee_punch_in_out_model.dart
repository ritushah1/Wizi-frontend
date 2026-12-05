class EmployeePunchInOutModel {
  int? status;
  List<Data>? data;
  List<String>? dates;
  int? totalCount;

  EmployeePunchInOutModel({this.status, this.data, this.dates, this.totalCount});

  EmployeePunchInOutModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    dates = json['dates']?.cast<String>();
    totalCount = json['totalCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['dates'] = this.dates;
    data['totalCount'] = this.totalCount;
    return data;
  }
}

class Data {
  int? userMasterID;
  String? employeeCode;
  String? displayName;
  String? userNumber;
  String? company;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? project;
  List<LeaveCountsData>? leaveCountsData;
  List<AttendanceData>? attendanceData;
  List<String>? allDayAttedanceStatus;
  List<String>? allDayIntimes;
  List<String>? allDayOuttimes;
  List<String>? allDayRoundOffHours;

  Data(
      {this.userMasterID,
      this.employeeCode,
      this.displayName,
      this.userNumber,
      this.company,
      this.branch,
      this.department,
      this.designation,
      this.division,
      this.workingArea,
      this.project,
      this.leaveCountsData,
      this.attendanceData,
      this.allDayAttedanceStatus,
      this.allDayIntimes,
      this.allDayOuttimes,
      this.allDayRoundOffHours});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    employeeCode = json['employeeCode'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    company = json['company'];
    branch = json['branch'];
    department = json['department'];
    designation = json['designation'];
    division = json['division'];
    workingArea = json['workingArea'];
    project = json['project'];
    if (json['leaveCountsData'] != null) {
      leaveCountsData = <LeaveCountsData>[];
      json['leaveCountsData'].forEach((v) {
        leaveCountsData!.add(new LeaveCountsData.fromJson(v));
      });
    }
    if (json['attendanceData'] != null) {
      attendanceData = <AttendanceData>[];
      json['attendanceData'].forEach((v) {
        attendanceData!.add(new AttendanceData.fromJson(v));
      });
    }
    allDayAttedanceStatus = json['allDayAttedanceStatus']?.cast<String>();
    allDayIntimes = json['allDayIntimes']?.cast<String>();
    allDayOuttimes = json['allDayOuttimes']?.cast<String>();
    allDayRoundOffHours = json['allDayRoundOffHours']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['employeeCode'] = this.employeeCode;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['company'] = this.company;
    data['branch'] = this.branch;
    data['department'] = this.department;
    data['designation'] = this.designation;
    data['division'] = this.division;
    data['workingArea'] = this.workingArea;
    data['project'] = this.project;
    if (this.leaveCountsData != null) {
      data['leaveCountsData'] = this.leaveCountsData!.map((v) => v.toJson()).toList();
    }
    if (this.attendanceData != null) {
      data['attendanceData'] = this.attendanceData!.map((v) => v.toJson()).toList();
    }
    data['allDayAttedanceStatus'] = this.allDayAttedanceStatus;
    data['allDayIntimes'] = this.allDayIntimes;
    data['allDayOuttimes'] = this.allDayOuttimes;
    data['allDayRoundOffHours'] = this.allDayRoundOffHours;
    return data;
  }
}

class LeaveCountsData {
  int? leaveID;
  int? leaveTranId;
  String? leaveName;
  int? usedCount;

  LeaveCountsData({this.leaveID, this.leaveTranId, this.leaveName, this.usedCount});

  LeaveCountsData.fromJson(Map<String, dynamic> json) {
    leaveID = json['LeaveID'];
    leaveTranId = json['LeaveTranId'];
    leaveName = json['LeaveName'];
    usedCount = json['usedCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveID'] = this.leaveID;
    data['LeaveTranId'] = this.leaveTranId;
    data['LeaveName'] = this.leaveName;
    data['usedCount'] = this.usedCount;
    return data;
  }
}

class AttendanceData {
  String? attendanceDate;
  String? formattedAttendanceDate;
  String? title;
  String? inTime;
  String? outTime;
  String? inDateTime;
  String? outDateTime;
  String? minutes;
  String? shift;
  String? shiftHours;
  String? shiftInTime;
  String? shiftOutTime;

  AttendanceData(
      {this.attendanceDate,
      this.formattedAttendanceDate,
      this.title,
      this.inTime,
      this.outTime,
      this.inDateTime,
      this.outDateTime,
      this.minutes,
      this.shift,
      this.shiftHours,
      this.shiftInTime,
      this.shiftOutTime});

  AttendanceData.fromJson(Map<String, dynamic> json) {
    attendanceDate = json['attendanceDate'];
    formattedAttendanceDate = json['formattedAttendanceDate'];
    title = json['title'];
    inTime = json['inTime'];
    outTime = json['outTime'];
    inDateTime = json['inDateTime'];
    outDateTime = json['outDateTime'];
    minutes = json['minutes'];
    shift = json['shift'];
    shiftHours = json['shiftHours'];
    shiftInTime = json['shiftInTime'];
    shiftOutTime = json['shiftOutTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceDate'] = this.attendanceDate;
    data['formattedAttendanceDate'] = this.formattedAttendanceDate;
    data['title'] = this.title;
    data['inTime'] = this.inTime;
    data['outTime'] = this.outTime;
    data['inDateTime'] = this.inDateTime;
    data['outDateTime'] = this.outDateTime;
    data['minutes'] = this.minutes;
    data['shift'] = this.shift;
    data['shiftHours'] = this.shiftHours;
    data['shiftInTime'] = this.shiftInTime;
    data['shiftOutTime'] = this.shiftOutTime;
    return data;
  }
}
