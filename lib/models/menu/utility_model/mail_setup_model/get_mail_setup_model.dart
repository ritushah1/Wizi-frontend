class MailSetupModel {
  int? status;
  Data? data;

  MailSetupModel({this.status, this.data});

  MailSetupModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null && json['data'] is Map && (json['data'] as Map).isNotEmpty) {
      data = Data.fromJson(json['data']);
    } else {
      data = null;
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? notificationPolicyID;
  String? email;
  String? password;
  String? hostmail;
  int? port;
  int? companyMasterID;
  int? status;

  Data({
    this.notificationPolicyID,
    this.email,
    this.password,
    this.hostmail,
    this.port,
    this.companyMasterID,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    notificationPolicyID = json['notificationPolicyID'];
    email = json['email'];
    password = json['password'];
    hostmail = json['hostmail'];
    port = json['port'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }
}
