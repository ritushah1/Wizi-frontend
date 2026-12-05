class AdminLeaveAuthModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AdminLeaveAuthModel({this.status, this.data, this.totalcount});

  AdminLeaveAuthModel.fromJson(Map<String, dynamic> json) {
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
  bool attachmentLoading = false;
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
  String? attachment;
  String? leaveFrom;
  String? authorizationCriteriaID;
  String? authorizedBy;
  String? authorizedAt;
  bool? isAuthorizedBy;
  String? authorizerRemark;
  bool? isAutoApproved;
  String? createdAt;
  String? updatedAt;
  Authorizer? authorizer;
  Authorizer? createdByUserDetails;
  Authorizer? updatedByUserDetails;
  UserMaster? userMaster;
  HrLeaveType? hrLeaveType;
  List<UserLeaveTransactions>? userLeaveTransactions;

  Data(
      {this.userLeaveApplicationID,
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
        this.attachment,
        this.leaveFrom,
        this.authorizationCriteriaID,
        this.authorizedBy,
        this.authorizedAt,
        this.isAuthorizedBy,
        this.authorizerRemark,
        this.isAutoApproved,
        this.createdAt,
        this.updatedAt,
        this.authorizer,
        this.createdByUserDetails,
        this.updatedByUserDetails,
        this.userMaster,
        this.hrLeaveType,
        this.userLeaveTransactions});

  Data.fromJson(Map<String, dynamic> json) {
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
    attachment = json['attachment'];
    leaveFrom = json['leaveFrom'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    authorizedBy = json['authorizedBy'];
    authorizedAt = json['authorizedAt'];
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark'];
    isAutoApproved = json['isAutoApproved'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    authorizer = json['authorizer'] != null
        ? new Authorizer.fromJson(json['authorizer'])
        : null;
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new Authorizer.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new Authorizer.fromJson(json['updatedByUserDetails'])
        : null;
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
    hrLeaveType = json['hrLeaveType'] != null
        ? new HrLeaveType.fromJson(json['hrLeaveType'])
        : null;
    if (json['userLeaveTransactions'] != null) {
      userLeaveTransactions = <UserLeaveTransactions>[];
      json['userLeaveTransactions'].forEach((v) {
        userLeaveTransactions!.add(new UserLeaveTransactions.fromJson(v));
      });
    }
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
    data['attachment'] = this.attachment;
    data['leaveFrom'] = this.leaveFrom;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['authorizedBy'] = this.authorizedBy;
    data['authorizedAt'] = this.authorizedAt;
    data['isAuthorizedBy'] = this.isAuthorizedBy;
    data['authorizerRemark'] = this.authorizerRemark;
    data['isAutoApproved'] = this.isAutoApproved;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.authorizer != null) {
      data['authorizer'] = this.authorizer!.toJson();
    }
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    if (this.updatedByUserDetails != null) {
      data['updatedByUserDetails'] = this.updatedByUserDetails!.toJson();
    }
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.hrLeaveType != null) {
      data['hrLeaveType'] = this.hrLeaveType!.toJson();
    }
    if (this.userLeaveTransactions != null) {
      data['userLeaveTransactions'] =
          this.userLeaveTransactions!.map((v) => v.toJson()).toList();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}

class UserMaster {
  String? displayName;
  String? userNumber;
  int? userMasterID;
  String? photo;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<AuthorizationDetails>? authorizationDetails;

  UserMaster(
      {this.displayName,
        this.userNumber,
        this.userMasterID,
        this.photo,
        this.employeeJoiningDetails,
        this.employeeDesignations,
        this.employeeDepartments,
        this.employeeBranches,
        this.employeeDivisions,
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
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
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
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] =
          this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.authorizationDetails != null) {
      data['authorizationDetails'] =
          this.authorizationDetails!.map((v) => v.toJson()).toList();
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

class EmployeeDivisions {
  int? divisionId;
  Division? division;

  EmployeeDivisions({this.divisionId, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    division = json['division'] != null
        ? new Division.fromJson(json['division'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['divisionId'] = this.divisionId;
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
  WorkingArea? workingArea;

  EmployeeWorkingAreas({this.workingAreaId, this.workingArea});

  EmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    workingArea = json['workingArea'] != null
        ? new WorkingArea.fromJson(json['workingArea'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['workingAreaId'] = this.workingAreaId;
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

  AuthorizationDetails(
      {this.authorizationCriteriaID, this.authorizationCriteriaMaster});

  AuthorizationDetails.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(
        json['AuthorizationCriteriaMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] =
          this.authorizationCriteriaMaster!.toJson();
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

class HrLeaveType {
  int? leaveID;
  LeaveMaster? leaveMaster;

  HrLeaveType({this.leaveID, this.leaveMaster});

  HrLeaveType.fromJson(Map<String, dynamic> json) {
    leaveID = json['LeaveID'];
    leaveMaster = json['LeaveMaster'] != null
        ? new LeaveMaster.fromJson(json['LeaveMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveID'] = this.leaveID;
    if (this.leaveMaster != null) {
      data['LeaveMaster'] = this.leaveMaster!.toJson();
    }
    return data;
  }
}

class LeaveMaster {
  String? leaveName;

  LeaveMaster({this.leaveName});

  LeaveMaster.fromJson(Map<String, dynamic> json) {
    leaveName = json['LeaveName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveName'] = this.leaveName;
    return data;
  }
}

class UserLeaveTransactions {
  int? days;
  String? date;
  int? status;
  String? leaveName;

  UserLeaveTransactions({this.days, this.date, this.status, this.leaveName});

  UserLeaveTransactions.fromJson(Map<String, dynamic> json) {
    days = json['days'];
    date = json['date'];
    status = json['status'];
    leaveName = json['LeaveName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['days'] = this.days;
    data['date'] = this.date;
    data['status'] = this.status;
    data['LeaveName'] = this.leaveName;
    return data;
  }
}
