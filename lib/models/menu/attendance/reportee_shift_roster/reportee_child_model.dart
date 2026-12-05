class ReporteeChildModel {
  int? status;
  Data? data;
  int? childCount;

  ReporteeChildModel({this.status, this.data, this.childCount});

  ReporteeChildModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    childCount = json['childCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['childCount'] = childCount;
    return data;
  }
}

class Data {
  CurrentUser? currentUser;
  List<Child>? child;

  Data({this.currentUser, this.child});

  Data.fromJson(Map<String, dynamic> json) {
    currentUser = json['currentUser'] != null ? CurrentUser.fromJson(json['currentUser']) : null;
    if (json['child'] != null) {
      child = <Child>[];
      json['child'].forEach((v) {
        child!.add(Child.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (currentUser != null) {
      data['currentUser'] = currentUser!.toJson();
    }
    if (child != null) {
      data['child'] = child!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CurrentUser {
  int? userMasterID;
  String? firstName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  CompanyMaster? companyMaster;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeAttendancePolicies>? employeeAttendancePolicies;
  bool? isHoliday;
  bool? isWeekoff;
  String? weekoffName;
  String? holidayName;
  bool? isLeave;
  String? leaveNames;
  bool? isWorkFromHome;
  String? workFromHomeName;

  CurrentUser({
    this.userMasterID,
    this.firstName,
    this.lastName,
    this.displayName,
    this.userNumber,
    this.photo,
    this.employeeJoiningDetails,
    this.companyMaster,
    this.employeeDesignations,
    this.employeeDepartments,
    this.employeeBranches,
    this.employeeAttendancePolicies,
    this.isHoliday,
    this.isWeekoff,
    this.weekoffName,
    this.holidayName,
    this.isLeave,
    this.leaveNames,
    this.isWorkFromHome,
    this.workFromHomeName,
  });

  CurrentUser.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeAttendancePolicies'] != null) {
      employeeAttendancePolicies = <EmployeeAttendancePolicies>[];
      json['employeeAttendancePolicies'].forEach((v) {
        employeeAttendancePolicies!.add(EmployeeAttendancePolicies.fromJson(v));
      });
    }
    isHoliday = json['isHoliday'];
    isWeekoff = json['isWeekoff'];
    weekoffName = json['weekoffName'];
    holidayName = json['holidayName'];
    isLeave = json['isLeave'];
    leaveNames = json['leaveNames'];
    isWorkFromHome = json['isWorkFromHome'];
    workFromHomeName = json['workFromHomeName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['firstName'] = firstName;
    data['lastName'] = lastName;
    data['displayName'] = displayName;
    data['userNumber'] = userNumber;
    data['photo'] = photo;
    if (employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (companyMaster != null) {
      data['companyMaster'] = companyMaster!.toJson();
    }
    if (employeeDesignations != null) {
      data['employeeDesignations'] = employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (employeeDepartments != null) {
      data['employeeDepartments'] = employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (employeeBranches != null) {
      data['employeeBranches'] = employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (employeeAttendancePolicies != null) {
      data['employeeAttendancePolicies'] = employeeAttendancePolicies!.map((v) => v.toJson()).toList();
    }
    data['isHoliday'] = isHoliday;
    data['isWeekoff'] = isWeekoff;
    data['weekoffName'] = weekoffName;
    data['holidayName'] = holidayName;
    data['isLeave'] = isLeave;
    data['leaveNames'] = leaveNames;
    data['isWorkFromHome'] = isWorkFromHome;
    data['workFromHomeName'] = workFromHomeName;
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeCode'] = employeeCode;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companyMasterID'] = companyMasterID;
    data['companyName'] = companyName;
    return data;
  }
}

class EmployeeDesignations {
  int? designationID;
  String? applicableDate;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.applicableDate, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    applicableDate = json['applicableDate'];
    designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationID'] = designationID;
    data['applicableDate'] = applicableDate;
    if (designation != null) {
      data['designation'] = designation!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationName'] = designationName;
    return data;
  }
}

class EmployeeDepartments {
  int? departmentID;
  String? applicableDate;
  Department? department;

  EmployeeDepartments({this.departmentID, this.applicableDate, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    applicableDate = json['applicableDate'];
    department = json['department'] != null ? Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentID'] = departmentID;
    data['applicableDate'] = applicableDate;
    if (department != null) {
      data['department'] = department!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentName'] = departmentName;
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
    branchMaster = json['branchMaster'] != null ? BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchID'] = branchID;
    data['applicableDate'] = applicableDate;
    if (branchMaster != null) {
      data['branchMaster'] = branchMaster!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchName'] = branchName;
    return data;
  }
}

class EmployeeAttendancePolicies {
  int? attendancePolicyID;
  AttendancePolicy? attendancePolicy;

  EmployeeAttendancePolicies({this.attendancePolicyID, this.attendancePolicy});

  EmployeeAttendancePolicies.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicy = json['attendancePolicy'] != null ? AttendancePolicy.fromJson(json['attendancePolicy']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['attendancePolicyID'] = attendancePolicyID;
    if (attendancePolicy != null) {
      data['attendancePolicy'] = attendancePolicy!.toJson();
    }
    return data;
  }
}

class AttendancePolicy {
  String? wHPHPriority;

  AttendancePolicy({this.wHPHPriority});

  AttendancePolicy.fromJson(Map<String, dynamic> json) {
    wHPHPriority = json['WHPHPriority'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['WHPHPriority'] = wHPHPriority;
    return data;
  }
}

class Child {
  int? reportToID;
  int? userMasterID;
  Employee? employee;
  bool? isHoliday;
  bool? isWeekoff;
  String? weekoffName;
  String? holidayName;
  bool? isLeave;
  String? leaveNames;
  bool? isWorkFromHome;
  String? workFromHomeName;
  bool isSelected = false; // For UI selection state

  Child({
    this.reportToID,
    this.userMasterID,
    this.employee,
    this.isHoliday,
    this.isWeekoff,
    this.weekoffName,
    this.holidayName,
    this.isLeave,
    this.leaveNames,
    this.isWorkFromHome,
    this.workFromHomeName,
  });

  Child.fromJson(Map<String, dynamic> json) {
    reportToID = json['reportToID'];
    userMasterID = json['userMasterID'];
    employee = json['employee'] != null ? Employee.fromJson(json['employee']) : null;
    isHoliday = json['isHoliday'];
    isWeekoff = json['isWeekoff'];
    weekoffName = json['weekoffName'];
    holidayName = json['holidayName'];
    isLeave = json['isLeave'];
    leaveNames = json['leaveNames'];
    isWorkFromHome = json['isWorkFromHome'];
    workFromHomeName = json['workFromHomeName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['reportToID'] = reportToID;
    data['userMasterID'] = userMasterID;
    if (employee != null) {
      data['employee'] = employee!.toJson();
    }
    data['isHoliday'] = isHoliday;
    data['isWeekoff'] = isWeekoff;
    data['weekoffName'] = weekoffName;
    data['holidayName'] = holidayName;
    data['isLeave'] = isLeave;
    data['leaveNames'] = leaveNames;
    data['isWorkFromHome'] = isWorkFromHome;
    data['workFromHomeName'] = workFromHomeName;
    return data;
  }
}

class Employee {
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
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  CompanyMaster? companyMaster;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeAttendancePolicies>? employeeAttendancePolicies;

  Employee({
    this.userMasterID,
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
    this.employeeJoiningDetails,
    this.companyMaster,
    this.employeeDesignations,
    this.employeeDepartments,
    this.employeeBranches,
    this.employeeAttendancePolicies,
  });

  Employee.fromJson(Map<String, dynamic> json) {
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
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(EmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeAttendancePolicies'] != null) {
      employeeAttendancePolicies = <EmployeeAttendancePolicies>[];
      json['employeeAttendancePolicies'].forEach((v) {
        employeeAttendancePolicies!.add(EmployeeAttendancePolicies.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['firstName'] = firstName;
    data['middleName'] = middleName;
    data['lastName'] = lastName;
    data['displayName'] = displayName;
    data['companyMasterId'] = companyMasterId;
    data['email'] = email;
    data['userNumber'] = userNumber;
    data['photo'] = photo;
    data['firebaseToken'] = firebaseToken;
    data['deviceType'] = deviceType;
    if (employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (companyMaster != null) {
      data['companyMaster'] = companyMaster!.toJson();
    }
    if (employeeDesignations != null) {
      data['employeeDesignations'] = employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (employeeDepartments != null) {
      data['employeeDepartments'] = employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (employeeBranches != null) {
      data['employeeBranches'] = employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (employeeAttendancePolicies != null) {
      data['employeeAttendancePolicies'] = employeeAttendancePolicies!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
