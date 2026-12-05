class GetListAssetMasterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  GetListAssetMasterModel({this.status, this.data, this.totalcount});

  GetListAssetMasterModel.fromJson(Map<String, dynamic> json) {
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
  int? assetMasterID;
  String? assetSerialNo;
  String? assetName;
  int? assetCategoryID;
  String? purchaseDate;
  int? quantity;
  String? description;
  String? assetDocument;
  int? companyMasterID;
  int? status;
  String? assignedQuantity;
  CompanyMaster? companyMaster;
  AssetCategory? assetCategory;

  Data(
      {this.assetMasterID,
      this.assetSerialNo,
      this.assetName,
      this.assetCategoryID,
      this.purchaseDate,
      this.quantity,
      this.description,
      this.assetDocument,
      this.companyMasterID,
      this.status,
      this.assignedQuantity,
      this.companyMaster,
      this.assetCategory});

  Data.fromJson(Map<String, dynamic> json) {
    assetMasterID = json['assetMasterID'];
    assetSerialNo = json['assetSerialNo'];
    assetName = json['assetName'];
    assetCategoryID = json['assetCategoryID'];
    purchaseDate = json['purchaseDate'];
    quantity = json['quantity'];
    description = json['description'];
    assetDocument = json['assetDocument'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    assignedQuantity = json['assignedQuantity'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    assetCategory =
        json['assetCategory'] != null ? new AssetCategory.fromJson(json['assetCategory']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assetMasterID'] = this.assetMasterID;
    data['assetSerialNo'] = this.assetSerialNo;
    data['assetName'] = this.assetName;
    data['assetCategoryID'] = this.assetCategoryID;
    data['purchaseDate'] = this.purchaseDate;
    data['quantity'] = this.quantity;
    data['description'] = this.description;
    data['assetDocument'] = this.assetDocument;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['assignedQuantity'] = this.assignedQuantity;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.assetCategory != null) {
      data['assetCategory'] = this.assetCategory!.toJson();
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

class AssetCategory {
  int? assetCategoryID;
  String? assetCategory;
  int? status;
  String? createBy;
  int? companyMasterID;

  AssetCategory(
      {this.assetCategoryID, this.assetCategory, this.status, this.createBy, this.companyMasterID});

  AssetCategory.fromJson(Map<String, dynamic> json) {
    assetCategoryID = json['assetCategoryID'];
    assetCategory = json['assetCategory'];
    status = json['status'];
    createBy = json['createBy'];

    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['assetCategoryID'] = this.assetCategoryID;
    data['assetCategory'] = this.assetCategory;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
