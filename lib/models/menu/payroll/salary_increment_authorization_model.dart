class SalaryIncrementAuthorizationModel {
  int? status;
  List<SalaryIncrementAuthData>? data;
  int? totalcount;

  SalaryIncrementAuthorizationModel({
    this.status,
    this.data,
    this.totalcount,
  });

  SalaryIncrementAuthorizationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <SalaryIncrementAuthData>[];
      json['data'].forEach((v) {
        data!.add(SalaryIncrementAuthData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class SalaryIncrementAuthData {
  int? salaryIncrementRequestAuthorizationID;
  String? salaryIncrementRequestID;
  String? userMasterID;
  dynamic remarks;
  int? authStatus;
  int? status;
  String? createBy;
  dynamic updateBy;
  dynamic createByIp;
  dynamic updateByIp;
  dynamic deleteBy;
  dynamic deleteByIp;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  SalaryIncreReqAuthDetails? salaryIncreReqAuth;

  SalaryIncrementAuthData({
    this.salaryIncrementRequestAuthorizationID,
    this.salaryIncrementRequestID,
    this.userMasterID,
    this.remarks,
    this.authStatus,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.deleteBy,
    this.deleteByIp,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.salaryIncreReqAuth,
  });

  SalaryIncrementAuthData.fromJson(Map<String, dynamic> json) {
    salaryIncrementRequestAuthorizationID =
        json['salaryIncrementRequestAuthorizationID'];
    salaryIncrementRequestID = json['salaryIncrementRequestID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    remarks = json['remarks'];
    authStatus = json['authStatus'];
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    deleteBy = json['deleteBy'];
    deleteByIp = json['deleteByIp'];
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    deletedAt = json['deletedAt'];
    salaryIncreReqAuth = json['salaryIncreReqAuth'] != null
        ? SalaryIncreReqAuthDetails.fromJson(json['salaryIncreReqAuth'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['salaryIncrementRequestAuthorizationID'] =
        salaryIncrementRequestAuthorizationID;
    data['salaryIncrementRequestID'] = salaryIncrementRequestID;
    data['userMasterID'] = userMasterID;
    data['remarks'] = remarks;
    data['authStatus'] = authStatus;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['deleteBy'] = deleteBy;
    data['deleteByIp'] = deleteByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    if (salaryIncreReqAuth != null) {
      data['salaryIncreReqAuth'] = salaryIncreReqAuth!.toJson();
    }
    return data;
  }
}

class SalaryIncreReqAuthDetails {
  String? salaryIncrementRequestID;
  String? userMasterID;
  int? salaryFromYYYYMM;
  int? status;
  dynamic stateid;
  int? amountIn;
  String? skillCategory;
  dynamic corporationId;
  dynamic minWagesMasterId;
  String? payrollFrequency;
  dynamic startDate;
  dynamic endDate;
  String? createBy;
  dynamic updateBy;
  dynamic deleteBy;
  dynamic createByIp;
  dynamic updateByIp;
  dynamic deleteByIp;
  int? authorizationStatus;
  dynamic authorizedBy;
  dynamic authorizedAt;
  bool? isAuthorizedBy;
  dynamic authorizerRemark;
  int? authCriteriaID;
  dynamic structureDeleteBy;
  dynamic structureDeletedAt;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  UserMaster? userMaster;
  CreateByUser? createByUser;
  List<SalaryIncreReqAuthorizer>? salaryIncreReqAuth;

  SalaryIncreReqAuthDetails({
    this.salaryIncrementRequestID,
    this.userMasterID,
    this.salaryFromYYYYMM,
    this.status,
    this.stateid,
    this.amountIn,
    this.skillCategory,
    this.corporationId,
    this.minWagesMasterId,
    this.payrollFrequency,
    this.startDate,
    this.endDate,
    this.createBy,
    this.updateBy,
    this.deleteBy,
    this.createByIp,
    this.updateByIp,
    this.deleteByIp,
    this.authorizationStatus,
    this.authorizedBy,
    this.authorizedAt,
    this.isAuthorizedBy,
    this.authorizerRemark,
    this.authCriteriaID,
    this.structureDeleteBy,
    this.structureDeletedAt,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.userMaster,
    this.createByUser,
    this.salaryIncreReqAuth,
  });

  SalaryIncreReqAuthDetails.fromJson(Map<String, dynamic> json) {
    salaryIncrementRequestID = json['salaryIncrementRequestID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    salaryFromYYYYMM = json['salaryFromYYYYMM'];
    status = json['status'];
    stateid = json['stateid'];
    amountIn = json['AmountIn'] ?? json['amountIn'];
    skillCategory = json['skillCategory']?.toString();
    corporationId = json['corporationId'];
    minWagesMasterId = json['minWagesMasterId'];
    payrollFrequency = json['payrollFrequency']?.toString();
    startDate = json['startDate'];
    endDate = json['endDate'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy'];
    deleteBy = json['deleteBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    deleteByIp = json['deleteByIp'];
    authorizationStatus = json['authorizationStatus'];
    authorizedBy = json['authorizedBy'];
    authorizedAt = json['authorizedAt'];
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark'];
    authCriteriaID = json['authCriteriaID'];
    structureDeleteBy = json['structureDeleteBy'];
    structureDeletedAt = json['structureDeletedAt'];
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    deletedAt = json['deletedAt'];
    userMaster = json['userMaster'] != null
        ? UserMaster.fromJson(json['userMaster'])
        : null;
    createByUser = json['createByUser'] != null
        ? CreateByUser.fromJson(json['createByUser'])
        : null;
    if (json['salaryIncreReqAuth'] != null) {
      salaryIncreReqAuth = <SalaryIncreReqAuthorizer>[];
      json['salaryIncreReqAuth'].forEach((v) {
        salaryIncreReqAuth!.add(SalaryIncreReqAuthorizer.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['salaryIncrementRequestID'] = salaryIncrementRequestID;
    data['userMasterID'] = userMasterID;
    data['salaryFromYYYYMM'] = salaryFromYYYYMM;
    data['status'] = status;
    data['stateid'] = stateid;
    data['AmountIn'] = amountIn;
    data['skillCategory'] = skillCategory;
    data['corporationId'] = corporationId;
    data['minWagesMasterId'] = minWagesMasterId;
    data['payrollFrequency'] = payrollFrequency;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['deleteBy'] = deleteBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['deleteByIp'] = deleteByIp;
    data['authorizationStatus'] = authorizationStatus;
    data['authorizedBy'] = authorizedBy;
    data['authorizedAt'] = authorizedAt;
    data['isAuthorizedBy'] = isAuthorizedBy;
    data['authorizerRemark'] = authorizerRemark;
    data['authCriteriaID'] = authCriteriaID;
    data['structureDeleteBy'] = structureDeleteBy;
    data['structureDeletedAt'] = structureDeletedAt;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    if (userMaster != null) {
      data['userMaster'] = userMaster!.toJson();
    }
    if (createByUser != null) {
      data['createByUser'] = createByUser!.toJson();
    }
    if (salaryIncreReqAuth != null) {
      data['salaryIncreReqAuth'] =
          salaryIncreReqAuth!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  CompanyMaster? companyMaster;
  List<EmployeeDesignations>? employeeDesignations;
  List<AuthorizationDetails>? authorizationDetails;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmployeeDivisions>? employeeDivisions;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;

  UserMaster({
    this.userMasterID,
    this.displayName,
    this.userNumber,
    this.companyMaster,
    this.employeeDesignations,
    this.authorizationDetails,
    this.employeeBranches,
    this.employeeDepartments,
    this.employeeWorkingAreas,
    this.employeeDivisions,
    this.employeeJoiningDetails,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber']?.toString();
    companyMaster = json['companyMaster'] != null
        ? CompanyMaster.fromJson(json['companyMaster'])
        : null;
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <EmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(EmployeeDesignations.fromJson(v));
      });
    }
    if (json['authorizationDetails'] != null) {
      authorizationDetails = <AuthorizationDetails>[];
      json['authorizationDetails'].forEach((v) {
        authorizationDetails!.add(AuthorizationDetails.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <EmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(EmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(EmployeeDivisions.fromJson(v));
      });
    }
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['displayName'] = displayName;
    data['userNumber'] = userNumber;
    if (companyMaster != null) {
      data['companyMaster'] = companyMaster!.toJson();
    }
    if (employeeDesignations != null) {
      data['employeeDesignations'] =
          employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (authorizationDetails != null) {
      data['authorizationDetails'] =
          authorizationDetails!.map((v) => v.toJson()).toList();
    }
    if (employeeBranches != null) {
      data['employeeBranches'] =
          employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (employeeDepartments != null) {
      data['employeeDepartments'] =
          employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (employeeDivisions != null) {
      data['employeeDivisions'] =
          employeeDivisions!.map((v) => v.toJson()).toList();
    }
    if (employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companyName'] = companyName;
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
        ? Designation.fromJson(json['designation'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationID'] = designationID;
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

class AuthorizationDetails {
  String? authorizationCriteriaID;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;

  AuthorizationDetails({
    this.authorizationCriteriaID,
    this.authorizationCriteriaMaster,
  });

  AuthorizationDetails.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID']?.toString();
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? AuthorizationCriteriaMaster.fromJson(
            json['AuthorizationCriteriaMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AuthorizationCriteriaID'] = authorizationCriteriaID;
    if (authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] =
          authorizationCriteriaMaster!.toJson();
    }
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['AuthorizationCriteria'] = authorizationCriteria;
    return data;
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null
        ? BranchMaster.fromJson(json['branchMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchID'] = branchID;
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

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentID'] = departmentID;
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

class EmployeeWorkingAreas {
  int? workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmployeeWorkingAreas({this.workingAreaId, this.startDate, this.workingArea});

  EmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate']?.toString();
    workingArea = json['workingArea'] != null
        ? WorkingArea.fromJson(json['workingArea'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workingAreaId'] = workingAreaId;
    data['startDate'] = startDate;
    if (workingArea != null) {
      data['workingArea'] = workingArea!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workingAreaName'] = workingAreaName;
    return data;
  }
}

class EmployeeDivisions {
  int? divisionId;
  String? startDate;
  Division? division;

  EmployeeDivisions({this.divisionId, this.startDate, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate']?.toString();
    division =
        json['division'] != null ? Division.fromJson(json['division']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['divisionId'] = divisionId;
    data['startDate'] = startDate;
    if (division != null) {
      data['division'] = division!.toJson();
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
    final Map<String, dynamic> data = <String, dynamic>{};
    data['divisionName'] = divisionName;
    return data;
  }
}

class EmployeeJoiningDetails {
  String? employeeCode;

  EmployeeJoiningDetails({this.employeeCode});

  EmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeCode'] = employeeCode;
    return data;
  }
}

class CreateByUser {
  String? displayName;

  CreateByUser({this.displayName});

  CreateByUser.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayName'] = displayName;
    return data;
  }
}

class SalaryIncreReqAuthorizer {
  int? salaryIncrementRequestAuthorizationID;
  String? salaryIncrementRequestID;
  String? userMasterID;
  dynamic remarks;
  int? authStatus;
  int? status;
  String? createBy;
  dynamic updateBy;
  dynamic createByIp;
  dynamic updateByIp;
  dynamic deleteBy;
  dynamic deleteByIp;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  CreateByUser? employee;

  SalaryIncreReqAuthorizer({
    this.salaryIncrementRequestAuthorizationID,
    this.salaryIncrementRequestID,
    this.userMasterID,
    this.remarks,
    this.authStatus,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.deleteBy,
    this.deleteByIp,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.employee,
  });

  SalaryIncreReqAuthorizer.fromJson(Map<String, dynamic> json) {
    salaryIncrementRequestAuthorizationID =
        json['salaryIncrementRequestAuthorizationID'];
    salaryIncrementRequestID = json['salaryIncrementRequestID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    remarks = json['remarks'];
    authStatus = json['authStatus'];
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    deleteBy = json['deleteBy'];
    deleteByIp = json['deleteByIp'];
    createdAt = json['createdAt']?.toString();
    updatedAt = json['updatedAt']?.toString();
    deletedAt = json['deletedAt'];
    employee = json['employee'] != null
        ? CreateByUser.fromJson(json['employee'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['salaryIncrementRequestAuthorizationID'] =
        salaryIncrementRequestAuthorizationID;
    data['salaryIncrementRequestID'] = salaryIncrementRequestID;
    data['userMasterID'] = userMasterID;
    data['remarks'] = remarks;
    data['authStatus'] = authStatus;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['deleteBy'] = deleteBy;
    data['deleteByIp'] = deleteByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['deletedAt'] = deletedAt;
    if (employee != null) {
      data['employee'] = employee!.toJson();
    }
    return data;
  }
}
