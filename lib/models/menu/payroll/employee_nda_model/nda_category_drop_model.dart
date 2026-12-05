class NdaCategoryDropModel {
  int? status;
  List<NdaCategoryData>? data;
  int? totalcount;

  NdaCategoryDropModel({this.status, this.data, this.totalcount});

  NdaCategoryDropModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <NdaCategoryData>[];
      json['data'].forEach((v) {
        data!.add(new NdaCategoryData.fromJson(v));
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

class NdaCategoryData {
  int? ndacategoryid;
  String? ndaCategory;
  int? companyMasterID;
  int? status;
  CompanyMaster? companyMaster;

  NdaCategoryData(
      {this.ndacategoryid,
      this.ndaCategory,
      this.companyMasterID,
      this.status,
      this.companyMaster});

  NdaCategoryData.fromJson(Map<String, dynamic> json) {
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
