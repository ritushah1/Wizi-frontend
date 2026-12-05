class AssetsCategoryModel {
  int? status;
  List<Data>? data;

  AssetsCategoryModel({this.status, this.data});

  AssetsCategoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? assetCategoryID;
  String? assetCategory;
  int? status;
  int? companyMasterID;
  int? companyMasterCompanyMasterID;

  Data({
    this.assetCategoryID,
    this.assetCategory,
    this.status,
    this.companyMasterID,
    this.companyMasterCompanyMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    assetCategoryID = json['assetCategoryID'];
    assetCategory = json['assetCategory'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetCategory'] = this.assetCategory;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyMasterID'] = this.companyMasterCompanyMasterID;
    return data;
  }
}
