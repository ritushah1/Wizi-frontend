class CustomerMasterDropModel {
  int? status;
  String? message;
  List<Data>? data;

  CustomerMasterDropModel({this.status, this.message, this.data});

  CustomerMasterDropModel.fromJson(Map<String, dynamic> json) {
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
  String? customerMasterId;
  String? customerName;
  String? phone1;

  Data({this.customerMasterId, this.customerName, this.phone1});

  Data.fromJson(Map<String, dynamic> json) {
    customerMasterId = json['customerMasterId'];
    customerName = json['customerName'];
    phone1 = json['phone1'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerMasterId'] = this.customerMasterId;
    data['customerName'] = this.customerName;
    data['phone1'] = this.phone1;
    return data;
  }
}
