class EditAttendanceCorrectionModel {
  int? status;
  Data? data;

  EditAttendanceCorrectionModel({this.status, this.data});

  EditAttendanceCorrectionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? attendanceCorrectionRequestId;
  String? attendanceDate;
  int? authorizationStatus;
  int? status;
  int? correctionStatus;
  String? remark;
  String? attendanceCorrectionReasonID;
  AttData? attData;
  String? attnCorrPermission;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  List<AttendanceCorrectionLogs>? attendanceCorrectionLogs;
  AttendanceCorrectionReason? attendanceCorrectionReason;
  Employee? employee;

  Data(
      {this.attendanceCorrectionRequestId,
      this.attendanceDate,
      this.authorizationStatus,
      this.status,
      this.correctionStatus,
      this.remark,
      this.attendanceCorrectionReasonID,
      this.attData,
      this.attnCorrPermission,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
      this.attendanceCorrectionLogs,
      this.attendanceCorrectionReason,
      this.employee});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceCorrectionRequestId = json['attendanceCorrectionRequestId'];
    attendanceDate = json['AttendanceDate'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    correctionStatus = json['correctionStatus'];
    remark = json['remark'];
    attendanceCorrectionReasonID = json['attendanceCorrectionReasonID'];
    attData = json['attData'] != null ? AttData.fromJson(json['attData']) : null;
    attnCorrPermission = json['attnCorrPermission'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    if (json['attendanceCorrectionLogs'] != null) {
      attendanceCorrectionLogs = <AttendanceCorrectionLogs>[];
      json['attendanceCorrectionLogs'].forEach((v) {
        attendanceCorrectionLogs!.add(new AttendanceCorrectionLogs.fromJson(v));
      });
    }
    attendanceCorrectionReason = json['attendanceCorrectionReason'] != null
        ? new AttendanceCorrectionReason.fromJson(json['attendanceCorrectionReason'])
        : null;
    employee = json['employee'] != null ? Employee.fromJson(json['employee']) : null;
  }
}

class AttData {
  String? attendanceTransID;
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  String? shiftID;
  String? shiftName;
  String? shifthrs;
  String? shiftIntime;
  String? shiftoutTime;
  String? fulldayhalfday;
  int? roundOffMinutes;
  List<AttendaceLogs>? attendaceLogs;

  AttData(
      {this.attendanceTransID,
      this.inDatetime,
      this.outDateTime,
      this.attendanceDate,
      this.shiftID,
      this.shiftName,
      this.shifthrs,
      this.shiftIntime,
      this.shiftoutTime,
      this.fulldayhalfday,
      this.roundOffMinutes,
      this.attendaceLogs});

  AttData.fromJson(Map<String, dynamic> json) {
    attendanceTransID = json['AttendanceTransID'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    shiftID = json['ShiftID'];
    shiftName = json['ShiftName'];
    shifthrs = json['Shifthrs'];
    shiftIntime = json['ShiftIntime'];
    shiftoutTime = json['ShiftoutTime'];
    fulldayhalfday = json['fulldayhalfday'];
    roundOffMinutes = json['roundOffMinutes'];
    if (json['attendaceLogs'] != null) {
      attendaceLogs = <AttendaceLogs>[];
      json['attendaceLogs'].forEach((v) {
        attendaceLogs!.add(AttendaceLogs.fromJson(v));
      });
    }
  }
}

class AttendaceLogs {
  String? direction;
  String? logDateTime;

  AttendaceLogs({this.direction, this.logDateTime});

  AttendaceLogs.fromJson(Map<String, dynamic> json) {
    direction = json['direction'];
    logDateTime = json['logDateTime'];
  }
}

class AttendanceCorrectionLogs {
  int? id;
  String? logDateTime;
  String? direction;
  String? attendanceStatus;
  bool? isChangeLog;
  int? shiftID;
  String? logId;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;

  int? attendanceCorrectionRequestId;
  Shift? shift;

  AttendanceCorrectionLogs(
      {this.id,
      this.logDateTime,
      this.direction,
      this.attendanceStatus,
      this.isChangeLog,
      this.shiftID,
      this.logId,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.attendanceCorrectionRequestId,
      this.shift});

  AttendanceCorrectionLogs.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
    attendanceStatus = json['attendanceStatus'];
    isChangeLog = json['isChangeLog'];
    shiftID = json['shiftID'];
    logId = json['logId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];

    attendanceCorrectionRequestId = json['attendanceCorrectionRequestId'];
    shift = json['shift'] != null ? new Shift.fromJson(json['shift']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    data['attendanceStatus'] = this.attendanceStatus;
    data['isChangeLog'] = this.isChangeLog;
    data['shiftID'] = this.shiftID;
    data['logId'] = this.logId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;

    data['attendanceCorrectionRequestId'] = this.attendanceCorrectionRequestId;
    if (this.shift != null) {
      data['shift'] = this.shift!.toJson();
    }
    return data;
  }
}

class Shift {
  String? shiftName;

  Shift({this.shiftName});

  Shift.fromJson(Map<String, dynamic> json) {
    shiftName = json['shiftName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftName'] = this.shiftName;
    return data;
  }
}

class AttendanceCorrectionReason {
  String? attendanceCorrectionReasonID;
  String? reason;
  bool? isDefault;

  AttendanceCorrectionReason({this.attendanceCorrectionReasonID, this.reason, this.isDefault});

  AttendanceCorrectionReason.fromJson(Map<String, dynamic> json) {
    attendanceCorrectionReasonID = json['attendanceCorrectionReasonID'];
    reason = json['reason'];
    isDefault = json['isDefault'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceCorrectionReasonID'] = this.attendanceCorrectionReasonID;
    data['reason'] = this.reason;
    data['isDefault'] = this.isDefault;
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.employeeJoiningDetails,
      this.employeeBranches,
      this.employeeDepartments,
      this.employeeDesignations,
      this.employeeDivisions,
      this.employeeWorkingAreas});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(EmployeeWorkingAreas.fromJson(v));
      });
    }
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? BranchMaster.fromJson(json['branchMaster']) : null;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }
}

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null ? Department.fromJson(json['department']) : null;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }
}

class EmployeeDivisions {
  int? divisionId;
  String? startDate;
  Division? division;

  EmployeeDivisions({this.divisionId, this.startDate, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate'];
    division = json['division'] != null ? Division.fromJson(json['division']) : null;
  }
}

class Division {
  String? divisionName;

  Division({this.divisionName});

  Division.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName'];
  }
}

class EmployeeWorkingAreas {
  int? workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmployeeWorkingAreas({this.workingAreaId, this.startDate, this.workingArea});

  EmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate'];
    workingArea = json['workingArea'] != null ? WorkingArea.fromJson(json['workingArea']) : null;
  }
}

class WorkingArea {
  String? workingAreaName;

  WorkingArea({this.workingAreaName});

  WorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName'];
  }
}
