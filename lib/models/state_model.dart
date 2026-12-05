import 'country_model.dart';

class StateMaster {
  int? stateMasterID;
  String? stateName;
  String? stateCode;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? countryMasterID;
  CountryMaster? countryMaster;

  StateMaster(
      {this.stateMasterID,
      this.stateName,
      this.stateCode,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.countryMasterID,
      this.countryMaster});

  StateMaster.fromJson(Map<String, dynamic> json) {
    stateMasterID = json['stateMasterID'];
    stateName = json['stateName'];
    stateCode = json['stateCode'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    countryMasterID = json['countryMasterID'];
    countryMaster =
        json['countryMaster'] != null ? CountryMaster.fromJson(json['countryMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['stateMasterID'] = stateMasterID;
    data['stateName'] = stateName;
    data['stateCode'] = stateCode;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['countryMasterID'] = countryMasterID;
    if (countryMaster != null) {
      data['countryMaster'] = countryMaster!.toJson();
    }
    return data;
  }
}
