class NdaCategoryListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  NdaCategoryListModel({this.status, this.data, this.totalcount});

  NdaCategoryListModel.fromJson(Map<String, dynamic> json) {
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
  int? ndacategoryid;
  String? ndaCategory;
  int? companyMasterID;
  int? status;
  CompanyMaster? companyMaster;

  Data(
      {this.ndacategoryid,
      this.ndaCategory,
      this.companyMasterID,
      this.status,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    ndacategoryid = json['Ndacategoryid'];
    ndaCategory = json['nda_category'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ndacategoryid'] = this.ndacategoryid;
    data['nda_category'] = this.ndaCategory;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}
