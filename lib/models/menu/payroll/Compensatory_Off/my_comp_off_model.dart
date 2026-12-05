class MyCompOffModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MyCompOffModel({this.status, this.data, this.totalcount});

  MyCompOffModel.fromJson(Map<String, dynamic> json) {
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
  dynamic leaveBalTranId;
  int? leaveTranId;
  int? userMasterID;
  String? leaveCreatedDate;
  int? yearMM;
  String? leaveAddNew;
  dynamic authorizationStatus;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  CreatedByUser? createdByUser;

  Data(
      {this.coffMasterID,
      this.leaveBalTranId,
      this.leaveTranId,
      this.userMasterID,
      this.leaveCreatedDate,
      this.yearMM,
      this.leaveAddNew,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.createdByUser});

  Data.fromJson(Map<String, dynamic> json) {
    coffMasterID = json['coffMasterID'];
    leaveBalTranId = json['LeaveBalTranId'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    leaveCreatedDate = json['LeaveCreatedDate'];
    yearMM = json['YearMM'];
    leaveAddNew = json['LeaveAddNew'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['coffMasterID'] = this.coffMasterID;
    data['LeaveBalTranId'] = this.leaveBalTranId;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['LeaveCreatedDate'] = this.leaveCreatedDate;
    data['YearMM'] = this.yearMM;
    data['LeaveAddNew'] = this.leaveAddNew;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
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
  int? userMasterID;
  String? userNumber;
  String? displayName;
  List<AttendanceTransactions>? attendanceTransactions;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;

  UserMaster(
      {this.userMasterID,
      this.userNumber,
      this.displayName,
      this.attendanceTransactions,
      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeBranches,
      this.employeeJoiningDetails});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    userNumber = json['userNumber'];
    displayName = json['displayName'];
    if (json['attendanceTransactions'] != null) {
      attendanceTransactions = <AttendanceTransactions>[];
      json['attendanceTransactions'].forEach((v) {
        attendanceTransactions!.add(new AttendanceTransactions.fromJson(v));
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
    data['userNumber'] = this.userNumber;
    data['displayName'] = this.displayName;
    if (this.attendanceTransactions != null) {
      data['attendanceTransactions'] = this.attendanceTransactions!.map((v) => v.toJson()).toList();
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
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AttendanceTransactions {
  String? inDatetime;
  String? outDateTime;

  AttendanceTransactions({this.inDatetime, this.outDateTime});

  AttendanceTransactions.fromJson(Map<String, dynamic> json) {
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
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
