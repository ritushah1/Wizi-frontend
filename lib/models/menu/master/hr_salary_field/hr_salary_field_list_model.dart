class HrSalaryFieldsModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  HrSalaryFieldsModel({this.status, this.data, this.totalcount});

  HrSalaryFieldsModel.fromJson(Map<String, dynamic> json) {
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
    data['totalcount'] = this.totalcount;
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
  List<String>? salaryFieldWhenMonth;
  String? salaryFieldDefaultPer;
  String? salaryFieldRound;
  String? salaryFieldShow;
  String? salaryFieldShowInCTC;
  int? salaryFieldInCTCEff;
  String? salaryFieldFixVariable;
  String? salaryFieldSrNo;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  Payheadmaster? payheadmaster;
  CompanyMaster? companyMaster;

  Data(
      {this.salaryFieldID,
      this.payheadMasterId,
      this.salaryFieldActive,
      this.salaryFieldIndex,
      this.salaryFieldSide,
      this.salaryFieldAttanChk,
      this.salaryFieldWhen,
      this.salaryFieldWhenMonth,
      this.salaryFieldDefaultPer,
      this.salaryFieldRound,
      this.salaryFieldShow,
      this.salaryFieldShowInCTC,
      this.salaryFieldInCTCEff,
      this.salaryFieldFixVariable,
      this.salaryFieldSrNo,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.payheadmaster,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    salaryFieldID = json['salaryFieldID'];
    payheadMasterId = json['payheadMasterId'];
    salaryFieldActive = json['salaryFieldActive'];
    salaryFieldIndex = json['salaryFieldIndex'];
    salaryFieldSide = json['salaryFieldSide'];
    salaryFieldAttanChk = json['salaryFieldAttanChk'];
    salaryFieldWhen = json['salaryFieldWhen'];
    salaryFieldWhenMonth = json['salaryFieldWhenMonth']?.cast<String>();
    salaryFieldDefaultPer = json['salaryFieldDefaultPer'];
    salaryFieldRound = json['salaryFieldRound'];
    salaryFieldShow = json['salaryFieldShow'];
    salaryFieldShowInCTC = json['salaryFieldShowInCTC'];
    salaryFieldInCTCEff = json['salaryFieldInCTCEff'];
    salaryFieldFixVariable = json['salaryFieldFixVariable'];
    salaryFieldSrNo = json['salaryFieldSrNo'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    payheadmaster =
        json['Payheadmaster'] != null ? new Payheadmaster.fromJson(json['Payheadmaster']) : null;
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }
}

class Payheadmaster {
  int? payheadMasterId;
  String? payheadName;
  String? payheadDesc;
  int? status;

  Payheadmaster({
    this.payheadMasterId,
    this.payheadName,
    this.payheadDesc,
    this.status,
  });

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
