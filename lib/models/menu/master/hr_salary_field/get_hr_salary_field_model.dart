class GetEditDataHrSalaryFieldModel {
  int? status;
  Data? data;

  GetEditDataHrSalaryFieldModel({this.status, this.data});

  GetEditDataHrSalaryFieldModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? salaryFieldID;
  int? payheadMasterId;
  String? salaryFieldActive;
  int? salaryFieldIndex;
  String? salaryFieldSide;
  int? salaryFieldAttanChk;
  String? salaryFieldWhen;
  int? salaryFieldRoundNo;
  List<String>? salaryFieldWhenMonth;
  String? salaryFieldRound;
  String? salaryFieldShow;
  String? salaryFieldShowInCTC;
  int? salaryFieldInCTCEff;
  String? salaryFieldFixVariable;
  String? salaryFieldSrNo;
  int? companyMasterID;
  int? status;
  String? payheadDisplayName;
  String? roundOffType;
  String? considerIn;
  String? assignSalaryRound;
  int? assignSalaryRoundNo;
  int? assignSalaryRoundOffType;
  CompanyMaster? companyMaster;
  Payheadmaster? payheadmaster;

  Data({
    this.salaryFieldID,
    this.payheadMasterId,
    this.salaryFieldActive,
    this.salaryFieldIndex,
    this.salaryFieldSide,
    this.salaryFieldAttanChk,
    this.salaryFieldWhen,
    this.salaryFieldRoundNo,
    this.salaryFieldWhenMonth,
    this.salaryFieldRound,
    this.salaryFieldShow,
    this.salaryFieldShowInCTC,
    this.salaryFieldInCTCEff,
    this.salaryFieldFixVariable,
    this.salaryFieldSrNo,
    this.companyMasterID,
    this.status,
    this.payheadDisplayName,
    this.roundOffType,
    this.considerIn,
    this.assignSalaryRound,
    this.assignSalaryRoundNo,
    this.assignSalaryRoundOffType,
    this.companyMaster,
    this.payheadmaster,
  });

  Data.fromJson(Map<String, dynamic> json) {
    salaryFieldID = json['salaryFieldID'];
    payheadMasterId = json['payheadMasterId'];
    salaryFieldActive = json['salaryFieldActive'];
    salaryFieldIndex = json['salaryFieldIndex'];
    salaryFieldSide = json['salaryFieldSide'];
    salaryFieldAttanChk = json['salaryFieldAttanChk'];
    salaryFieldWhen = json['salaryFieldWhen'];
    salaryFieldRoundNo = json['salaryFieldRoundNo'];
    salaryFieldWhenMonth = json['salaryFieldWhenMonth']?.cast<String>();
    salaryFieldRound = json['salaryFieldRound'];
    salaryFieldShow = json['salaryFieldShow'];
    salaryFieldShowInCTC = json['salaryFieldShowInCTC'];
    salaryFieldInCTCEff = json['salaryFieldInCTCEff'];
    salaryFieldFixVariable = json['salaryFieldFixVariable'];
    salaryFieldSrNo = json['salaryFieldSrNo'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    payheadDisplayName = json['payheadDisplayName'];
    roundOffType = json['roundOffType'];
    considerIn = json['considerIn'];
    assignSalaryRound = json['assignSalaryRound'];
    assignSalaryRoundNo = json['assignSalaryRoundNo'];
    assignSalaryRoundOffType = json['assignSalaryRoundOffType'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    payheadmaster =
        json['Payheadmaster'] != null ? new Payheadmaster.fromJson(json['Payheadmaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldID'] = this.salaryFieldID;
    data['payheadMasterId'] = this.payheadMasterId;
    data['salaryFieldActive'] = this.salaryFieldActive;
    data['salaryFieldIndex'] = this.salaryFieldIndex;
    data['salaryFieldSide'] = this.salaryFieldSide;
    data['salaryFieldAttanChk'] = this.salaryFieldAttanChk;
    data['salaryFieldWhen'] = this.salaryFieldWhen;
    data['salaryFieldRoundNo'] = this.salaryFieldRoundNo;
    data['salaryFieldWhenMonth'] = this.salaryFieldWhenMonth;
    data['salaryFieldRound'] = this.salaryFieldRound;
    data['salaryFieldRoundNo'] = this.salaryFieldRoundNo;
    data['salaryFieldShow'] = this.salaryFieldShow;
    data['salaryFieldShowInCTC'] = this.salaryFieldShowInCTC;
    data['salaryFieldInCTCEff'] = this.salaryFieldInCTCEff;
    data['salaryFieldFixVariable'] = this.salaryFieldFixVariable;
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['payheadDisplayName'] = this.payheadDisplayName;
    data['roundOffType'] = this.roundOffType;
    data['considerIn'] = this.considerIn;
    data['assignSalaryRound'] = this.assignSalaryRound;
    data['assignSalaryRoundNo'] = this.assignSalaryRoundNo;
    data['assignSalaryRoundOffType'] = this.assignSalaryRoundOffType;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.payheadmaster != null) {
      data['Payheadmaster'] = this.payheadmaster!.toJson();
    }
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

class Payheadmaster {
  int? payheadMasterId;
  String? payheadName;
  String? payheadDesc;
  int? status;

  Payheadmaster({this.payheadMasterId, this.payheadName, this.payheadDesc, this.status});

  Payheadmaster.fromJson(Map<String, dynamic> json) {
    payheadMasterId = json['payheadMasterId'];
    payheadName = json['payheadName'];
    payheadDesc = json['payheadDesc'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['payheadMasterId'] = this.payheadMasterId;
    data['payheadName'] = this.payheadName;
    data['payheadDesc'] = this.payheadDesc;
    data['status'] = this.status;
    return data;
  }
}
