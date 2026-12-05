class CatListAssetMasterModel {
  int? status;
  List<CategoryList>? data;
  int? totalcount;

  CatListAssetMasterModel({this.status, this.data, this.totalcount});

  CatListAssetMasterModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <CategoryList>[];
      json['data'].forEach((v) {
        data!.add(new CategoryList.fromJson(v));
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

class CategoryList {
  int? assetCategoryID;
  String? assetCategory;
  int? status;

  int? companyMasterID;
  CompanyMaster? companyMaster;

  CategoryList(
      {this.assetCategoryID,
      this.assetCategory,
      this.status,
      this.companyMasterID,
      this.companyMaster});

  CategoryList.fromJson(Map<String, dynamic> json) {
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
  String? companyAddress;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
    this.companyAddress,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    return data;
  }
}
