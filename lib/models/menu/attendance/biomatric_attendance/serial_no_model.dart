class SerialNoModel {
  int? status;
  Data? data;

  SerialNoModel({this.status, this.data});

  SerialNoModel.fromJson(Map<String, dynamic> json) {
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
  int? biometricIntegrationID;
  int? companyMasterID;
  List<String>? biometricSerialNo;
  String? status;
  List<String>? algorithm;
  List<String>? database;
  List<String>? table;
  String? createByIp;
  dynamic direction;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.biometricIntegrationID,
      this.companyMasterID,
      this.biometricSerialNo,
      this.status,
      this.algorithm,
      this.database,
      this.table,
      this.createByIp,
      this.direction,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    biometricIntegrationID = json['biometricIntegrationID'];
    companyMasterID = json['companyMasterID'];
    biometricSerialNo = json['biometricSerialNo']?.cast<String>();
    status = json['status'];
    algorithm = json['algorithm']?.cast<String>();
    database = json['database']?.cast<String>();
    table = json['table']?.cast<String>();
    createByIp = json['createByIp'];
    direction = json['direction'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['biometricIntegrationID'] = this.biometricIntegrationID;
    data['companyMasterID'] = this.companyMasterID;
    data['biometricSerialNo'] = this.biometricSerialNo;
    data['status'] = this.status;
    data['algorithm'] = this.algorithm;
    data['database'] = this.database;
    data['table'] = this.table;
    data['createByIp'] = this.createByIp;
    data['direction'] = this.direction;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
