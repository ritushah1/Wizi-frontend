class GatePassAddCustomerModel {
  int? status;
  String? message;
  GatePassData? data;

  GatePassAddCustomerModel({this.status, this.message, this.data});

  GatePassAddCustomerModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new GatePassData.fromJson(json['data']) : null;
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

class GatePassData {
  int? visitorsid;
  String? visitorsFirstName;
  String? visitorsLastName;
  String? visitorsPhone;
  String? visitorsComapny;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  GatePassData({
    this.visitorsid,
    this.visitorsFirstName,
    this.visitorsLastName,
    this.visitorsPhone,
    this.visitorsComapny,
    this.companyMasterID,
    this.status,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  GatePassData.fromJson(Map<String, dynamic> json) {
    visitorsid = json['visitorsid'];
    visitorsFirstName = json['visitorsFirstName'];
    visitorsLastName = json['visitorsLastName'];
    visitorsPhone = json['visitorsPhone'];
    visitorsComapny = json['visitorsComapny'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitorsid'] = this.visitorsid;
    data['visitorsFirstName'] = this.visitorsFirstName;
    data['visitorsLastName'] = this.visitorsLastName;
    data['visitorsPhone'] = this.visitorsPhone;
    data['visitorsComapny'] = this.visitorsComapny;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }

  void forEach(Null Function(dynamic element) param0) {}
}
