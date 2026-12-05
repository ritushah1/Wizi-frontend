class PunchStatsHrModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  PunchStatsHrModel({this.status, this.data, this.totalcount});

  PunchStatsHrModel.fromJson(Map<String, dynamic> json) {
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
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;
  List<EmpDesig>? empDesig;
  List<EmpDept>? empDept;
  List<EmpBranch>? empBranch;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<AttendanceTransactions>? attendanceTransactions;

  Data(
      {this.userMasterID,
        this.firstName,
        this.middleName,
        this.lastName,
        this.displayName,
        this.companyMasterId,
        this.email,
        this.userNumber,
        this.photo,
        this.firebaseToken,
        this.deviceType,
        this.empDesig,
        this.empDept,
        this.empBranch,
        this.employeeDivisions,
        this.employeeWorkingAreas,
        this.employeeJoiningDetails,
        this.attendanceTransactions});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firebaseToken = json['firebaseToken'];
    deviceType = json['deviceType'];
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
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['attendanceTransactions'] != null) {
      attendanceTransactions = <AttendanceTransactions>[];
      json['attendanceTransactions'].forEach((v) {
        attendanceTransactions!.add(new AttendanceTransactions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['firebaseToken'] = this.firebaseToken;
    data['deviceType'] = this.deviceType;
    if (this.empDesig != null) {
      data['emp_desig'] = this.empDesig!.map((v) => v.toJson()).toList();
    }
    if (this.empDept != null) {
      data['emp_dept'] = this.empDept!.map((v) => v.toJson()).toList();
    }
    if (this.empBranch != null) {
      data['emp_branch'] = this.empBranch!.map((v) => v.toJson()).toList();
    }
    if (this.employeeDivisions != null) {
      data['employeeDivisions'] =
          this.employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          this.employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.attendanceTransactions != null) {
      data['attendanceTransactions'] =
          this.attendanceTransactions!.map((v) => v.toJson()).toList();
    }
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

class AttendanceTransactions {
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  String? attendanceTransID;

  AttendanceTransactions(
      {this.inDatetime,
        this.outDateTime,
        this.attendanceDate,
        this.attendanceTransID});

  AttendanceTransactions.fromJson(Map<String, dynamic> json) {
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    attendanceTransID = json['AttendanceTransID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['AttendanceDate'] = this.attendanceDate;
    data['AttendanceTransID'] = this.attendanceTransID;
    return data;
  }
}
