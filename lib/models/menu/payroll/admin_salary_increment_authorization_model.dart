class AdminSalaryIncrementAuthorizationModel {
  int? status;
  List<AdminSalaryIncrementAuthData>? data;
  int? totalcount;

  AdminSalaryIncrementAuthorizationModel({
    this.status,
    this.data,
    this.totalcount,
  });

  AdminSalaryIncrementAuthorizationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <AdminSalaryIncrementAuthData>[];
      json['data'].forEach((v) {
        data!.add(AdminSalaryIncrementAuthData.fromJson(v));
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

class AdminSalaryIncrementAuthData {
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
  AdminUserMaster? userMaster;
  AdminCreateByUser? createByUser;
  List<AdminSalaryIncreReqAuth>? salaryIncreReqAuth;

  AdminSalaryIncrementAuthData({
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

  AdminSalaryIncrementAuthData.fromJson(Map<String, dynamic> json) {
    salaryIncrementRequestID = json['salaryIncrementRequestID']?.toString();
    userMasterID = json['userMasterID']?.toString();
    salaryFromYYYYMM = json['salaryFromYYYYMM'];
    status = json['status'];
    stateid = json['stateid'];
    amountIn = json['AmountIn'] ?? json['amountIn'];
    skillCategory = json['skillCategory'];
    corporationId = json['corporationId'];
    minWagesMasterId = json['minWagesMasterId'];
    payrollFrequency = json['payrollFrequency'];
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
        ? AdminUserMaster.fromJson(json['userMaster'])
        : null;
    createByUser = json['createByUser'] != null
        ? AdminCreateByUser.fromJson(json['createByUser'])
        : null;
    if (json['salaryIncreReqAuth'] != null) {
      salaryIncreReqAuth = <AdminSalaryIncreReqAuth>[];
      json['salaryIncreReqAuth'].forEach((v) {
        salaryIncreReqAuth!.add(AdminSalaryIncreReqAuth.fromJson(v));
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

class AdminUserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  List<AdminEmployeeDesignations>? employeeDesignations;
  List<AdminEmployeeDepartments>? employeeDepartments;
  List<AdminEmployeeBranches>? employeeBranches;
  List<AdminEmployeeWorkingAreas>? employeeWorkingAreas;
  List<AdminEmployeeJoiningDetails>? employeeJoiningDetails;
  List<AdminEmployeeDivisions>? employeeDivisions;

  AdminUserMaster({
    this.userMasterID,
    this.displayName,
    this.userNumber,
    this.employeeDesignations,
    this.employeeDepartments,
    this.employeeBranches,
    this.employeeWorkingAreas,
    this.employeeJoiningDetails,
    this.employeeDivisions,
  });

  AdminUserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber']?.toString();
    if (json['employeeDesignations'] != null) {
      employeeDesignations = <AdminEmployeeDesignations>[];
      json['employeeDesignations'].forEach((v) {
        employeeDesignations!.add(AdminEmployeeDesignations.fromJson(v));
      });
    }
    if (json['employeeDepartments'] != null) {
      employeeDepartments = <AdminEmployeeDepartments>[];
      json['employeeDepartments'].forEach((v) {
        employeeDepartments!.add(AdminEmployeeDepartments.fromJson(v));
      });
    }
    if (json['employeeBranches'] != null) {
      employeeBranches = <AdminEmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(AdminEmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <AdminEmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(AdminEmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <AdminEmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(AdminEmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <AdminEmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(AdminEmployeeDivisions.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['displayName'] = displayName;
    data['userNumber'] = userNumber;
    if (employeeDesignations != null) {
      data['employeeDesignations'] =
          employeeDesignations!.map((v) => v.toJson()).toList();
    }
    if (employeeDepartments != null) {
      data['employeeDepartments'] =
          employeeDepartments!.map((v) => v.toJson()).toList();
    }
    if (employeeBranches != null) {
      data['employeeBranches'] =
          employeeBranches!.map((v) => v.toJson()).toList();
    }
    if (employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (employeeDivisions != null) {
      data['employeeDivisions'] =
          employeeDivisions!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AdminEmployeeDesignations {
  int? designationID;
  AdminDesignation? designation;

  AdminEmployeeDesignations({this.designationID, this.designation});

  AdminEmployeeDesignations.fromJson(Map<String, dynamic> json) {
    designationID = json['designationID'];
    designation = json['designation'] != null
        ? AdminDesignation.fromJson(json['designation'])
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

class AdminDesignation {
  String? designationName;

  AdminDesignation({this.designationName});

  AdminDesignation.fromJson(Map<String, dynamic> json) {
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['designationName'] = designationName;
    return data;
  }
}

class AdminEmployeeDepartments {
  int? departmentID;
  AdminDepartment? department;

  AdminEmployeeDepartments({this.departmentID, this.department});

  AdminEmployeeDepartments.fromJson(Map<String, dynamic> json) {
    departmentID = json['departmentID'];
    department = json['department'] != null
        ? AdminDepartment.fromJson(json['department'])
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

class AdminDepartment {
  String? departmentName;

  AdminDepartment({this.departmentName});

  AdminDepartment.fromJson(Map<String, dynamic> json) {
    departmentName = json['departmentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['departmentName'] = departmentName;
    return data;
  }
}

class AdminEmployeeBranches {
  int? branchID;
  AdminBranchMaster? branchMaster;

  AdminEmployeeBranches({this.branchID, this.branchMaster});

  AdminEmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null
        ? AdminBranchMaster.fromJson(json['branchMaster'])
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

class AdminBranchMaster {
  String? branchName;

  AdminBranchMaster({this.branchName});

  AdminBranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchName'] = branchName;
    return data;
  }
}

class AdminEmployeeWorkingAreas {
  int? workingAreaId;
  String? startDate;
  AdminWorkingArea? workingArea;

  AdminEmployeeWorkingAreas({
    this.workingAreaId,
    this.startDate,
    this.workingArea,
  });

  AdminEmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate'];
    workingArea = json['workingArea'] != null
        ? AdminWorkingArea.fromJson(json['workingArea'])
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

class AdminWorkingArea {
  String? workingAreaName;

  AdminWorkingArea({this.workingAreaName});

  AdminWorkingArea.fromJson(Map<String, dynamic> json) {
    workingAreaName = json['workingAreaName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workingAreaName'] = workingAreaName;
    return data;
  }
}

class AdminEmployeeJoiningDetails {
  String? employeeCode;

  AdminEmployeeJoiningDetails({this.employeeCode});

  AdminEmployeeJoiningDetails.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['employeeCode'] = employeeCode;
    return data;
  }
}

class AdminEmployeeDivisions {
  int? divisionId;
  String? startDate;
  AdminDivision? division;

  AdminEmployeeDivisions({this.divisionId, this.startDate, this.division});

  AdminEmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate'];
    division = json['division'] != null
        ? AdminDivision.fromJson(json['division'])
        : null;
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

class AdminDivision {
  String? divisionName;

  AdminDivision({this.divisionName});

  AdminDivision.fromJson(Map<String, dynamic> json) {
    divisionName = json['divisionName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['divisionName'] = divisionName;
    return data;
  }
}

class AdminCreateByUser {
  String? displayName;

  AdminCreateByUser({this.displayName});

  AdminCreateByUser.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayName'] = displayName;
    return data;
  }
}

class AdminSalaryIncreReqAuth {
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
  AdminCreateByUser? employee;

  AdminSalaryIncreReqAuth({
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

  AdminSalaryIncreReqAuth.fromJson(Map<String, dynamic> json) {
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
        ? AdminCreateByUser.fromJson(json['employee'])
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
