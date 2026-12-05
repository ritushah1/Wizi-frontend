class AttendanceCorrectionLogModel {
  int? status;
  Data? data;

  AttendanceCorrectionLogModel({this.status, this.data});

  AttendanceCorrectionLogModel.fromJson(Map<String, dynamic> json) {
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
  int? attendanceCorrectionRequestId;
  String? attendanceDate;
  int? authorizationStatus;
  int? status;
  int? correctionStatus;
  String? remark;
  String? attendanceCorrectionReasonID;
  int? createBy;
  int? updateBy;
  AttData? attData;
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
      this.remark,
      this.attendanceCorrectionReasonID,
      this.createBy,
      this.updateBy,
      this.attData,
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
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    attData = json['attData'] != null ? AttData.fromJson(json['attData']) : null;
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
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceCorrectionRequestId'] = this.attendanceCorrectionRequestId;
    data['AttendanceDate'] = this.attendanceDate;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['correctionStatus'] = this.correctionStatus;
    data['remark'] = this.remark;
    data['attendanceCorrectionReasonID'] = this.attendanceCorrectionReasonID;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    if (this.attendanceCorrectionLogs != null) {
      data['attendanceCorrectionLogs'] = this.attendanceCorrectionLogs!.map((v) => v.toJson()).toList();
    }
    if (this.attendanceCorrectionReason != null) {
      data['attendanceCorrectionReason'] = this.attendanceCorrectionReason!.toJson();
    }
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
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
  dynamic roundOffMinutes;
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
  int? companyMasterID;

  AttendanceCorrectionReason({this.attendanceCorrectionReasonID, this.reason, this.isDefault, this.companyMasterID});

  AttendanceCorrectionReason.fromJson(Map<String, dynamic> json) {
    attendanceCorrectionReasonID = json['attendanceCorrectionReasonID'];
    reason = json['reason'];
    isDefault = json['isDefault'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceCorrectionReasonID'] = this.attendanceCorrectionReasonID;
    data['reason'] = this.reason;
    data['isDefault'] = this.isDefault;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeBranches>? employeeBranches;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.employeeDesignations,
      this.employeeJoiningDetails,
      this.employeeDepartments,
      this.employeeDivisions,
      this.employeeWorkingAreas,
      this.employeeBranches});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(new EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(new EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(new EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] = this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] = this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationID'] = this.designationID;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    return data;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationName'] = this.designationName;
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

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentID'] = this.departmentID;
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
    return data;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentName'] = this.departmentName;
    return data;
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
    division = json['division'] != null ? new Division.fromJson(json['division']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['divisionId'] = this.divisionId;
    data['startDate'] = this.startDate;
    if (this.division != null) {
      data['division'] = this.division!.toJson();
    }
    return data;
  }
}

class Division {
  String? divisionName;

  Division({this.divisionName});

  Division.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['divisionName'] = this.divisionName;
    return data;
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
    workingArea = json['workingArea'] != null ? new WorkingArea.fromJson(json['workingArea']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['workingAreaId'] = this.workingAreaId;
    data['startDate'] = this.startDate;
    if (this.workingArea != null) {
      data['workingArea'] = this.workingArea!.toJson();
    }
    return data;
  }
}

class WorkingArea {
  String? workingAreaName;

  WorkingArea({this.workingAreaName});

  WorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['workingAreaName'] = this.workingAreaName;
    return data;
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchID'] = this.branchID;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    return data;
  }
}
