class UpdatePenaltyMasterDataModel {
  int? status;
  Data? data;

  UpdatePenaltyMasterDataModel({this.status, this.data});

  UpdatePenaltyMasterDataModel.fromJson(Map<String, dynamic> json) {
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
  int? penaltyID;
  String? penaltyName;
  dynamic penaltyAmount;
  bool? deductionFromSalary;
  int? companyMasterID;

  Data({
    this.penaltyID,
    this.penaltyName,
    this.penaltyAmount,
    this.deductionFromSalary,
    this.companyMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    penaltyID = json['penaltyID'];
    penaltyName = json['penaltyName'];
    penaltyAmount = json['penaltyAmount'];
    deductionFromSalary = json['deductionFromSalary'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['penaltyID'] = this.penaltyID;
    data['penaltyName'] = this.penaltyName;
    data['penaltyAmount'] = this.penaltyAmount;
    data['deductionFromSalary'] = this.deductionFromSalary;
    data['companyMasterID'] = this.companyMasterID;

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
