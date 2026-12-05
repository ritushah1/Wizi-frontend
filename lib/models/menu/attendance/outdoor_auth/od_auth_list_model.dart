class EditOdAuthDataModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EditOdAuthDataModel({this.status, this.data, this.totalcount});

  EditOdAuthDataModel.fromJson(Map<String, dynamic> json) {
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
  String? authorizationRequestId;
  String? tableName;
  String? referenceID;
  String? userMasterID;
  int? status;
  int? authstatus;
  String? createBy;
  int? viewstatus;
  String? createdAt;
  String? updatedAt;
  UserLeave? userLeave;

  Data(
      {this.authorizationRequestId,
      this.tableName,
      this.referenceID,
      this.userMasterID,
      this.status,
      this.authstatus,
      this.createBy,
      this.viewstatus,
      this.createdAt,
      this.updatedAt,
      this.userLeave});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    tableName = json['TableName'];
    referenceID = json['ReferenceID'];
    userMasterID = json['userMasterID'];
    status = json['status'];
    authstatus = json['authstatus'];
    createBy = json['createBy'];
    viewstatus = json['viewstatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userLeave = json['userLeave'] != null ? new UserLeave.fromJson(json['userLeave']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['TableName'] = this.tableName;
    data['ReferenceID'] = this.referenceID;
    data['userMasterID'] = this.userMasterID;
    data['status'] = this.status;
    data['authstatus'] = this.authstatus;
    data['createBy'] = this.createBy;
    data['viewstatus'] = this.viewstatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userLeave != null) {
      data['userLeave'] = this.userLeave!.toJson();
    }
    return data;
  }
}

class UserLeave {
  String? userLeaveApplicationID;
  String? leaveTranId;
  String? userMasterID;
  String? companyMasterID;
  String? dayType;
  String? fromDate;
  String? toDate;
  String? leaveDays;
  String? remark;
  int? authorizationStatus;
  String? createBy;
  String? updateBy;
  int? status;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;

  UserLeave({
    this.userLeaveApplicationID,
    this.leaveTranId,
    this.userMasterID,
    this.companyMasterID,
    this.dayType,
    this.fromDate,
    this.toDate,
    this.leaveDays,
    this.remark,
    this.authorizationStatus,
    this.createBy,
    this.updateBy,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.userMaster,
  });

  UserLeave.fromJson(Map<String, dynamic> json) {
    userLeaveApplicationID = json['UserLeaveApplicationID'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    dayType = json['DayType'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    leaveDays = json['LeaveDays'];
    remark = json['Remark'];
    authorizationStatus = json['authorizationStatus'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserLeaveApplicationID'] = this.userLeaveApplicationID;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['DayType'] = this.dayType;
    data['FromDate'] = this.fromDate;
    data['ToDate'] = this.toDate;
    data['LeaveDays'] = this.leaveDays;
    data['Remark'] = this.remark;
    data['authorizationStatus'] = this.authorizationStatus;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  String? displayName;
  String? userNumber;
  int? userMasterID;
  String? photo;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<AuthorizationDetails>? authorizationDetails;

  UserMaster(
      {this.displayName,
      this.userNumber,
      this.userMasterID,
      this.photo,
      this.employeeJoiningDetails,
      this.employeeDepartments,
      this.employeeDesignations,
      this.employeeDivisions,
      this.employeeBranches,
      this.employeeWorkingAreas,
      this.authorizationDetails});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    userMasterID = json['userMasterID'];
    photo = json['photo'];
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
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(new EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(new EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['authorizationDetails'] != null) {
      authorizationDetails = <AuthorizationDetails>[];
      json['authorizationDetails'].forEach((v) {
        authorizationDetails!.add(new AuthorizationDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['userMasterID'] = this.userMasterID;
    data['photo'] = this.photo;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] = this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] = this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.authorizationDetails != null) {
      data['authorizationDetails'] = this.authorizationDetails!.map((v) => v.toJson()).toList();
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

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation =
        json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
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

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster =
        json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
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

class EmployeeWorkingAreas {
  int? workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmployeeWorkingAreas({this.workingAreaId, this.startDate, this.workingArea});

  EmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate'];
    workingArea =
        json['workingArea'] != null ? new WorkingArea.fromJson(json['workingArea']) : null;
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

class AuthorizationDetails {
  String? authorizationCriteriaID;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;

  AuthorizationDetails({this.authorizationCriteriaID, this.authorizationCriteriaMaster});

  AuthorizationDetails.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] = this.authorizationCriteriaMaster!.toJson();
    }
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    return data;
  }
}
