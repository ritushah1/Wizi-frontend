class ProductMasterModel {
  int? status;
  String? message;
  List<Data>? data;

  ProductMasterModel({this.status, this.message, this.data});

  ProductMasterModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? productMasterId;
  String? productName;

  Data({this.productMasterId, this.productName});

  Data.fromJson(Map<String, dynamic> json) {
    productMasterId = json['productMasterId'];
    productName = json['productName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productMasterId'] = this.productMasterId;
    data['productName'] = this.productName;
    return data;
  }
}
