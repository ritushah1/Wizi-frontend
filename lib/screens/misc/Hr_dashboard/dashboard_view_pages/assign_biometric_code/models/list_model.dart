class AssignBiometricListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AssignBiometricListModel({this.status, this.data, this.totalcount});

  AssignBiometricListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  String? joiningDate;
  int? employeeJoiningDetailId;
  int? userMasterID;
  String? biometricCode;
  String? biometricSerialNo;
  String? employeeCode;
  UserMaster? userMaster;

  Data(
      {this.joiningDate,
        this.employeeJoiningDetailId,
        this.userMasterID,
        this.biometricCode,
        this.biometricSerialNo,
        this.employeeCode,
        this.userMaster});

  Data.fromJson(Map<String, dynamic> json) {
    joiningDate = json['joiningDate'];
    employeeJoiningDetailId = json['employeeJoiningDetailId'];
    userMasterID = json['userMasterID'];
    biometricCode = json['biometricCode'];
    biometricSerialNo = json['biometricSerialNo'];
    employeeCode = json['employeeCode'];
    userMaster = json['userMaster'] != null
        ? UserMaster.fromJson(json['userMaster'])
        : null;
  }
}

class UserMaster {
  String? displayName;
  String? userNumber;
  int? userMasterID;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  CompanyMaster? companyMaster;

  UserMaster(
      {this.displayName,
        this.userNumber,
        this.userMasterID,
        this.employeeDesignations,
        this.employeeDepartments,
        this.employeeBranches,
        this.companyMaster});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    userMasterID = json['userMasterID'];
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
    companyMaster = json['companyMaster'] != null
        ? CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }
}

class EmployeeDesignations {
  int? designationID;
  String? applicableDate;
  Designation? designation;

  EmployeeDesignations(
      {this.designationID, this.applicableDate, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    applicableDate = json['applicableDate'];
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
  }
}

class Designation {
  String? designationName;

  Designation({this.designationName});

  Designation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }
}

class EmployeeDepartments {
  int? departmentID;
  Department? department;

  EmployeeDepartments({this.departmentID, this.department});

  EmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null
        ? Department.fromJson(json['department'])
        : null;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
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
        ? BranchMaster.fromJson(json['branchMaster'])
        : null;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyLogo;
  String? fileUploadType;

  CompanyMaster(
      {this.companyMasterID,
        this.companyName,
        this.companyLogo,
        this.fileUploadType});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyLogo = json['companyLogo'];
    fileUploadType = json['fileUploadType'];
  }
}
