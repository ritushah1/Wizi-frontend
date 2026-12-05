class LeaveCancellationListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LeaveCancellationListModel({this.status, this.data, this.totalcount});

  LeaveCancellationListModel.fromJson(Map<String, dynamic> json) {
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
  dynamic issandwichleave;
  UserLeave? userLeave;
  HrLeaveType? hrLeaveType;

  Data(
      {this.userLeaveTransactionID,
        this.referenceID,
        this.leaveTranId,
        this.days,
        this.date,
        this.issandwichleave,
        this.userLeave,
        this.hrLeaveType});

  Data.fromJson(Map<String, dynamic> json) {
    userLeaveTransactionID = json['userLeaveTransactionID'];
    referenceID = json['ReferenceID'];
    leaveTranId = json['LeaveTranId'];
    days = json['days'];
    date = json['date'];
    issandwichleave = json['issandwichleave'];
    userLeave = json['userLeave'] != null
        ? new UserLeave.fromJson(json['userLeave'])
        : null;
    hrLeaveType = json['hrLeaveType'] != null
        ? new HrLeaveType.fromJson(json['hrLeaveType'])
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
    if (this.userLeave != null) {
      data['userLeave'] = this.userLeave!.toJson();
    }
    if (this.hrLeaveType != null) {
      data['hrLeaveType'] = this.hrLeaveType!.toJson();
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
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmpDesig>? empDesig;
  List<EmpDept>? empDept;
  List<EmpBranch>? empBranch;

  UserMaster(
      {this.displayName,
        this.userNumber,
        this.employeeJoiningDetails,
        this.empDesig,
        this.empDept,
        this.empBranch});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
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
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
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

class EmpDept {
  int? departmentID;
  Department? department;

  EmpDept({this.departmentID, this.department});

  EmpDept.fromJson(Map<String, dynamic> json) {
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

class EmpBranch {
  int? branchID;
  BranchMaster? branchMaster;

  EmpBranch({this.branchID, this.branchMaster});

  EmpBranch.fromJson(Map<String, dynamic> json) {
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
