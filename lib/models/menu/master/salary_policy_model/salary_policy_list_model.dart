class SalaryPolicyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SalaryPolicyModel({this.status, this.data, this.totalcount});

  SalaryPolicyModel.fromJson(Map<String, dynamic> json) {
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? salaryPolicyID;
  String? salaryPolicyName;
  int? salaryCycleDate;
  int? salaryCalculationDays;
  int? status;
  String? salarycalculationBasedon;
  int? monthlyFixhours;
  int? companyMasterID;
  String? companyMasterCompanyName;
  String? createdAt;
  String? updatedAt;
  String? createdByUserDetailsDisplayName;
  String? updatedByUserDetailsDisplayName;

  Data(
      {this.salaryPolicyID,
      this.salaryPolicyName,
      this.salaryCycleDate,
      this.salaryCalculationDays,
      this.status,
      this.salarycalculationBasedon,
      this.monthlyFixhours,
      this.companyMasterID,
        this.createdByUserDetailsDisplayName,
        this.updatedByUserDetailsDisplayName,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    salaryPolicyID = json['salaryPolicyID'];
    salaryPolicyName = json['salaryPolicyName'];
    salaryCycleDate = json['salaryCycleDate'];
    salaryCalculationDays = json['salaryCalculationDays'];
    status = json['status'];
    salarycalculationBasedon = json['salarycalculationBasedon'];
    monthlyFixhours = json['monthlyFixhours'];
    companyMasterID = json['companyMasterID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetailsDisplayName = json['createdByUserDetails.displayName'];
    updatedByUserDetailsDisplayName = json['updatedByUserDetails.displayName'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryPolicyID'] = this.salaryPolicyID;
    data['salaryPolicyName'] = this.salaryPolicyName;
    data['salaryCycleDate'] = this.salaryCycleDate;
    data['salaryCalculationDays'] = this.salaryCalculationDays;
    data['status'] = this.status;
    data['salarycalculationBasedon'] = this.salarycalculationBasedon;
    data['monthlyFixhours'] = this.monthlyFixhours;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
