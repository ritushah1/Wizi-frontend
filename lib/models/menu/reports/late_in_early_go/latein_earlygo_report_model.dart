class LateInEarlyGoReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LateInEarlyGoReportModel({this.status, this.data, this.totalcount});

  LateInEarlyGoReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? attendanceTransID;
  int? userMasterID;
  dynamic departmentID;
  dynamic designationID;
  String? branchID;
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  dynamic shift;
  String? shifthrs;
  String? shiftIntime;
  String? shiftoutTime;
  String? inHrs;
  String? outHrs;
  String? lateBy;
  String? earlyBy;
  String? panalty;
  String? panaltyDeduction;
  dynamic fulldayhalfday;
  int? punchINbranch;
  int? punchOUTbranch;
  String? locationTypeIN;
  String? locationTypeOUT;
  int? goEarlyUsed;
  String? createBy;
  String? createByIp;
  int? status;
  String? updateBy;
  String? updateByIp;
  int? latePenaltyMinutes;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;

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
      this.latePenaltyMinutes,
      this.createdAt,
      this.updatedAt,
      this.userMaster});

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
    updateByIp = json['updateByIp'];
    latePenaltyMinutes = json['latePenaltyMinutes'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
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
    data['latePenaltyMinutes'] = this.latePenaltyMinutes;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;

  UserMaster(
      {this.userMasterID,
      this.displayName,
      this.employeeJoiningDetails});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;
  String? salarytype;

  EmployeeJoiningDetails({this.employeeCode, this.salarytype});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
    salarytype = json['salarytype'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    data['salarytype'] = this.salarytype;
    return data;
  }
}
