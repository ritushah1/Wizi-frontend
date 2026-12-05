class ImmediateMyTeamModel {
  int? status;
  Data? data;
  int? childCount;

  ImmediateMyTeamModel({this.status, this.data, this.childCount});

  ImmediateMyTeamModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    childCount = json['childCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['childCount'] = this.childCount;
    return data;
  }
}

class Data {
  CurrentUser? currentUser;
  List<Child>? child;

  Data({this.currentUser, this.child});

  Data.fromJson(Map<String, dynamic> json) {
    currentUser = json['currentUser'] != null ? new CurrentUser.fromJson(json['currentUser']) : null;
    if (json['child'] != null) {
      child = <Child>[];
      json['child'].forEach((v) {
        child!.add(new Child.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.currentUser != null) {
      data['currentUser'] = this.currentUser!.toJson();
    }
    if (this.child != null) {
      data['child'] = this.child!.map((v) => v.toJson()).toList();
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
  List<AttendanceTransactions>? attendanceTransactions;
  List<EmployeeAttendancePolicies>? employeeAttendancePolicies;
  bool? isHoliday;
  bool? isWeekoff;
  String? weekoffName;
  String? holidayName;
  bool? isLeave;
  String? leaveNames;
  bool? isWorkFromHome;
  String? workFromHomeName;

  CurrentUser(
      {this.userMasterID,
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
      this.attendanceTransactions,
      this.employeeAttendancePolicies,
      this.isHoliday,
      this.isWeekoff,
      this.weekoffName,
      this.holidayName,
      this.isLeave,
      this.leaveNames,
      this.isWorkFromHome,
      this.workFromHomeName});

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
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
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
    if (json['attendanceTransactions'] != null) {
      attendanceTransactions = <AttendanceTransactions>[];
      json['attendanceTransactions'].forEach((v) {
        attendanceTransactions!.add(new AttendanceTransactions.fromJson(v));
      });
    }
    if (json['employeeAttendancePolicies'] != null) {
      employeeAttendancePolicies = <EmployeeAttendancePolicies>[];
      json['employeeAttendancePolicies'].forEach((v) {
        employeeAttendancePolicies!
            .add(new EmployeeAttendancePolicies.fromJson(v));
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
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
    if (this.attendanceTransactions != null) {
      data['attendanceTransactions'] = this.attendanceTransactions!.map((v) => v.toJson()).toList();
    }
    if (this.employeeAttendancePolicies != null) {
      data['employeeAttendancePolicies'] =
          this.employeeAttendancePolicies!.map((v) => v.toJson()).toList();
    }
    data['isHoliday'] = this.isHoliday;
    data['isWeekoff'] = this.isWeekoff;
    data['weekoffName'] = this.weekoffName;
    data['holidayName'] = this.holidayName;
    data['isLeave'] = this.isLeave;
    data['leaveNames'] = this.leaveNames;
    data['isWorkFromHome'] = this.isWorkFromHome;
    data['workFromHomeName'] = this.workFromHomeName;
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

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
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
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationID'] = this.designationID;
    data['applicableDate'] = this.applicableDate;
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
  String? applicableDate;
  Department? department;

  EmployeeDepartments({this.departmentID, this.applicableDate, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    applicableDate = json['applicableDate'];
    department = json['department'] != null ? new Department.fromJson(json['department']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentID'] = this.departmentID;
    data['applicableDate'] = this.applicableDate;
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
    branchMaster = json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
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

class AttendanceTransactions {
  String? inDatetime;
  String? outDateTime;
  dynamic fulldayhalfday;

  AttendanceTransactions({this.inDatetime, this.outDateTime, this.fulldayhalfday});

  AttendanceTransactions.fromJson(Map<String, dynamic> json) {
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    fulldayhalfday = json['fulldayhalfday'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['fulldayhalfday'] = this.fulldayhalfday;
    return data;
  }
}

class EmployeeAttendancePolicies {
  int? attendancePolicyID;
  AttendancePolicy? attendancePolicy;

  EmployeeAttendancePolicies({this.attendancePolicyID, this.attendancePolicy});

  EmployeeAttendancePolicies.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicy = json['attendancePolicy'] != null
        ? new AttendancePolicy.fromJson(json['attendancePolicy'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyID'] = this.attendancePolicyID;
    if (this.attendancePolicy != null) {
      data['attendancePolicy'] = this.attendancePolicy!.toJson();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['WHPHPriority'] = this.wHPHPriority;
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

  Child(
      {this.reportToID,
      this.userMasterID,
      this.employee,
      this.isHoliday,
      this.isWeekoff,
      this.weekoffName,
      this.holidayName,
      this.isLeave,
      this.leaveNames,
      this.isWorkFromHome,
      this.workFromHomeName});

  Child.fromJson(Map<String, dynamic> json) {
    reportToID = json['reportToID'];
    userMasterID = json['userMasterID'];
    employee = json['employee'] != null ? new Employee.fromJson(json['employee']) : null;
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reportToID'] = this.reportToID;
    data['userMasterID'] = this.userMasterID;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    data['isHoliday'] = this.isHoliday;
    data['isWeekoff'] = this.isWeekoff;
    data['weekoffName'] = this.weekoffName;
    data['holidayName'] = this.holidayName;
    data['isLeave'] = this.isLeave;
    data['leaveNames'] = this.leaveNames;
    data['isWorkFromHome'] = this.isWorkFromHome;
    data['workFromHomeName'] = this.workFromHomeName;
    return data;
  }
}

class Employee {
  String? displayName;
  String? userNumber;
  String? photo;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  CompanyMaster? companyMaster;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<AttendanceTransactions>? attendanceTransactions;

  Employee(
      {this.displayName,
      this.userNumber,
      this.employeeJoiningDetails,
      this.companyMaster,
      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeBranches,
      this.photo,
      this.attendanceTransactions});

  Employee.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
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
    if (json['attendanceTransactions'] != null) {
      attendanceTransactions = <AttendanceTransactions>[];
      json['attendanceTransactions'].forEach((v) {
        attendanceTransactions!.add(new AttendanceTransactions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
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
    if (this.attendanceTransactions != null) {
      data['attendanceTransactions'] = this.attendanceTransactions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}
