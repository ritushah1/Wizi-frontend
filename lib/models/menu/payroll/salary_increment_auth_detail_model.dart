class SalaryIncrementAuthDetailModel {
  int? status;
  SalaryIncrementAuthDetailData? data;

  SalaryIncrementAuthDetailModel({this.status, this.data});

  SalaryIncrementAuthDetailModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null
        ? SalaryIncrementAuthDetailData.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class SalaryIncrementAuthDetailData {
  int? authorizationStatus;
  String? userMasterID;
  String? displayName;
  String? authorizationCriteria;
  List<AuthUserStatus>? authUserStatus;
  String? createdByUser;
  String? employeeCode;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? createdAt;
  String? userNumber;
  dynamic authorizer;
  dynamic finalRemark;
  int? salaryFromYYYYMM;
  dynamic stateid;
  int? amountIn;
  String? skillCategory;
  dynamic corporationId;
  dynamic minWagesMasterId;
  String? payrollFrequency;
  dynamic startDate;
  dynamic endDate;
  List<SIRDetail>? sirDetails;
  dynamic structureDeletedBy;
  dynamic structureDeletedAt;
  dynamic authorizedAt;
  dynamic authorizerRemark;

  SalaryIncrementAuthDetailData({
    this.authorizationStatus,
    this.userMasterID,
    this.displayName,
    this.authorizationCriteria,
    this.authUserStatus,
    this.createdByUser,
    this.employeeCode,
    this.branch,
    this.department,
    this.designation,
    this.division,
    this.workingArea,
    this.createdAt,
    this.userNumber,
    this.authorizer,
    this.finalRemark,
    this.salaryFromYYYYMM,
    this.stateid,
    this.amountIn,
    this.skillCategory,
    this.corporationId,
    this.minWagesMasterId,
    this.payrollFrequency,
    this.startDate,
    this.endDate,
    this.sirDetails,
    this.structureDeletedBy,
    this.structureDeletedAt,
    this.authorizedAt,
    this.authorizerRemark,
  });

  SalaryIncrementAuthDetailData.fromJson(Map<String, dynamic> json) {
    authorizationStatus = json['authorizationStatus'];
    userMasterID = json['userMasterID']?.toString();
    displayName = json['displayName'];
    authorizationCriteria = json['AuthorizationCriteria'];
    if (json['authUserStatus'] != null) {
      authUserStatus = <AuthUserStatus>[];
      json['authUserStatus'].forEach((v) {
        authUserStatus!.add(AuthUserStatus.fromJson(v));
      });
    }
    createdByUser = json['createdByUser'];
    employeeCode = json['employeeCode'];
    branch = json['branch'];
    department = json['department'];
    designation = json['designation'];
    division = json['division'];
    workingArea = json['workingArea'];
    createdAt = json['createdAt']?.toString();
    userNumber = json['userNumber']?.toString();
    authorizer = json['authorizer'];
    finalRemark = json['finalRemark'];
    salaryFromYYYYMM = json['salaryFromYYYYMM'];
    stateid = json['stateid'];
    amountIn = json['AmountIn'] ?? json['amountIn'];
    skillCategory = json['skillCategory'];
    corporationId = json['corporationId'];
    minWagesMasterId = json['minWagesMasterId'];
    payrollFrequency = json['payrollFrequency'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    if (json['SIRDetails'] != null) {
      sirDetails = <SIRDetail>[];
      json['SIRDetails'].forEach((v) {
        sirDetails!.add(SIRDetail.fromJson(v));
      });
    }
    structureDeletedBy = json['structureDeletedBy'];
    structureDeletedAt = json['structureDeletedAt'];
    authorizedAt = json['authorizedAt'];
    authorizerRemark = json['authorizerRemark'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['authorizationStatus'] = authorizationStatus;
    data['userMasterID'] = userMasterID;
    data['displayName'] = displayName;
    data['AuthorizationCriteria'] = authorizationCriteria;
    if (authUserStatus != null) {
      data['authUserStatus'] =
          authUserStatus!.map((v) => v.toJson()).toList();
    }
    data['createdByUser'] = createdByUser;
    data['employeeCode'] = employeeCode;
    data['branch'] = branch;
    data['department'] = department;
    data['designation'] = designation;
    data['division'] = division;
    data['workingArea'] = workingArea;
    data['createdAt'] = createdAt;
    data['userNumber'] = userNumber;
    data['authorizer'] = authorizer;
    data['finalRemark'] = finalRemark;
    data['salaryFromYYYYMM'] = salaryFromYYYYMM;
    data['stateid'] = stateid;
    data['AmountIn'] = amountIn;
    data['skillCategory'] = skillCategory;
    data['corporationId'] = corporationId;
    data['minWagesMasterId'] = minWagesMasterId;
    data['payrollFrequency'] = payrollFrequency;
    data['startDate'] = startDate;
    data['endDate'] = endDate;
    if (sirDetails != null) {
      data['SIRDetails'] = sirDetails!.map((v) => v.toJson()).toList();
    }
    data['structureDeletedBy'] = structureDeletedBy;
    data['structureDeletedAt'] = structureDeletedAt;
    data['authorizedAt'] = authorizedAt;
    data['authorizerRemark'] = authorizerRemark;
    return data;
  }
}

class AuthUserStatus {
  String? userMasterID;
  String? displayName;
  int? authStatus;
  dynamic remarks;
  String? updatedAt;

  AuthUserStatus({
    this.userMasterID,
    this.displayName,
    this.authStatus,
    this.remarks,
    this.updatedAt,
  });

  AuthUserStatus.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID']?.toString();
    displayName = json['displayName'];
    authStatus = json['authStatus'];
    remarks = json['remarks'];
    updatedAt = json['updatedAt']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userMasterID'] = userMasterID;
    data['displayName'] = displayName;
    data['authStatus'] = authStatus;
    data['remarks'] = remarks;
    data['updatedAt'] = updatedAt;
    return data;
  }
}

class SIRDetail {
  String? gradeSalaryStructureID;
  double? employeeSalaryAmount;
  double? actualEmployeeSalaryAmount;
  String? salaryIncrementRequestID;
  GSSData? gss;

  SIRDetail({
    this.gradeSalaryStructureID,
    this.employeeSalaryAmount,
    this.actualEmployeeSalaryAmount,
    this.salaryIncrementRequestID,
    this.gss,
  });

  SIRDetail.fromJson(Map<String, dynamic> json) {
    gradeSalaryStructureID = json['gradeSalaryStructureID']?.toString();
    employeeSalaryAmount = json['EmployeeSalaryAmount'] != null
        ? double.tryParse(json['EmployeeSalaryAmount'].toString())
        : null;
    actualEmployeeSalaryAmount = json['ActualEmployeeSalaryAmount'] != null
        ? double.tryParse(json['ActualEmployeeSalaryAmount'].toString())
        : null;
    salaryIncrementRequestID = json['salaryIncrementRequestID']?.toString();
    gss = json['GSS'] != null ? GSSData.fromJson(json['GSS']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['gradeSalaryStructureID'] = gradeSalaryStructureID;
    data['EmployeeSalaryAmount'] = employeeSalaryAmount;
    data['ActualEmployeeSalaryAmount'] = actualEmployeeSalaryAmount;
    data['salaryIncrementRequestID'] = salaryIncrementRequestID;
    if (gss != null) {
      data['GSS'] = gss!.toJson();
    }
    return data;
  }
}

class GSSData {
  int? gradeSalaryStructureID;
  String? formula;
  int? salaryfieldindex;
  dynamic salaryfieldmaxrange;
  dynamic remainingAmtSalaryFieldID;
  int? salaryFieldID;
  GradeStructure? gradeStructure;
  HSFData? hsf;

  GSSData({
    this.gradeSalaryStructureID,
    this.formula,
    this.salaryfieldindex,
    this.salaryfieldmaxrange,
    this.remainingAmtSalaryFieldID,
    this.salaryFieldID,
    this.gradeStructure,
    this.hsf,
  });

  GSSData.fromJson(Map<String, dynamic> json) {
    gradeSalaryStructureID = json['gradeSalaryStructureID'];
    formula = json['formula'];
    salaryfieldindex = json['salaryfieldindex'];
    salaryfieldmaxrange = json['salaryfieldmaxrange'];
    remainingAmtSalaryFieldID = json['remainingAmtSalaryFieldID'];
    salaryFieldID = json['salaryFieldID'];
    gradeStructure = json['gradeStructure'] != null
        ? GradeStructure.fromJson(json['gradeStructure'])
        : null;
    hsf = json['HSF'] != null ? HSFData.fromJson(json['HSF']) : null;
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
    if (hsf != null) {
      data['HSF'] = hsf!.toJson();
    }
    return data;
  }
}

class GradeStructure {
  int? gradeStructureID;
  String? gradeName;
  String? baseOnCalculation;

  GradeStructure({
    this.gradeStructureID,
    this.gradeName,
    this.baseOnCalculation,
  });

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

class HSFData {
  int? salaryFieldID;
  String? payheadDisplayName;
  int? status;
  int? payheadMasterId;
  String? salaryFieldSrNo;
  String? salaryFieldSide;
  String? salaryFieldShow;
  int? salaryFieldAttanChk;
  String? salaryFieldRound;
  int? salaryFieldRoundNo;
  List<String>? salaryFieldWhenMonth;
  dynamic roundOffType;
  String? considerIn;
  PHMData? phm;

  HSFData({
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
    this.phm,
  });

  HSFData.fromJson(Map<String, dynamic> json) {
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
    if (json['salaryFieldWhenMonth'] != null) {
      salaryFieldWhenMonth = <String>[];
      json['salaryFieldWhenMonth'].forEach((v) {
        salaryFieldWhenMonth!.add(v.toString());
      });
    }
    roundOffType = json['roundOffType'];
    considerIn = json['considerIn'];
    phm = json['PHM'] != null ? PHMData.fromJson(json['PHM']) : null;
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
    if (phm != null) {
      data['PHM'] = phm!.toJson();
    }
    return data;
  }
}

class PHMData {
  String? payheadName;

  PHMData({this.payheadName});

  PHMData.fromJson(Map<String, dynamic> json) {
    payheadName = json['payheadName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['payheadName'] = payheadName;
    return data;
  }
}
