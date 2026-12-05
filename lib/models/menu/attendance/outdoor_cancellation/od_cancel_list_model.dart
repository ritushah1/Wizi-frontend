class OdCancellationListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  OdCancellationListModel({this.status, this.data, this.totalcount});

  OdCancellationListModel.fromJson(Map<String, dynamic> json) {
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
  int? userLeaveTransactionID;
  int? referenceID;
  int? leaveTranId;
  dynamic days;
  String? date;
  int? issandwichleave;
  int? status;
  String? createBy;
  String? createByIp;
  dynamic leaveCancelRemark;
  String? createdAt;
  String? updatedAt;
  UserLeave? userLeave;

  Data(
      {this.userLeaveTransactionID,
        this.referenceID,
        this.leaveTranId,
        this.days,
        this.date,
        this.issandwichleave,
        this.status,
        this.createBy,
        this.createByIp,
        this.leaveCancelRemark,
        this.createdAt,
        this.updatedAt,
        this.userLeave});

  Data.fromJson(Map<String, dynamic> json) {
    userLeaveTransactionID = json['userLeaveTransactionID'];
    referenceID = json['ReferenceID'];
    leaveTranId = json['LeaveTranId'];
    days = json['days'].toString();
    date = json['date'];
    issandwichleave = json['issandwichleave'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    leaveCancelRemark = json['LeaveCancelRemark'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userLeave = json['userLeave'] != null
        ? new UserLeave.fromJson(json['userLeave'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userLeaveTransactionID'] = this.userLeaveTransactionID;
    data['ReferenceID'] = this.referenceID;
    data['LeaveTranId'] = this.leaveTranId;
    data['days'] = this.days;
    data['date'] = this.date;
    data['issandwichleave'] = this.issandwichleave;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['LeaveCancelRemark'] = this.leaveCancelRemark;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userLeave != null) {
      data['userLeave'] = this.userLeave!.toJson();
    }
    return data;
  }
}

class UserLeave {
  String? userMasterID;
  UserMaster? userMaster;

  UserLeave({this.userMasterID, this.userMaster});

  UserLeave.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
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
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;

  UserMaster(
      {this.displayName,
        this.userNumber,
        this.userMasterID,
        this.employeeJoiningDetails,
        this.employeeDesignations,
        this.employeeDepartments,
        this.employeeBranches});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    userMasterID = json['userMasterID'];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['userMasterID'] = this.userMasterID;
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
  String? applicableDate;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.applicableDate, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    applicableDate = json['applicableDate'];
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchID'] = this.branchID;
    data['applicableDate'] = this.applicableDate;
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
