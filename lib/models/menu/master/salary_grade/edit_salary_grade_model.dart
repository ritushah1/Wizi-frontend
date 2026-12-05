class EditSalaryGradeModel {
  int? status;
  Data? data;

  EditSalaryGradeModel({this.status, this.data});

  EditSalaryGradeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? gradeStructureID;
  String? gradeName;
  dynamic baseOnCalculation;
  int? gradeFrom;
  int? gradeTo;
  bool? isContractorGrade;
  String? contractorId;
  String? skillCategory;
  int? applicableYYYYMM;
  String? payrollFrequency;
  int? companyMasterID;
  List<GradeSalaryStructures>? gradeSalaryStructures;
  CompanyMaster? companyMaster;

  Data(
      {this.gradeStructureID,
      this.gradeName,
      this.baseOnCalculation,
      this.gradeFrom,
      this.gradeTo,
      this.isContractorGrade,
      this.contractorId,
      this.skillCategory,
      this.applicableYYYYMM,
      this.payrollFrequency,
      this.companyMasterID,
      this.gradeSalaryStructures,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    gradeStructureID = json['gradeStructureID'];
    gradeName = json['gradeName'];
    baseOnCalculation = json['baseOnCalculation'];
    gradeFrom = json['gradeFrom'];
    gradeTo = json['gradeTo'];
    isContractorGrade = json['isContractorGrade'];
    contractorId = json['contractorId'];
    skillCategory = json['skillCategory'];
    applicableYYYYMM = json['applicableYYYYMM'];
    payrollFrequency = json['payrollFrequency'];
    companyMasterID = json['companyMasterID'];
    if (json['gradeSalaryStructures'] != null) {
      gradeSalaryStructures = <GradeSalaryStructures>[];
      json['gradeSalaryStructures'].forEach((v) {
        gradeSalaryStructures!.add(GradeSalaryStructures.fromJson(v));
      });
    }
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
  }
}

class GradeSalaryStructures {
  int? gradeSalaryStructureID;
  int? gradeStructureID;
  int? salaryFieldID;
  dynamic fieldDefaultPer;
  dynamic fieldFixAmount;
  dynamic fieldFixAmount1;
  String? formula;
  String? formula1;
  String? formulaPreference;
  dynamic formulaID;
  int? salaryfieldindex;
  dynamic salaryfieldmaxrange;
  dynamic remainingAmtSalaryFieldID;
  String? remainingAmtPayheadName;
  HrSalaryField? hrSalaryField;
  RAHSF? rAHSF;

  GradeSalaryStructures(
      {this.gradeSalaryStructureID,
      this.gradeStructureID,
      this.salaryFieldID,
      this.fieldDefaultPer,
      this.fieldFixAmount,
      this.fieldFixAmount1,
      this.formula,
      this.formula1,
      this.formulaPreference,
      this.formulaID,
      this.salaryfieldindex,
      this.salaryfieldmaxrange,
      this.remainingAmtSalaryFieldID,
      this.remainingAmtPayheadName,
      this.hrSalaryField,
      this.rAHSF});

  GradeSalaryStructures.fromJson(Map<String, dynamic> json) {
    gradeSalaryStructureID = json['gradeSalaryStructureID'];
    gradeStructureID = json['gradeStructureID'];
    salaryFieldID = json['salaryFieldID'];
    fieldDefaultPer = json['fieldDefaultPer'];
    fieldFixAmount = json['fieldFixAmount'];
    fieldFixAmount1 = json['fieldFixAmount1'];
    formula = json['formula'];
    formula1 = json['formula1'];
    formulaPreference = json['formulaPreference'];
    formulaID = json['formulaID'];
    salaryfieldindex = json['salaryfieldindex'];
    salaryfieldmaxrange = json['salaryfieldmaxrange'];
    remainingAmtSalaryFieldID = json['remainingAmtSalaryFieldID'];
    // fallback: try remainingAmtPayheadName, then RA_HSF.Payheadmaster.payheadName
    remainingAmtPayheadName = json['remainingAmtPayheadName'] as String? ??
        (json['RA_HSF'] != null
            ? (json['RA_HSF']['Payheadmaster'] != null
                ? json['RA_HSF']['Payheadmaster']['payheadName'] as String?
                : null)
            : null);
    hrSalaryField = json['hrSalaryField'] != null ? HrSalaryField.fromJson(json['hrSalaryField']) : null;
    rAHSF = json['RA_HSF'] != null ? RAHSF.fromJson(json['RA_HSF']) : null;
  }
}

class HrSalaryField {
  int? salaryFieldID;
  int? payheadMasterId;
  String? salaryFieldActive;
  dynamic salaryFieldInactiveDate;
  int? salaryFieldIndex;
  String? salaryFieldSide;
  dynamic salaryFieldAttanChk;
  dynamic salaryFieldMaxAmt;
  String? salaryFieldWhen;
  List<String>? salaryFieldWhenMonth;
  String? salaryFieldDefaultPer;
  String? salaryFieldRound;
  dynamic salaryFieldRoundNo;
  String? salaryFieldShow;
  String? salaryFieldShowInCTC;
  dynamic salaryFieldInCTCEff;
  String? salaryFieldFixVariable;
  dynamic salaryFieldMaxRange;
  String? salaryFieldSrNo;
  int? companyMasterID;
  dynamic form16ID;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  dynamic formula;
  dynamic formulaID;
  dynamic payheadDisplayName;
  dynamic roundOffType;
  dynamic considerIn;
  String? assignSalaryRound;
  dynamic assignSalaryRoundNo;
  dynamic assignSalaryRoundOffType;
  String? createdAt;
  String? updatedAt;
  Payheadmaster? payheadmaster;

  HrSalaryField(
      {this.salaryFieldID,
      this.payheadMasterId,
      this.salaryFieldActive,
      this.salaryFieldInactiveDate,
      this.salaryFieldIndex,
      this.salaryFieldSide,
      this.salaryFieldAttanChk,
      this.salaryFieldMaxAmt,
      this.salaryFieldWhen,
      this.salaryFieldWhenMonth,
      this.salaryFieldDefaultPer,
      this.salaryFieldRound,
      this.salaryFieldRoundNo,
      this.salaryFieldShow,
      this.salaryFieldShowInCTC,
      this.salaryFieldInCTCEff,
      this.salaryFieldFixVariable,
      this.salaryFieldMaxRange,
      this.salaryFieldSrNo,
      this.companyMasterID,
      this.form16ID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.formula,
      this.formulaID,
      this.payheadDisplayName,
      this.roundOffType,
      this.considerIn,
      this.assignSalaryRound,
      this.assignSalaryRoundNo,
      this.assignSalaryRoundOffType,
      this.createdAt,
      this.updatedAt,
      this.payheadmaster});

  HrSalaryField.fromJson(Map<String, dynamic> json) {
    salaryFieldID = json['salaryFieldID'];
    payheadMasterId = json['payheadMasterId'];
    salaryFieldActive = json['salaryFieldActive'];
    salaryFieldInactiveDate = json['salaryFieldInactiveDate'];
    salaryFieldIndex = json['salaryFieldIndex'];
    salaryFieldSide = json['salaryFieldSide'];
    salaryFieldAttanChk = json['salaryFieldAttanChk'];
    salaryFieldMaxAmt = json['salaryFieldMaxAmt'];
    salaryFieldWhen = json['salaryFieldWhen'];
    salaryFieldWhenMonth = json['salaryFieldWhenMonth']?.cast<String>();
    salaryFieldDefaultPer = json['salaryFieldDefaultPer'];
    salaryFieldRound = json['salaryFieldRound'];
    salaryFieldRoundNo = json['salaryFieldRoundNo'];
    salaryFieldShow = json['salaryFieldShow'];
    salaryFieldShowInCTC = json['salaryFieldShowInCTC'];
    salaryFieldInCTCEff = json['salaryFieldInCTCEff'];
    salaryFieldFixVariable = json['salaryFieldFixVariable'];
    salaryFieldMaxRange = json['salaryFieldMaxRange'];
    salaryFieldSrNo = json['salaryFieldSrNo'];
    companyMasterID = json['companyMasterID'];
    form16ID = json['Form16ID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    formula = json['formula'];
    formulaID = json['formulaID'];
    payheadDisplayName = json['payheadDisplayName'];
    roundOffType = json['roundOffType'];
    considerIn = json['considerIn'];
    assignSalaryRound = json['assignSalaryRound'];
    assignSalaryRoundNo = json['assignSalaryRoundNo'];
    assignSalaryRoundOffType = json['assignSalaryRoundOffType'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    payheadmaster = json['Payheadmaster'] != null ? Payheadmaster.fromJson(json['Payheadmaster']) : null;
  }
}

class Payheadmaster {
  String? payheadName;

  Payheadmaster({this.payheadName});

  Payheadmaster.fromJson(Map<String, dynamic> json) {
    payheadName = json['payheadName'];
  }
}

class RAHSF {
  int? salaryFieldID;
  int? payheadMasterId;
  Payheadmaster? payheadmaster;

  RAHSF({this.salaryFieldID, this.payheadMasterId, this.payheadmaster});

  RAHSF.fromJson(Map<String, dynamic> json) {
    salaryFieldID = json['salaryFieldID'];
    payheadMasterId = json['payheadMasterId'];
    payheadmaster = json['Payheadmaster'] != null ? Payheadmaster.fromJson(json['Payheadmaster']) : null;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }
}
