class ResignationRequestModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ResignationRequestModel({this.status, this.data, this.totalcount});

  ResignationRequestModel.fromJson(Map<String, dynamic> json) {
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
  String? referenceID;
  String? userMasterID;
  int? status;
  int? authstatus;
  dynamic remarks;
  String? createBy;
  dynamic updateBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  Resignation? resignation;

  Data(
      {this.authorizationRequestId,
      this.referenceID,
      this.userMasterID,
      this.status,
      this.authstatus,
      this.remarks,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.resignation});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    referenceID = json['ReferenceID'];
    userMasterID = json['userMasterID'];
    status = json['status'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    resignation = json['resignation'] != null ? new Resignation.fromJson(json['resignation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['ReferenceID'] = this.referenceID;
    data['userMasterID'] = this.userMasterID;
    data['status'] = this.status;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.resignation != null) {
      data['resignation'] = this.resignation!.toJson();
    }
    return data;
  }
}

class UserMaster {
  String? displayName;

  UserMaster({this.displayName});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}

class Resignation {
  int? resignationID;
  int? userMasterID;
  String? employeeComment;
  String? appliedDate;
  String? lastworkingdate;
  String? preferredLWDate;
  String? relievingDate;
  String? attachment;
  int? noticeperiod;
  int? authorizationstatus;
  int? status;
  String? createBy;
  dynamic updateBy;
  dynamic createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;
  String? resigantionReasonID;
  ResigantionReason? resigantionReason;
  Employee? employee;

  Resignation(
      {this.resignationID,
      this.userMasterID,
      this.employeeComment,
      this.appliedDate,
      this.lastworkingdate,
      this.preferredLWDate,
      this.relievingDate,
      this.attachment,
      this.noticeperiod,
      this.authorizationstatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.resigantionReasonID,
      this.resigantionReason,
      this.employee});

  Resignation.fromJson(Map<String, dynamic> json) {
    resignationID = json['resignationID'];
    userMasterID = json['userMasterID'];
    employeeComment = json['employeeComment'];
    appliedDate = json['appliedDate'];
    lastworkingdate = json['lastworkingdate'];
    preferredLWDate = json['preferredLWDate'];
    relievingDate = json['relievingDate'];
    attachment = json['attachment'];
    noticeperiod = json['noticeperiod'];
    authorizationstatus = json['authorizationstatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    resigantionReasonID = json['resigantionReasonID'];
    resigantionReason =
        json['resigantionReason'] != null ? new ResigantionReason.fromJson(json['resigantionReason']) : null;
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignationID'] = this.resignationID;
    data['userMasterID'] = this.userMasterID;
    data['employeeComment'] = this.employeeComment;
    data['appliedDate'] = this.appliedDate;
    data['lastworkingdate'] = this.lastworkingdate;
    data['preferredLWDate'] = this.preferredLWDate;
    data['relievingDate'] = this.relievingDate;
    data['attachment'] = this.attachment;
    data['noticeperiod'] = this.noticeperiod;
    data['authorizationstatus'] = this.authorizationstatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['resigantionReasonID'] = this.resigantionReasonID;
    if (this.resigantionReason != null) {
      data['resigantionReason'] = this.resigantionReason!.toJson();
    }
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    return data;
  }
}

class ResigantionReason {
  String? resigantionReasonID;
  String? reason;

  ResigantionReason({this.resigantionReasonID, this.reason});

  ResigantionReason.fromJson(Map<String, dynamic> json) {
    resigantionReasonID = json['resigantionReasonID'];
    reason = json['reason'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resigantionReasonID'] = this.resigantionReasonID;
    data['reason'] = this.reason;
    return data;
  }
}

class Employee {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmpDesig>? empDesig;
  List<EmpDept>? empDept;
  List<EmpBranch>? empBranch;

  Employee(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.photo,
      this.companyMasterId,
      this.employeeJoiningDetails,
      this.empDesig,
      this.empDept,
      this.empBranch});

  Employee.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['emp_desig'] != null) {
      empDesig = <EmpDesig>[];
      json['emp_desig'].forEach((v) {
        empDesig!.add(new EmpDesig.fromJson(v));
      });
    }
    if (json['emp_dept'] != null) {
      empDept = <EmpDept>[];
      json['emp_dept'].forEach((v) {
        empDept!.add(new EmpDept.fromJson(v));
      });
    }
    if (json['emp_branch'] != null) {
      empBranch = <EmpBranch>[];
      json['emp_branch'].forEach((v) {
        empBranch!.add(new EmpBranch.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['companyMasterId'] = this.companyMasterId;

    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.empDesig != null) {
      data['emp_desig'] = this.empDesig!.map((v) => v.toJson()).toList();
    }
    if (this.empDept != null) {
      data['emp_dept'] = this.empDept!.map((v) => v.toJson()).toList();
    }
    if (this.empBranch != null) {
      data['emp_branch'] = this.empBranch!.map((v) => v.toJson()).toList();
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

class EmpDesig {
  int? designationID;
  Designation? designation;

  EmpDesig({this.designationID, this.designation});

  EmpDesig.fromJson(Map<String, dynamic> json) {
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

class EmpDept {
  int? departmentID;
  Department? department;

  EmpDept({this.departmentID, this.department});

  EmpDept.fromJson(Map<String, dynamic> json) {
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

class EmpBranch {
  int? branchID;
  BranchMaster? branchMaster;

  EmpBranch({this.branchID, this.branchMaster});

  EmpBranch.fromJson(Map<String, dynamic> json) {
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
