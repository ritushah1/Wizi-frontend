class EditNdaCategoryModel {
  int? status;
  Data? data;

  EditNdaCategoryModel({this.status, this.data});

  EditNdaCategoryModel.fromJson(Map<String, dynamic> json) {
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
  int? ndacategoryid;
  String? ndaCategory;
  int? companyMasterID;
  int? status;

  Data({this.ndacategoryid, this.ndaCategory, this.companyMasterID, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    ndacategoryid = json['Ndacategoryid'];
    ndaCategory = json['nda_category'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ndacategoryid'] = this.ndacategoryid;
    data['nda_category'] = this.ndaCategory;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
