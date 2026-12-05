class EwaListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EwaListModel({this.status, this.data, this.totalcount});

  EwaListModel.fromJson(Map<String, dynamic> json) {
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
  String? displayName;
  List<String>? userFaces;
  List<String>? facePhotoArray;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<Attendancelogs>? attendancelogs;
  List<EmployeeAttendancePolicies>? employeeAttendancePolicies;

  Data({
    this.userMasterID,
    this.displayName,
    this.userFaces,
    this.facePhotoArray,
    this.employeeJoiningDetails,
    this.employeeDesignations,
    this.employeeDepartments,
    this.employeeBranches,
    this.attendancelogs,
    this.employeeAttendancePolicies,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userFaces = json['userFaces'] == null ? [] : json['userFaces']?.cast<String>();
    facePhotoArray = json['facePhotoArray'] == null ? null : json['facePhotoArray']?.cast<String>();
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
    if (json['attendancelogs'] != null) {
      attendancelogs = <Attendancelogs>[];
      json['attendancelogs'].forEach((v) {
        attendancelogs!.add(new Attendancelogs.fromJson(v));
      });
    }
    if (json['employeeAttendancePolicies'] != null) {
      employeeAttendancePolicies = <EmployeeAttendancePolicies>[];
      json['employeeAttendancePolicies'].forEach((v) {
        employeeAttendancePolicies!.add(new EmployeeAttendancePolicies.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userFaces'] = this.userFaces;
    data['facePhotoArray'] = this.facePhotoArray;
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
    if (this.attendancelogs != null) {
      data['attendancelogs'] = this.attendancelogs!.map((v) => v.toJson()).toList();
    }
    if (this.employeeAttendancePolicies != null) {
      data['employeeAttendancePolicies'] = this.employeeAttendancePolicies!.map((v) => v.toJson()).toList();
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

class Attendancelogs {
  String? logDateTime;
  String? direction;

  Attendancelogs({
    this.logDateTime,
    this.direction,
  });

  Attendancelogs.fromJson(Map<String, dynamic> json) {
    logDateTime = json['logDateTime'];
    direction = json['direction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    return data;
  }
}

class EmployeeAttendancePolicies {
  AttendancePolicy? attendancePolicy;

  EmployeeAttendancePolicies({this.attendancePolicy});

  EmployeeAttendancePolicies.fromJson(Map<String, dynamic> json) {
    attendancePolicy =
        json['attendancePolicy'] != null ? new AttendancePolicy.fromJson(json['attendancePolicy']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.attendancePolicy != null) {
      data['attendancePolicy'] = this.attendancePolicy!.toJson();
    }
    return data;
  }
}

class AttendancePolicy {
  int? selfieAttendance;
  String? singleMultiplePunchInPunchOut;
  int? selfieWithFaceDetection;

  AttendancePolicy({
    this.selfieAttendance,
    this.singleMultiplePunchInPunchOut,
    this.selfieWithFaceDetection,
  });

  AttendancePolicy.fromJson(Map<String, dynamic> json) {
    selfieAttendance = json['selfieAttendance'];
    singleMultiplePunchInPunchOut = json['singleMultiplePunchInPunchOut'];
    selfieWithFaceDetection = json['selfieWithFaceDetection'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['selfieAttendance'] = this.selfieAttendance;
    data['singleMultiplePunchInPunchOut'] = this.singleMultiplePunchInPunchOut;
    data['selfieWithFaceDetection'] = this.selfieWithFaceDetection;
    return data;
  }
}
