class AdminAttendanceCorrectionAuthListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AdminAttendanceCorrectionAuthListModel(
      {this.status, this.data, this.totalcount});

  AdminAttendanceCorrectionAuthListModel.fromJson(Map<String, dynamic> json) {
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
  int? attendanceCorrectionRequestId;
  String? attendanceDate;
  int? authorizationStatus;
  int? status;
  int? correctionStatus;
  String? remark;
  String? attendanceCorrectionReasonID;
  int? createBy;
  int? updateBy;
  String? authorizedBy;
  String? authorizedAt;
  bool? isAuthorizedBy;
  String? authorizerRemark;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  Employee? employee;

  Data(
      {this.attendanceCorrectionRequestId,
      this.attendanceDate,
      this.authorizationStatus,
      this.status,
      this.correctionStatus,
      this.remark,
      this.attendanceCorrectionReasonID,
      this.createBy,
      this.updateBy,
      this.authorizedBy,
      this.authorizedAt,
      this.isAuthorizedBy,
      this.authorizerRemark,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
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
    authorizedBy = json['authorizedBy'];
    authorizedAt = json['authorizedAt'];
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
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
    data['authorizedBy'] = this.authorizedBy;
    data['authorizedAt'] = this.authorizedAt;
    data['isAuthorizedBy'] = this.isAuthorizedBy;
    data['authorizerRemark'] = this.authorizerRemark;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.photo,
      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeBranches,
      this.employeeJoiningDetails,
      this.employeeDivisions,
      this.employeeWorkingAreas});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(new EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] =
          this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] =
          this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] =
          this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] =
          this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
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
    designation = json['designation'] != null
        ? new Designation.fromJson(json['designation'])
        : null;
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

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null
        ? new Department.fromJson(json['department'])
        : null;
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

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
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

class EmployeeDivisions {
  int? divisionId;
  String? startDate;
  Division? division;

  EmployeeDivisions({this.divisionId, this.startDate, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate'];
    division = json['division'] != null
        ? new Division.fromJson(json['division'])
        : null;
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
    workingArea = json['workingArea'] != null
        ? new WorkingArea.fromJson(json['workingArea'])
        : null;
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
