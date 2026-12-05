class GetAssetCategoryEditModel {
  int? status;
  Data? data;

  GetAssetCategoryEditModel({this.status, this.data});

  GetAssetCategoryEditModel.fromJson(Map<String, dynamic> json) {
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
  int? assetCategoryID;
  String? assetCategory;
  int? status;

  int? companyMasterID;
  CompanyMaster? companyMaster;

  Data(
      {this.assetCategoryID,
      this.assetCategory,
      this.status,
      this.companyMasterID,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    assetCategoryID = json['assetCategoryID'];
    assetCategory = json['assetCategory'];
    status = json['status'];

    companyMasterID = json['companyMasterID'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetCategory'] = this.assetCategory;
    data['status'] = this.status;

    data['companyMasterID'] = this.companyMasterID;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  CompanyType? companyType;

  CompanyMaster({this.companyMasterID, this.companyName, this.companyType});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyType =
        json['companyType'] != null ? new CompanyType.fromJson(json['companyType']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    if (this.companyType != null) {
      data['companyType'] = this.companyType!.toJson();
    }
    return data;
  }
}

class CompanyType {
  int? companyTypeID;
  String? companyTypename;
  String? status;

  CompanyType({
    this.companyTypeID,
    this.companyTypename,
    this.status,
  });

  CompanyType.fromJson(Map<String, dynamic> json) {
    companyTypeID = json['companyTypeID'];
    companyTypename = json['companyTypename'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyTypeID'] = this.companyTypeID;
    data['companyTypename'] = this.companyTypename;
    data['status'] = this.status;

    return data;
  }
}
