class BankModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  BankModel({this.status, this.data, this.totalcount});

  BankModel.fromJson(Map<String, dynamic> json) {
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
  int? bankMasterID;
  String? bankName;

  Data({
    this.bankMasterID,
    this.bankName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    bankMasterID = json['bankMasterID'];
    bankName = json['bankName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bankMasterID'] = this.bankMasterID;
    data['bankName'] = this.bankName;

    return data;
  }
}
