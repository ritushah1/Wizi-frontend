class AssetsNameModel {
  int? status;
  List<Data>? data;

  AssetsNameModel({this.status, this.data});

  AssetsNameModel.fromJson(Map<String, dynamic> json) {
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
  int? assetMasterID;
  String? assetSerialNo;
  String? assetName;
  int? assetCategoryID;
  String? purchaseDate;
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
    data['description'] = this.description;
    data['assetDocument'] = this.assetDocument;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
