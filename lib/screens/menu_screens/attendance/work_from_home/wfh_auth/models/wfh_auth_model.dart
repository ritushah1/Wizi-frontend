class WfhAuthModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalRecords;
  int? currentPage;
  int? totalPages;

  WfhAuthModel({this.status, this.message, this.data, this.totalRecords, this.currentPage, this.totalPages});

  WfhAuthModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalRecords = json['totalRecords'];
    currentPage = json['currentPage'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalRecords'] = this.totalRecords;
    data['currentPage'] = this.currentPage;
    data['totalPages'] = this.totalPages;
    return data;
  }
}

class Data {
  String? whAuthoriztaionid;
  String? userWorkFromHomeID;
  String? userMasterID;
  String? remark;
  int? authStatus;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  UserWorkFromHome? userWorkFromHome;

  Data(
      {this.whAuthoriztaionid,
      this.userWorkFromHomeID,
      this.userMasterID,
      this.remark,
      this.authStatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.userWorkFromHome});

  Data.fromJson(Map<String, dynamic> json) {
    whAuthoriztaionid = json['whAuthoriztaionid'];
    userWorkFromHomeID = json['userWorkFromHomeID'];
    userMasterID = json['userMasterID'];
    remark = json['remark'];
    authStatus = json['authStatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userWorkFromHome =
        json['userWorkFromHome'] != null ? new UserWorkFromHome.fromJson(json['userWorkFromHome']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['whAuthoriztaionid'] = this.whAuthoriztaionid;
    data['userWorkFromHomeID'] = this.userWorkFromHomeID;
    data['userMasterID'] = this.userMasterID;
    data['remark'] = this.remark;
    data['authStatus'] = this.authStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userWorkFromHome != null) {
      data['userWorkFromHome'] = this.userWorkFromHome!.toJson();
    }
    return data;
  }
}

class UserWorkFromHome {
  String? id;
  String? userMasterID;
  String? dayType;
  String? fromDate;
  String? toDate;
  String? workFromHomeDays;
  String? remark;
  int? authorizationStatus;
  int? status;
  String? authorizationCriteriaID;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;

  UserWorkFromHome(
      {this.id,
      this.userMasterID,
      this.dayType,
      this.fromDate,
      this.toDate,
      this.workFromHomeDays,
      this.remark,
      this.authorizationStatus,
      this.status,
      this.authorizationCriteriaID,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster});

  UserWorkFromHome.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userMasterID = json['userMasterID'];
    dayType = json['dayType'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    workFromHomeDays = json['workFromHomeDays'];
    remark = json['remark'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userMasterID'] = this.userMasterID;
    data['dayType'] = this.dayType;
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
    data['workFromHomeDays'] = this.workFromHomeDays;
    data['remark'] = this.remark;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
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
  String? userNumber;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDepartments>? employeeDepartments;

  UserMaster(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.employeeJoiningDetails,
      this.employeeDesignations,
      this.employeeBranches,
      this.employeeDepartments});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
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
