class AdvancePaymentModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AdvancePaymentModel({this.status, this.data, this.totalcount});

  AdvancePaymentModel.fromJson(Map<String, dynamic> json) {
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
  String? advancePaymentID;
  String? userMasterID;
  String? companyMasterID;
  String? description;
  dynamic amount;
  String? advanceDate;
  int? paymentYearMonth;
  String? paymentmode;
  String? referenceNO;
  String? referenceDate;
  dynamic tablereferenceID;
  dynamic tableName;
  int? status;
  String? createBy;
  String? createByIp;
  String? updateBy;
  String? updateByIp;
  int? advanceStatus;
  String? rejectionRemark;
  int? viewstatus;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  Data(
      {this.advancePaymentID,
      this.userMasterID,
      this.companyMasterID,
      this.description,
      this.amount,
      this.advanceDate,
      this.paymentYearMonth,
      this.paymentmode,
      this.referenceNO,
      this.referenceDate,
      this.tablereferenceID,
      this.tableName,
      this.status,
      this.createBy,
      this.createByIp,
      this.updateBy,
      this.updateByIp,
      this.advanceStatus,
      this.rejectionRemark,
      this.viewstatus,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.createdByUserDetails,
      this.updatedByUserDetails});

  Data.fromJson(Map<String, dynamic> json) {
    advancePaymentID = json['advancePaymentID'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    description = json['description'];
    amount = json['amount'];
    advanceDate = json['advanceDate'];
    paymentYearMonth = json['paymentYearMonth'];
    paymentmode = json['paymentmode'];
    referenceNO = json['referenceNO'];
    referenceDate = json['referenceDate'];
    tablereferenceID = json['tablereferenceID'];
    advanceStatus = json['AdvanceStatus'];
    rejectionRemark = json['RejectionRemark'];
    viewstatus = json['viewstatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? UserMaster.fromJson(json['userMaster']) : null;
    createdByUserDetails =
        json['createdByUserDetails'] != null ? CreatedByUserDetails.fromJson(json['createdByUserDetails']) : null;
    updatedByUserDetails =
        json['updatedByUserDetails'] != null ? CreatedByUserDetails.fromJson(json['updatedByUserDetails']) : null;
  }
}

class UserMaster {
  int? userMasterID;
  String? companyMasterId;
  String? displayName;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  CompanyMaster? companyMaster;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;

  UserMaster(
      {this.userMasterID,
      this.companyMasterId,
      this.displayName,
      this.employeeBranches,
      this.employeeDesignations,
      this.employeeDepartments,
      this.employeeDivisions,
      this.employeeWorkingAreas,
      this.companyMaster,
      this.employeeJoiningDetails});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    companyMasterId = json['companyMasterId'];
    displayName = json['displayName'];
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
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
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(EmployeeWorkingAreas.fromJson(v));
      });
    }
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? BranchMaster.fromJson(json['branchMaster']) : null;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }
}

class EmployeeDesignations {
  int? designationID;
  Designation? designation;

  EmployeeDesignations({this.designationID, this.designation});

  EmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null ? Designation.fromJson(json['designation']) : null;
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
    department = json['department'] != null ? Department.fromJson(json['department']) : null;
  }
}

class Department {
  String? departmentName;

  Department({this.departmentName});

  Department.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }
}

class EmployeeDivisions {
  int? divisionId;
  String? startDate;
  Division? division;

  EmployeeDivisions({this.divisionId, this.startDate, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate'];
    division = json['division'] != null ? Division.fromJson(json['division']) : null;
  }
}

class Division {
  String? divisionName;

  Division({this.divisionName});

  Division.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName'];
  }
}

class EmployeeWorkingAreas {
  int? workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmployeeWorkingAreas({this.workingAreaId, this.startDate, this.workingArea});

  EmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate'];
    workingArea = json['workingArea'] != null ? WorkingArea.fromJson(json['workingArea']) : null;
  }
}

class WorkingArea {
  String? workingAreaName;

  WorkingArea({this.workingAreaName});

  WorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName'];
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;

  CreatedByUserDetails({this.userMasterID, this.displayName, this.companyMasterId});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
  }
}
