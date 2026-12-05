class EmployeeListModel {
  int? status;
  List<Data>? data;
  String message = 'Something went wrong, Please Try Again';
  int? totalcount;

  EmployeeListModel({this.status, this.data, this.totalcount});

  EmployeeListModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? number;
  String? photo;
  String? userName;
  int? status;
  CompanyMaster? companyMaster;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<AttendanceTransactions>? attendanceTransactions;

  Data(
      {this.userMasterID,
      this.displayName,
      this.userName,
      this.userNumber,
      this.number,
      this.photo,
      this.status,
      this.companyMaster,
      this.employeeJoiningDetails,
      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeBranches,
      this.attendanceTransactions});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userName = json['userName'];
    userNumber = json['userNumber'];
    number = json['Number'];
    photo = json['photo'];
    status = json['status'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(new EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      if (json['employeeJoiningDetails'].isEmpty) {
        employeeDesignations!.add(EmployeeDesignations());
      } else {
        json['employeeDesignations'].forEach((v) {
          employeeDesignations!.add(new EmployeeDesignations.fromJson(v));
        });
      }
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
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['status'] = this.status;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] = this.employeeJoiningDetails!.map((v) => v.toJson()).toList();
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

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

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

class EmployeeJoiningDetails {
  int? employeeJoiningDetailId;
  int? userMasterID;
  dynamic employeeCode;
  String? dob;
  dynamic employment;

  String? joiningDate;

  EmployeeJoiningDetails({
    this.employeeJoiningDetailId,
    this.employeeCode,
    this.userMasterID,
    this.dob,
    this.employment,
    this.joiningDate,
  });

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeJoiningDetailId = json['employeeJoiningDetailId'];
    userMasterID = json['userMasterID'];
    employeeCode = json['employeeCode'];
    dob = json['dob'];
    employment = json['employment'];

    joiningDate = json['joiningDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeJoiningDetailId'] = this.employeeJoiningDetailId;
    data['userMasterID'] = this.userMasterID;
    data['employeeCode'] = this.employeeCode;
    data['employment'] = this.employment;

    data['dob'] = this.dob;
    data['joiningDate'] = this.joiningDate;
    return data;
  }
}

class CreatedBy {
  String? displayName;

  CreatedBy({this.displayName});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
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

class AttendanceTransactions {
  String? attendanceDate;
  String? inDatetime;
  String? outDateTime;
  dynamic fulldayhalfday;

  AttendanceTransactions({this.attendanceDate, this.inDatetime, this.outDateTime, this.fulldayhalfday});

  AttendanceTransactions.fromJson(Map<String, dynamic> json) {
    attendanceDate = json['AttendanceDate'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    fulldayhalfday = json['fulldayhalfday'].toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AttendanceDate'] = this.attendanceDate;
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['fulldayhalfday'] = this.fulldayhalfday;
    return data;
  }
}
