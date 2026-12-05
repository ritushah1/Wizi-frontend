class LeaveModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LeaveModel({this.status, this.data, this.totalcount});

  LeaveModel.fromJson(Map<String, dynamic> json) {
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
  String? dayType;
  String? fromDate;
  String? toDate;
  String? leaveDays;
  String? remark;
  int? authorizationStatus;
  int? status;
  String? attachment;
  bool? isAutoApproved;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  HrLeaveType? hrLeaveType;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;
  List<UserLeaveTransactions>? userLeaveTransactions;
  List<ApprovedLeaveAuthorizations>? approvedLeaveAuthorizations;

  Data(
      {this.userLeaveApplicationID,
      this.dayType,
      this.fromDate,
      this.toDate,
      this.leaveDays,
      this.remark,
      this.authorizationStatus,
      this.status,
      this.attachment,
      this.isAutoApproved,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.hrLeaveType,
      this.createdByUserDetails,
      this.updatedByUserDetails,
      this.userLeaveTransactions,
      this.approvedLeaveAuthorizations});

  Data.fromJson(Map<String, dynamic> json) {
    userLeaveApplicationID = json['UserLeaveApplicationID'];
    dayType = json['DayType'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    leaveDays = json['LeaveDays'];
    remark = json['Remark'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    attachment = json['attachment'];
    isAutoApproved = json['isAutoApproved'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    hrLeaveType = json['hrLeaveType'] != null ? new HrLeaveType.fromJson(json['hrLeaveType']) : null;
    createdByUserDetails =
        json['createdByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['createdByUserDetails']) : null;
    updatedByUserDetails =
        json['updatedByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails']) : null;
    if (json['userLeaveTransactions'] != null) {
      userLeaveTransactions = <UserLeaveTransactions>[];
      json['userLeaveTransactions'].forEach((v) {
        userLeaveTransactions!.add(new UserLeaveTransactions.fromJson(v));
      });
    }
    if (json['approvedLeaveAuthorizations'] != null) {
      approvedLeaveAuthorizations = <ApprovedLeaveAuthorizations>[];
      json['approvedLeaveAuthorizations'].forEach((v) {
        approvedLeaveAuthorizations!.add(new ApprovedLeaveAuthorizations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserLeaveApplicationID'] = this.userLeaveApplicationID;
    data['DayType'] = this.dayType;
    data['FromDate'] = this.fromDate;
    data['ToDate'] = this.toDate;
    data['LeaveDays'] = this.leaveDays;
    data['Remark'] = this.remark;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['attachment'] = this.attachment;
    data['isAutoApproved'] = this.isAutoApproved;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.hrLeaveType != null) {
      data['hrLeaveType'] = this.hrLeaveType!.toJson();
    }
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    if (this.updatedByUserDetails != null) {
      data['updatedByUserDetails'] = this.updatedByUserDetails!.toJson();
    }
    if (this.userLeaveTransactions != null) {
      data['userLeaveTransactions'] = this.userLeaveTransactions!.map((v) => v.toJson()).toList();
    }
    if (this.approvedLeaveAuthorizations != null) {
      data['approvedLeaveAuthorizations'] = this.approvedLeaveAuthorizations!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDesignations>? employeeDesignations;
  List<AuthorizationDetails>? authorizationDetails;

  UserMaster(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.photo,
      this.employeeJoiningDetails,
      this.employeeDepartments,
      this.employeeDivisions,
      this.employeeWorkingAreas,
      this.employeeBranches,
      this.employeeDesignations,
      this.authorizationDetails});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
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
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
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
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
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
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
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

class HrLeaveType {
  LeaveMaster? leaveMaster;

  HrLeaveType({this.leaveMaster});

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
  String? leaveName;
  String? leaveDesc;

  LeaveMaster({this.leaveName, this.leaveDesc});

  LeaveMaster.fromJson(Map<String, dynamic> json) {
    leaveName = json['LeaveName'];
    leaveDesc = json['LeaveDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveName'] = this.leaveName;
    data['LeaveDesc'] = this.leaveDesc;
    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? userNumber;

  CreatedByUserDetails({this.userMasterID, this.displayName, this.companyMasterId, this.userNumber});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class UserLeaveTransactions {
  dynamic days;
  String? date;
  int? status;
  String? leaveName;

  UserLeaveTransactions({this.days, this.date, this.status, this.leaveName});

  UserLeaveTransactions.fromJson(Map<String, dynamic> json) {
    days = json['days'].toString();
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

class ApprovedLeaveAuthorizations {
  dynamic days;
  String? date;
  int? status;
  String? leaveName;
  CreatedByUserDetails? createdByUserDetails;

  ApprovedLeaveAuthorizations({this.days, this.date, this.status, this.leaveName, this.createdByUserDetails});

  ApprovedLeaveAuthorizations.fromJson(Map<String, dynamic> json) {
    days = json['days'];
    date = json['date'];
    status = json['status'];
    leaveName = json['LeaveName'];
    createdByUserDetails =
        json['createdByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['createdByUserDetails']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['days'] = this.days;
    data['date'] = this.date;
    data['status'] = this.status;
    data['LeaveName'] = this.leaveName;
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    return data;
  }
}
