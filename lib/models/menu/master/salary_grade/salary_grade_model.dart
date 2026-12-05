class SalaryGradeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SalaryGradeModel({this.status, this.data, this.totalcount});

  SalaryGradeModel.fromJson(Map<String, dynamic> json) {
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
  int? gradeStructureID;
  String? gradeName;
  String? baseOnCalculation;
  int? gradeFrom;
  int? gradeTo;
  int? status;
  String? createBy;
  String? updateBy;
  bool? isContractorGrade;
  String? contractorId;
  String? skillCategory;
  int? applicableYYYYMM;
  String? payrollFrequency;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  CompanyMaster? companyMaster;
  Contractor? contractor;
  String? contractorName;

  Data(
      {this.gradeStructureID,
      this.gradeName,
      this.baseOnCalculation,
      this.gradeFrom,
      this.gradeTo,
      this.status,
      this.createBy,
      this.updateBy,
      this.isContractorGrade,
      this.contractorId,
      this.skillCategory,
      this.applicableYYYYMM,
      this.payrollFrequency,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMaster,
      this.contractor,
      this.contractorName});

  Data.fromJson(Map<String, dynamic> json) {
    gradeStructureID = json['gradeStructureID'];
    gradeName = json['gradeName'];
    baseOnCalculation = json['baseOnCalculation'];
    gradeFrom = json['gradeFrom'];
    gradeTo = json['gradeTo'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    isContractorGrade = json['isContractorGrade'];
    contractorId = json['contractorId'];
    skillCategory = json['skillCategory'];
    applicableYYYYMM = json['applicableYYYYMM'];
    payrollFrequency = json['payrollFrequency'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    contractor = json['contractor'] != null ? Contractor.fromJson(json['contractor']) : null;
    contractorName = json['contractorName'];
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }
}

class Contractor {
  String? contractorName;

  Contractor({this.contractorName});

  Contractor.fromJson(Map<String, dynamic> json) {
    contractorName = json['contractorName'];
  }
}
