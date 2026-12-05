class EditBiometricListModel {
  int? status;
  Data? data;

  EditBiometricListModel({this.status, this.data});

  EditBiometricListModel.fromJson(Map<String, dynamic> json) {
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
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  List<String>? direction;
  List<String>? integrationType;
  List<String>? serverIp;
  List<String>? biometricName;
  List<String?>? canteenDetailsId;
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
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.direction,
      this.integrationType,
      this.serverIp,
      this.biometricName,
      this.canteenDetailsId,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    biometricIntegrationID = json['biometricIntegrationID'];
    companyMasterID = json['companyMasterID'];
    biometricSerialNo = json['biometricSerialNo'] == null ? [] : json['biometricSerialNo']?.cast<String>();
    status = json['status'];
    algorithm = json['algorithm'] == null ? [] : json['algorithm']?.cast<String>();
    database = json['database'] == null ? [] : json['database']?.cast<String>();
    table = json['table'] == null ? [] : json['table']?.cast<String>();
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    direction = json['direction'] == null ? [] : json['direction']?.cast<String>();
    integrationType = json['integrationType'] == null ? [] : json['integrationType']?.cast<String>();
    serverIp = json['serverIp'] == null ? [] : json['serverIp']?.cast<String>();
    biometricName = json['biometricName'] == null ? [] : json['biometricName']?.cast<String>();
    canteenDetailsId = json['canteenDetailsId'] == null ? [] : List<String?>.from(json['canteenDetailsId']);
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
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['direction'] = this.direction;
    data['integrationType'] = this.integrationType;
    data['serverIp'] = this.serverIp;
    data['biometricName'] = this.biometricName;
    data['canteenDetailsId'] = this.canteenDetailsId;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
