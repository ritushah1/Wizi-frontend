class DashboardTeam {
  int? status;
  String? message;
  List<Data>? data;
  int? len;

  DashboardTeam({this.status, this.message, this.data, this.len});

  DashboardTeam.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    len = json['len'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['len'] = this.len;
    return data;
  }
}

class Data {
  bool isSelected = false;
  int? userMasterID;
  Employee? employee;
  String? department;
  String? designation;
  String? attendancedate;
  AttendanceData? attendanceData;
  bool? isHoliday;
  bool? isWeekoff;
  String? weekoffName;
  String? holidayName;
  bool? isLeave;
  String? leaveNames;
  bool? isWorkFromHome;
  String? workFromHomeName;

  Data(
      {this.userMasterID,
      this.employee,
      this.department,
      this.designation,
      this.attendancedate,
      this.attendanceData,
      this.isHoliday,
      this.isWeekoff,
      this.weekoffName,
      this.holidayName,
      this.isLeave,
      this.leaveNames,
      this.isWorkFromHome,
      this.workFromHomeName});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
    department = json['department'];
    designation = json['designation'];
    attendancedate = json['attendancedate'];

    // ✅ FIX: handle if attendanceData is "", null, or a valid map
    if (json['attendanceData'] != null &&
        json['attendanceData'] is Map<String, dynamic> &&
        (json['attendanceData'] as Map<String, dynamic>).isNotEmpty) {
      attendanceData = AttendanceData.fromJson(json['attendanceData']);
    } else {
      attendanceData = null;
    }
    isHoliday = json['isHoliday'];
    isWeekoff = json['isWeekoff'];
    weekoffName = json['weekoffName'];
    holidayName = json['holidayName'];
    isLeave = json['isLeave'];
    leaveNames = json['leaveNames'];
    isWorkFromHome = json['isWorkFromHome'];
    workFromHomeName = json['workFromHomeName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    data['department'] = this.department;
    data['designation'] = this.designation;
    data['attendancedate'] = this.attendancedate;
    if (this.attendanceData != null) {
      data['attendanceData'] = this.attendanceData!.toJson();
    }
    data['isHoliday'] = this.isHoliday;
    data['isWeekoff'] = this.isWeekoff;
    data['weekoffName'] = this.weekoffName;
    data['holidayName'] = this.holidayName;
    data['isLeave'] = this.isLeave;
    data['leaveNames'] = this.leaveNames;
    data['isWorkFromHome'] = this.isWorkFromHome;
    data['workFromHomeName'] = this.workFromHomeName;
    return data;
  }
}

class Employee {
  String? displayName;
  String? userNumber;
  String? photo;
  String? firstName;
  String? lastName;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;

  Employee({this.displayName, this.userNumber, this.photo, this.firstName, this.lastName, this.employeeJoiningDetails});

  Employee.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    return data;
  }
}

class AttendanceData {
  int? userMasterID;
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  String? fulldayhalfday;

  AttendanceData({
    this.userMasterID,
    this.inDatetime,
    this.outDateTime,
    this.attendanceDate,
    this.fulldayhalfday,
  });

  AttendanceData.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    fulldayhalfday = json['fulldayhalfday'] == null ? null : json['fulldayhalfday'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['AttendanceDate'] = this.attendanceDate;
    data['fulldayhalfday'] = this.fulldayhalfday;

    return data;
  }
}
