class LeaveDataShowModel {
  int? status;
  List<Data>? data;

  LeaveDataShowModel({this.status, this.data});

  LeaveDataShowModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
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
  String? createByIp;
  String? rejectionRemarks;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  List<ApprovedLeaveAuthorizations>? approvedLeaveAuthorizations;
  String? username;
  UserLeave? userLeave;

  Data(
      {this.authorizationRequestId,
      this.tableName,
      this.referenceID,
      this.userMasterID,
      this.status,
      this.authstatus,
      this.createBy,
      this.createByIp,
      this.rejectionRemarks,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.userLeave,
      this.approvedLeaveAuthorizations,
      this.username});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    tableName = json['TableName'];
    referenceID = json['ReferenceID'];
    userMasterID = json['userMasterID'];
    status = json['status'];
    authstatus = json['authstatus'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    rejectionRemarks = json['rejectionRemarks'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    userLeave = json['userLeave'] != null ? new UserLeave.fromJson(json['userLeave']) : null;
    if (json['approvedLeaveAuthorizations'] != null) {
      approvedLeaveAuthorizations = <ApprovedLeaveAuthorizations>[];
      json['approvedLeaveAuthorizations'].forEach((v) {
        approvedLeaveAuthorizations!.add(new ApprovedLeaveAuthorizations.fromJson(v));
      });
    }
    username = json['username'];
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
    data['createByIp'] = this.createByIp;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.userLeave != null) {
      data['userLeave'] = this.userLeave!.toJson();
    }
    if (this.approvedLeaveAuthorizations != null) {
      data['approvedLeaveAuthorizations'] = this.approvedLeaveAuthorizations!.map((v) => v.toJson()).toList();
    }
    data['username'] = this.username;
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? userNumber;
  String? photo;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeDivisions>? employeeDivisions;
  List<AuthorizationDetails>? authorizationDetails;

  UserMaster(
      {this.userMasterID,
      this.displayName,
      this.companyMasterId,
      this.userNumber,
      this.photo,
      this.employeeJoiningDetails,
      this.employeeDesignations,
      this.employeeBranches,
      this.employeeDepartments,
      this.employeeWorkingAreas,
      this.employeeDivisions,
      this.authorizationDetails});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];

    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(new EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(new EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(new EmployeeDivisions.fromJson(v));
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
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    ;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] = this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] = this.employeeDivisions!.map((v) => v.toJson()).toList();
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

class UserLeave {
  String? userLeaveApplicationID;
  String? leaveTranId;
  String? userMasterID;
  HrLeaveType? hrLeaveType;
  String? dayType;
  String? fromDate;
  String? toDate;
  String? leaveDays;
  String? remark;
  int? authorizationStatus;
  String? createdAt;
  String? updatedAt;
  String? authorizedAt;
  Authorizer? authorizer;

  UserLeave(
      {this.userLeaveApplicationID,
      this.leaveTranId,
      this.hrLeaveType,
      this.userMasterID,
      this.dayType,
      this.fromDate,
      this.toDate,
      this.leaveDays,
      this.remark,
      this.authorizationStatus,
      this.createdAt,
      this.updatedAt,
      this.authorizedAt,
      this.authorizer});

  UserLeave.fromJson(Map<String, dynamic> json) {
    userLeaveApplicationID = json['UserLeaveApplicationID'];
    leaveTranId = json['LeaveTranId'];
    dayType = json['DayType'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    leaveDays = json['LeaveDays'];
    remark = json['Remark'];
    authorizationStatus = json['authorizationStatus'];
    userMasterID = json['userMasterID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    authorizedAt = json['authorizedAt'];
    hrLeaveType = json['hrLeaveType'] != null ? new HrLeaveType.fromJson(json['hrLeaveType']) : null;
    authorizer = json['authorizer'] != null ? new Authorizer.fromJson(json['authorizer']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserLeaveApplicationID'] = this.userLeaveApplicationID;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['DayType'] = this.dayType;
    data['FromDate'] = this.fromDate;
    data['ToDate'] = this.toDate;
    data['LeaveDays'] = this.leaveDays;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['authorizedAt'] = this.authorizedAt;

    data['Remark'] = this.remark;
    data['authorizationStatus'] = this.authorizationStatus;
    if (this.hrLeaveType != null) {
      data['hrLeaveType'] = this.hrLeaveType!.toJson();
    }
    if (this.authorizer != null) {
      data['authorizer'] = this.authorizer!.toJson();
    }
    return data;
  }
}

class Authorizer {
  String? displayName;

  Authorizer({this.displayName});

  Authorizer.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayName'] = displayName;
    return data;
  }
}

class HrLeaveType {
  LeaveMaster? leaveMaster;

  HrLeaveType({
    this.leaveMaster,
  });

  HrLeaveType.fromJson(Map<String, dynamic> json) {
    leaveMaster = json['LeaveMaster'] != null ? new LeaveMaster.fromJson(json['LeaveMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.leaveMaster != null) {
      data['LeaveMaster'] = this.leaveMaster!.toJson();
    }

    return data;
  }
}

class LeaveMaster {
  int? leaveID;
  String? leaveName;
  String? leaveDesc;

  LeaveMaster({
    this.leaveID,
    this.leaveName,
    this.leaveDesc,
  });

  LeaveMaster.fromJson(Map<String, dynamic> json) {
    leaveID = json['LeaveID'];
    leaveName = json['LeaveName'];
    leaveDesc = json['LeaveDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveID'] = this.leaveID;
    data['LeaveName'] = this.leaveName;
    data['LeaveDesc'] = this.leaveDesc;

    return data;
  }
}

class ApprovedLeaveAuthorizations {
  double? days;
  String? date;
  int? status;
  String? leaveName;
  int? leaveTranId;
  int? leaveId;
  bool? leaveTypeChange;

  ApprovedLeaveAuthorizations({
    this.days,
    this.date,
    this.status,
    this.leaveName,
    this.leaveTranId,
    this.leaveId,
    this.leaveTypeChange,
  });

  ApprovedLeaveAuthorizations.fromJson(Map<String, dynamic> json) {
    if (json['days'] is int) {
      days = (json['days'] as int).toDouble();
    } else if (json['days'] is String) {
      days = double.tryParse(json['days'] as String) ?? 1.0;
    } else if (json['days'] is double) {
      days = json['days'];
    } else {
      days = 1.0;
    }
    date = json['date'];
    status = json['status'];
    leaveName = json['LeaveName'];
    leaveTranId = json['LeaveTranId'];
    leaveId = json['LeaveID'];
    leaveTypeChange = json['leaveTypeChange'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['days'] = this.days;
    data['date'] = this.date;
    data['status'] = this.status;
    data['LeaveName'] = this.leaveName;
    data['LeaveTranId'] = this.leaveTranId;
    data['LeaveID'] = this.leaveId;
    data['leaveTypeChange'] = this.leaveTypeChange;

    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;
  String? companyWebsite;
  String? companyEmail;
  String? createBy;
  String? updateBy;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
    this.companyAddress,
    this.companyWebsite,
    this.companyEmail,
    this.createBy,
    this.updateBy,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    companyWebsite = json['companyWebsite'];
    companyEmail = json['companyEmail'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    data['companyWebsite'] = this.companyWebsite;
    data['companyEmail'] = this.companyEmail;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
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
        ? AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AuthorizationCriteriaID'] = authorizationCriteriaID;
    if (authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] = authorizationCriteriaMaster!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AuthorizationCriteria'] = authorizationCriteria;
    return data;
  }
}
