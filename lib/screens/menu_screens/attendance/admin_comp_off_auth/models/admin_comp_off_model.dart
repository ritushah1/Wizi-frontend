class AdminCompOffAuthModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AdminCompOffAuthModel({this.status, this.data, this.totalcount});

  AdminCompOffAuthModel.fromJson(Map<String, dynamic> json) {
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
  int? coffMasterID;
  int? leaveTranId;
  int? userMasterID;
  String? leaveCreatedDate;
  int? yearMM;
  String? leaveAddNew;
  int? authorizationStatus;
  int? status;
  String? createBy;
  String? expiryDate;
  bool? isAuthorizedBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  CreatedByUser? createdByUser;

  Data(
      {this.coffMasterID,
      this.leaveTranId,
      this.userMasterID,
      this.leaveCreatedDate,
      this.yearMM,
      this.leaveAddNew,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.expiryDate,
      this.isAuthorizedBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.createdByUser});

  Data.fromJson(Map<String, dynamic> json) {
    coffMasterID = json['coffMasterID'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    leaveCreatedDate = json['LeaveCreatedDate'];
    yearMM = json['YearMM'];
    leaveAddNew = json['LeaveAddNew'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    expiryDate = json['expiryDate'];

    isAuthorizedBy = json['isAuthorizedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    createdByUser = json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['coffMasterID'] = this.coffMasterID;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['LeaveCreatedDate'] = this.leaveCreatedDate;
    data['YearMM'] = this.yearMM;
    data['LeaveAddNew'] = this.leaveAddNew;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['expiryDate'] = this.expiryDate;

    data['isAuthorizedBy'] = this.isAuthorizedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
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
  List<AuthorizationDetails>? authorizationDetails;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;

  UserMaster(
      {this.displayName,
      this.userNumber,
      this.userMasterID,
      this.photo,
      this.employeeJoiningDetails,
      this.authorizationDetails,
      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeBranches});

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
    if (json['authorizationDetails'] != null) {
      authorizationDetails = <AuthorizationDetails>[];
      json['authorizationDetails'].forEach((v) {
        authorizationDetails!.add(new AuthorizationDetails.fromJson(v));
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
    if (this.authorizationDetails != null) {
      data['authorizationDetails'] = this.authorizationDetails!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDesignations != null) {
      data['employeeDesignations'] = this.employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDepartments != null) {
      data['employeeDepartments'] = this.employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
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

class AuthorizationDetails {
  String? authorizationCriteriaID;

  AuthorizationDetails({this.authorizationCriteriaID});

  AuthorizationDetails.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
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

class CreatedByUser {
  String? displayName;

  CreatedByUser({this.displayName});

  CreatedByUser.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}
