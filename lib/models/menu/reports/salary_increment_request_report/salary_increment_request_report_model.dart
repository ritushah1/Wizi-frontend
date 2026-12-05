class SalaryIncrementRequestReportModel {
  int? status;
  List<SalaryIncrementRequestReportData>? data;
  int? totalcount;

  SalaryIncrementRequestReportModel({this.status, this.data, this.totalcount});

  SalaryIncrementRequestReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <SalaryIncrementRequestReportData>[];
      json['data'].forEach((v) {
        data!.add(SalaryIncrementRequestReportData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> res = <String, dynamic>{};
    res['status'] = status;
    if (data != null) {
      res['data'] = data!.map((v) => v.toJson()).toList();
    }
    res['totalcount'] = totalcount;
    return res;
  }
}

class SalaryIncrementRequestReportData {
  dynamic salaryIncrementRequestID;
  dynamic userMasterID;
  dynamic salaryFromYYYYMM;
  dynamic status;
  dynamic stateid;
  dynamic amountIn;
  dynamic skillCategory;
  dynamic corporationId;
  dynamic minWagesMasterId;
  dynamic payrollFrequency;
  dynamic startDate;
  dynamic endDate;
  dynamic createBy;
  dynamic updateBy;
  dynamic deleteBy;
  dynamic createByIp;
  dynamic updateByIp;
  dynamic deleteByIp;
  dynamic authorizationStatus;
  dynamic authorizedBy;
  dynamic authorizedAt;
  dynamic isAuthorizedBy;
  dynamic authorizerRemark;
  dynamic authCriteriaID;
  dynamic structureDeleteBy;
  dynamic structureDeletedAt;
  dynamic createdAt;
  dynamic updatedAt;
  dynamic deletedAt;
  Authorizer? authorizer;
  dynamic structureDeletedBy;
  CreateByUser? createByUser;
  UserMaster? userMaster;
  dynamic salaryIncreReqAuth;
  List<SIRDetails>? sIRDetails;
  dynamic salaryIncrementRequestAuthorizationID;
  List<Authorizations>? authorizations;

  SalaryIncrementRequestReportData({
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
    this.authorizer,
    this.structureDeletedBy,
    this.createByUser,
    this.userMaster,
    this.salaryIncreReqAuth,
    this.sIRDetails,
    this.salaryIncrementRequestAuthorizationID,
    this.authorizations,
  });

  SalaryIncrementRequestReportData.fromJson(Map<String, dynamic> json) {
    salaryIncrementRequestID = json['salaryIncrementRequestID'];
    userMasterID = json['userMasterID'];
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
    createBy = json['createBy'];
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
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    authorizer = json['authorizer'] != null
        ? Authorizer.fromJson(json['authorizer'])
        : null;
    structureDeletedBy = json['structureDeletedBy'];
    createByUser = json['createByUser'] != null
        ? CreateByUser.fromJson(json['createByUser'])
        : null;
    userMaster = json['userMaster'] != null
        ? UserMaster.fromJson(json['userMaster'])
        : null;
    salaryIncreReqAuth = json['salaryIncreReqAuth'];
    if (json['SIRDetails'] != null) {
      sIRDetails = <SIRDetails>[];
      json['SIRDetails'].forEach((v) {
        sIRDetails!.add(SIRDetails.fromJson(v));
      });
    }
    salaryIncrementRequestAuthorizationID =
        json['salaryIncrementRequestAuthorizationID'];
    if (json['authorizations'] != null) {
      authorizations = <Authorizations>[];
      json['authorizations'].forEach((v) {
        authorizations!.add(Authorizations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> res = <String, dynamic>{};
    res['salaryIncrementRequestID'] = salaryIncrementRequestID;
    res['userMasterID'] = userMasterID;
    res['salaryFromYYYYMM'] = salaryFromYYYYMM;
    res['status'] = status;
    res['stateid'] = stateid;
    res['AmountIn'] = amountIn;
    res['skillCategory'] = skillCategory;
    res['corporationId'] = corporationId;
    res['minWagesMasterId'] = minWagesMasterId;
    res['payrollFrequency'] = payrollFrequency;
    res['startDate'] = startDate;
    res['endDate'] = endDate;
    res['createBy'] = createBy;
    res['updateBy'] = updateBy;
    res['deleteBy'] = deleteBy;
    res['createByIp'] = createByIp;
    res['updateByIp'] = updateByIp;
    res['deleteByIp'] = deleteByIp;
    res['authorizationStatus'] = authorizationStatus;
    res['authorizedBy'] = authorizedBy;
    res['authorizedAt'] = authorizedAt;
    res['isAuthorizedBy'] = isAuthorizedBy;
    res['authorizerRemark'] = authorizerRemark;
    res['authCriteriaID'] = authCriteriaID;
    res['structureDeleteBy'] = structureDeleteBy;
    res['structureDeletedAt'] = structureDeletedAt;
    res['createdAt'] = createdAt;
    res['updatedAt'] = updatedAt;
    res['deletedAt'] = deletedAt;
    if (authorizer != null) {
      res['authorizer'] = authorizer!.toJson();
    }
    res['structureDeletedBy'] = structureDeletedBy;
    if (createByUser != null) {
      res['createByUser'] = createByUser!.toJson();
    }
    if (userMaster != null) {
      res['userMaster'] = userMaster!.toJson();
    }
    if (sIRDetails != null) {
      res['SIRDetails'] = sIRDetails!.map((v) => v.toJson()).toList();
    }
    res['salaryIncrementRequestAuthorizationID'] =
        salaryIncrementRequestAuthorizationID;
    if (authorizations != null) {
      res['authorizations'] = authorizations!.map((v) => v.toJson()).toList();
    }
    return res;
  }
}

class Authorizer {
  dynamic displayName;
  dynamic userMasterID;

  Authorizer({this.displayName, this.userMasterID});

  Authorizer.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userMasterID = json['userMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayName'] = displayName;
    data['userMasterID'] = userMasterID;
    return data;
  }
}

class CreateByUser {
  dynamic displayName;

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

class UserMaster {
  dynamic userMasterID;
  dynamic displayName;
  dynamic userNumber;
  CompanyMaster? companyMaster;
  List<AuthorizationDetails>? authorizationDetails;
  List<EmployeeJoiningDetails>? employeeJoiningDetails;
  List<EmployeeWorkingAreas>? employeeWorkingAreas;
  List<EmpPro>? empPro;
  List<EmployeeDesignations>? employeeDesignations;
  List<EmployeeDepartments>? employeeDepartments;
  List<EmployeeBranches>? employeeBranches;
  List<EmployeeDivisions>? employeeDivisions;

  UserMaster({
    this.userMasterID,
    this.displayName,
    this.userNumber,
    this.companyMaster,
    this.authorizationDetails,
    this.employeeJoiningDetails,
    this.employeeWorkingAreas,
    this.empPro,
    this.employeeDesignations,
    this.employeeDepartments,
    this.employeeBranches,
    this.employeeDivisions,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    companyMaster = json['companyMaster'] != null
        ? CompanyMaster.fromJson(json['companyMaster'])
        : null;
    if (json['authorizationDetails'] != null) {
      authorizationDetails = <AuthorizationDetails>[];
      json['authorizationDetails'].forEach((v) {
        authorizationDetails!.add(AuthorizationDetails.fromJson(v));
      });
    }
    if (json['employeeJoiningDetails'] != null) {
      employeeJoiningDetails = <EmployeeJoiningDetails>[];
      json['employeeJoiningDetails'].forEach((v) {
        employeeJoiningDetails!.add(EmployeeJoiningDetails.fromJson(v));
      });
    }
    if (json['employeeWorkingAreas'] != null) {
      employeeWorkingAreas = <EmployeeWorkingAreas>[];
      json['employeeWorkingAreas'].forEach((v) {
        employeeWorkingAreas!.add(EmployeeWorkingAreas.fromJson(v));
      });
    }
    if (json['emp_pro'] != null) {
      empPro = <EmpPro>[];
      json['emp_pro'].forEach((v) {
        empPro!.add(EmpPro.fromJson(v));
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
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
    if (json['employeeDivisions'] != null) {
      employeeDivisions = <EmployeeDivisions>[];
      json['employeeDivisions'].forEach((v) {
        employeeDivisions!.add(EmployeeDivisions.fromJson(v));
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
    if (authorizationDetails != null) {
      data['authorizationDetails'] =
          authorizationDetails!.map((v) => v.toJson()).toList();
    }
    if (employeeJoiningDetails != null) {
      data['employeeJoiningDetails'] =
          employeeJoiningDetails!.map((v) => v.toJson()).toList();
    }
    if (employeeWorkingAreas != null) {
      data['employeeWorkingAreas'] =
          employeeWorkingAreas!.map((v) => v.toJson()).toList();
    }
    if (empPro != null) {
      data['emp_pro'] = empPro!.map((v) => v.toJson()).toList();
    }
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
    if (employeeDivisions != null) {
      data['employeeDivisions'] =
          employeeDivisions!.map((v) => v.toJson()).toList();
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

class AuthorizationDetails {
  String? authorizationCriteriaID;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;

  AuthorizationDetails(
      {this.authorizationCriteriaID, this.authorizationCriteriaMaster});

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

class EmployeeWorkingAreas {
  int? workingAreaId;
  String? startDate;
  WorkingArea? workingArea;

  EmployeeWorkingAreas({this.workingAreaId, this.startDate, this.workingArea});

  EmployeeWorkingAreas.fromJson(Map<String, dynamic> json) {
    workingAreaId = json['workingAreaId'];
    startDate = json['startDate'];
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

class EmpPro {
  String? projectID;
  String? startDate;
  dynamic releaseDate;
  Project? project;

  EmpPro({this.projectID, this.startDate, this.releaseDate, this.project});

  EmpPro.fromJson(Map<String, dynamic> json) {
    projectID = json['projectID']?.toString();
    startDate = json['startDate'];
    releaseDate = json['releaseDate'];
    project =
        json['project'] != null ? Project.fromJson(json['project']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['projectID'] = projectID;
    data['startDate'] = startDate;
    data['releaseDate'] = releaseDate;
    if (project != null) {
      data['project'] = project!.toJson();
    }
    return data;
  }
}

class Project {
  String? projectID;
  String? projectName;

  Project({this.projectID, this.projectName});

  Project.fromJson(Map<String, dynamic> json) {
    projectID = json['projectID']?.toString();
    projectName = json['projectName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['projectID'] = projectID;
    data['projectName'] = projectName;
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

class EmployeeDivisions {
  int? divisionId;
  String? startDate;
  Division? division;

  EmployeeDivisions({this.divisionId, this.startDate, this.division});

  EmployeeDivisions.fromJson(Map<String, dynamic> json) {
    divisionId = json['divisionId'];
    startDate = json['startDate'];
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

class SIRDetails {
  dynamic gradeSalaryStructureID;
  dynamic employeeSalaryAmount;
  dynamic actualEmployeeSalaryAmount;
  dynamic salaryIncrementRequestID;
  GSS? gSS;

  SIRDetails({
    this.gradeSalaryStructureID,
    this.employeeSalaryAmount,
    this.actualEmployeeSalaryAmount,
    this.salaryIncrementRequestID,
    this.gSS,
  });

  SIRDetails.fromJson(Map<String, dynamic> json) {
    gradeSalaryStructureID = json['gradeSalaryStructureID'];
    employeeSalaryAmount = json['EmployeeSalaryAmount'];
    actualEmployeeSalaryAmount = json['ActualEmployeeSalaryAmount'];
    salaryIncrementRequestID = json['salaryIncrementRequestID'];
    gSS = json['GSS'] != null ? GSS.fromJson(json['GSS']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['gradeSalaryStructureID'] = gradeSalaryStructureID;
    data['EmployeeSalaryAmount'] = employeeSalaryAmount;
    data['ActualEmployeeSalaryAmount'] = actualEmployeeSalaryAmount;
    data['salaryIncrementRequestID'] = salaryIncrementRequestID;
    if (gSS != null) {
      data['GSS'] = gSS!.toJson();
    }
    return data;
  }
}

class GSS {
  dynamic gradeSalaryStructureID;
  dynamic formula;
  dynamic salaryfieldindex;
  dynamic salaryfieldmaxrange;
  dynamic remainingAmtSalaryFieldID;
  dynamic salaryFieldID;
  GradeStructure? gradeStructure;
  HSF? hSF;

  GSS({
    this.gradeSalaryStructureID,
    this.formula,
    this.salaryfieldindex,
    this.salaryfieldmaxrange,
    this.remainingAmtSalaryFieldID,
    this.salaryFieldID,
    this.gradeStructure,
    this.hSF,
  });

  GSS.fromJson(Map<String, dynamic> json) {
    gradeSalaryStructureID = json['gradeSalaryStructureID'];
    formula = json['formula'];
    salaryfieldindex = json['salaryfieldindex'];
    salaryfieldmaxrange = json['salaryfieldmaxrange'];
    remainingAmtSalaryFieldID = json['remainingAmtSalaryFieldID'];
    salaryFieldID = json['salaryFieldID'];
    gradeStructure = json['gradeStructure'] != null
        ? GradeStructure.fromJson(json['gradeStructure'])
        : null;
    hSF = json['HSF'] != null ? HSF.fromJson(json['HSF']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['gradeSalaryStructureID'] = gradeSalaryStructureID;
    data['formula'] = formula;
    data['salaryfieldindex'] = salaryfieldindex;
    data['salaryfieldmaxrange'] = salaryfieldmaxrange;
    data['remainingAmtSalaryFieldID'] = remainingAmtSalaryFieldID;
    data['salaryFieldID'] = salaryFieldID;
    if (gradeStructure != null) {
      data['gradeStructure'] = gradeStructure!.toJson();
    }
    if (hSF != null) {
      data['HSF'] = hSF!.toJson();
    }
    return data;
  }
}

class GradeStructure {
  dynamic gradeStructureID;
  dynamic gradeName;
  dynamic baseOnCalculation;

  GradeStructure(
      {this.gradeStructureID, this.gradeName, this.baseOnCalculation});

  GradeStructure.fromJson(Map<String, dynamic> json) {
    gradeStructureID = json['gradeStructureID'];
    gradeName = json['gradeName'];
    baseOnCalculation = json['baseOnCalculation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['gradeStructureID'] = gradeStructureID;
    data['gradeName'] = gradeName;
    data['baseOnCalculation'] = baseOnCalculation;
    return data;
  }
}

class HSF {
  dynamic salaryFieldID;
  dynamic payheadDisplayName;
  dynamic status;
  dynamic payheadMasterId;
  dynamic salaryFieldSrNo;
  dynamic salaryFieldSide;
  dynamic salaryFieldShow;
  dynamic salaryFieldAttanChk;
  dynamic salaryFieldRound;
  dynamic salaryFieldRoundNo;
  dynamic salaryFieldWhenMonth;
  dynamic roundOffType;
  dynamic considerIn;
  PHM? pHM;

  HSF({
    this.salaryFieldID,
    this.payheadDisplayName,
    this.status,
    this.payheadMasterId,
    this.salaryFieldSrNo,
    this.salaryFieldSide,
    this.salaryFieldShow,
    this.salaryFieldAttanChk,
    this.salaryFieldRound,
    this.salaryFieldRoundNo,
    this.salaryFieldWhenMonth,
    this.roundOffType,
    this.considerIn,
    this.pHM,
  });

  HSF.fromJson(Map<String, dynamic> json) {
    salaryFieldID = json['salaryFieldID'];
    payheadDisplayName = json['payheadDisplayName'];
    status = json['status'];
    payheadMasterId = json['payheadMasterId'];
    salaryFieldSrNo = json['salaryFieldSrNo'];
    salaryFieldSide = json['salaryFieldSide'];
    salaryFieldShow = json['salaryFieldShow'];
    salaryFieldAttanChk = json['salaryFieldAttanChk'];
    salaryFieldRound = json['salaryFieldRound'];
    salaryFieldRoundNo = json['salaryFieldRoundNo'];
    salaryFieldWhenMonth = json['salaryFieldWhenMonth'];
    roundOffType = json['roundOffType'];
    considerIn = json['considerIn'];
    pHM = json['PHM'] != null ? PHM.fromJson(json['PHM']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['salaryFieldID'] = salaryFieldID;
    data['payheadDisplayName'] = payheadDisplayName;
    data['status'] = status;
    data['payheadMasterId'] = payheadMasterId;
    data['salaryFieldSrNo'] = salaryFieldSrNo;
    data['salaryFieldSide'] = salaryFieldSide;
    data['salaryFieldShow'] = salaryFieldShow;
    data['salaryFieldAttanChk'] = salaryFieldAttanChk;
    data['salaryFieldRound'] = salaryFieldRound;
    data['salaryFieldRoundNo'] = salaryFieldRoundNo;
    data['salaryFieldWhenMonth'] = salaryFieldWhenMonth;
    data['roundOffType'] = roundOffType;
    data['considerIn'] = considerIn;
    if (pHM != null) {
      data['PHM'] = pHM!.toJson();
    }
    return data;
  }
}

class PHM {
  dynamic payheadName;

  PHM({this.payheadName});

  PHM.fromJson(Map<String, dynamic> json) {
    payheadName = json['payheadName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['payheadName'] = payheadName;
    return data;
  }
}

class Authorizations {
  dynamic salaryIncrementRequestAuthorizationID;
  dynamic salaryIncrementRequestID;
  dynamic userMasterID;
  dynamic remarks;
  dynamic authStatus;
  dynamic status;
  dynamic displayName;
  dynamic updatedAt;

  Authorizations({
    this.salaryIncrementRequestAuthorizationID,
    this.salaryIncrementRequestID,
    this.userMasterID,
    this.remarks,
    this.authStatus,
    this.status,
    this.displayName,
    this.updatedAt,
  });

  Authorizations.fromJson(Map<String, dynamic> json) {
    salaryIncrementRequestAuthorizationID =
        json['salaryIncrementRequestAuthorizationID'];
    salaryIncrementRequestID = json['salaryIncrementRequestID'];
    userMasterID = json['userMasterID'];
    remarks = json['remarks'];
    authStatus = json['authStatus'];
    status = json['status'];
    displayName = json['displayName'] ?? json['employee']?['displayName'];
    updatedAt = json['updatedAt'];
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
    data['displayName'] = displayName;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
