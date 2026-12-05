class AddAsignAssetsModel {
  int? status;
  String? message;
  Data? data;

  AddAsignAssetsModel({this.status, this.message, this.data});

  AddAsignAssetsModel.fromJson(Map<String, dynamic> json) {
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
  int? assignAssetToEmployeeID;
  int? userMasterID;
  int? assetCategoryID;
  int? assetMasterID;
  String? description;
  List<String>? assetImages;
  String? assignDate;
  String? returnDate;

  Data({
    this.status,
    this.assignAssetToEmployeeID,
    this.userMasterID,
    this.assetCategoryID,
    this.assetMasterID,
    this.description,
    this.assetImages,
    this.assignDate,
    this.returnDate,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    assignAssetToEmployeeID = json['assignAssetToEmployeeID'];
    userMasterID = json['userMasterID'];
    assetCategoryID = json['assetCategoryID'];
    assetMasterID = json['assetMasterID'];
    description = json['description'];
    assetImages = json['assetImages']?.cast<String>();
    assignDate = json['assignDate'];
    returnDate = json['returnDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['assignAssetToEmployeeID'] = this.assignAssetToEmployeeID;
    data['userMasterID'] = this.userMasterID;
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetMasterID'] = this.assetMasterID;
    data['description'] = this.description;
    data['assetImages'] = this.assetImages;
    data['assignDate'] = this.assignDate;
    data['returnDate'] = this.returnDate;
    return data;
  }
}
