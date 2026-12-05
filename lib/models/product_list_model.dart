class ProductListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ProductListModel({this.status, this.data, this.totalcount});

  ProductListModel.fromJson(Map<String, dynamic> json) {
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
  bool? isSelected;
  int? productID;
  String? productName;
  String? productPhoto;
  int? companyMasterID;
  String? status;
  CompanyMaster? companyMaster;

  Data({
    this.productID,
    this.productName,
    this.productPhoto,
    this.companyMasterID,
    this.status,
    this.companyMaster,
    this.isSelected,
  });

  Data.fromJson(Map<String, dynamic> json) {
    productID = json['productID'];
    productName = json['productName'];
    productPhoto = json['productPhoto'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    isSelected = false;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productID'] = this.productID;
    data['productName'] = this.productName;
    data['productPhoto'] = this.productPhoto;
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
  String? companyAddress;
  String? status;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
    this.companyAddress,
    this.status,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    data['status'] = this.status;
    return data;
  }
}
