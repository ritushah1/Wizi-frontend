class AddAssetsCategoryModel {
  int? status;
  String? message;
  Data? data;

  AddAssetsCategoryModel({this.status, this.message, this.data});

  AddAssetsCategoryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  int? assetCategoryID;
  String? assetCategory;
  int? companyMasterID;

  Data({
    this.status,
    this.assetCategoryID,
    this.assetCategory,
    this.companyMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    assetCategoryID = json['assetCategoryID'];
    assetCategory = json['assetCategory'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetCategory'] = this.assetCategory;
    data['companyMasterID'] = this.companyMasterID;

    return data;
  }
}
