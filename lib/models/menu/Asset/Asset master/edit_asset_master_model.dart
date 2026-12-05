class EditAssetsMasterModel {
  int? status;
  Data? data;

  EditAssetsMasterModel({this.status, this.data});

  EditAssetsMasterModel.fromJson(Map<String, dynamic> json) {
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

  Data({
    this.assetMasterID,
    this.assetSerialNo,
    this.assetName,
    this.assetCategoryID,
    this.purchaseDate,
    this.quantity,
    this.description,
    this.assetDocument,
    this.companyMasterID,
    this.status,
  });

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

    return data;
  }
}
