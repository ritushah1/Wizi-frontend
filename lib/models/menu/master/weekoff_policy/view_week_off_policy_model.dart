class ViewWeekOffPolicyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ViewWeekOffPolicyModel({this.status, this.data, this.totalcount});

  ViewWeekOffPolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? weekOffPolicyID;
  String? weekOffPolicyName;
  String? description;
  int? companyMasterID;
  String? status;
  String? createBy;
  CompanyMaster? companyMaster;

  Data({
    this.weekOffPolicyID,
    this.weekOffPolicyName,
    this.description,
    this.companyMasterID,
    this.status,
    this.createBy,
    this.companyMaster,
  });

  Data.fromJson(Map<String, dynamic> json) {
    weekOffPolicyID = json['weekOffPolicyID'];
    weekOffPolicyName = json['weekOffPolicyName'];
    description = json['description'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['weekOffPolicyID'] = this.weekOffPolicyID;
    data['weekOffPolicyName'] = this.weekOffPolicyName;
    data['description'] = this.description;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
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
