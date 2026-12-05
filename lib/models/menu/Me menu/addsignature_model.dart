class addsignature_Model {
  int? status;
  String? message;
  Data? data;

  addsignature_Model({this.status, this.message, this.data});

  addsignature_Model.fromJson(Map<String, dynamic> json) {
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
  int? employeeDigitalSignatureID;
  int? userMasterID;
  String? signature;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.employeeDigitalSignatureID,
    this.userMasterID,
    this.signature,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    employeeDigitalSignatureID = json['employeeDigitalSignatureID'];
    userMasterID = json['userMasterID'];
    signature = json['signature'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['employeeDigitalSignatureID'] = this.employeeDigitalSignatureID;
    data['userMasterID'] = this.userMasterID;
    data['signature'] = this.signature;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
