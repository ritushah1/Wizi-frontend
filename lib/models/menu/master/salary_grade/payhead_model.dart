class PayHeadModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  PayHeadModel({this.status, this.data, this.totalcount});

  PayHeadModel.fromJson(Map<String, dynamic> json) {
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
  String? salaryFieldSrNo;
  int? companyMasterID;
  CompanyMaster? companyMaster;
  Payheadmaster? payheadmaster;
  bool isSelected = false;

  Data({
    this.salaryFieldSrNo,
    this.companyMaster,
    this.payheadmaster,
  });

  Data.fromJson(Map<String, dynamic> json) {
    salaryFieldSrNo = json['salaryFieldSrNo'];
    companyMasterID = json['companyMasterID'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    payheadmaster =
        json['Payheadmaster'] != null ? new Payheadmaster.fromJson(json['Payheadmaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['salaryFieldSrNo'] = this.salaryFieldSrNo;
    data['companyMasterID'] = this.companyMasterID;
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

class Payheadmaster {
  bool isSelected = false;
  int? payheadMasterId;
  String? payheadName;
  String? payheadDesc;

  Payheadmaster({
    this.payheadMasterId,
    this.payheadName,
    this.payheadDesc,
  });

  Payheadmaster.fromJson(Map<String, dynamic> json) {
    payheadMasterId = json['payheadMasterId'];
    payheadName = json['payheadName'];
    payheadDesc = json['payheadDesc'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['payheadMasterId'] = this.payheadMasterId;
    data['payheadName'] = this.payheadName;
    data['payheadDesc'] = this.payheadDesc;
    return data;
  }
}
