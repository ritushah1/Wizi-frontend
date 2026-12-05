import 'state_model.dart';

class CityMaster {
  int? cityMasterID;
  String? cityName;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  bool? isMetro;
  String? createdAt;
  String? updatedAt;
  int? stateMasterID;
  StateMaster? stateMaster;

  CityMaster(
      {this.cityMasterID,
      this.cityName,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.isMetro,
      this.createdAt,
      this.updatedAt,
      this.stateMasterID,
      this.stateMaster});

  CityMaster.fromJson(Map<String, dynamic> json) {
    cityMasterID = json['cityMasterID'];
    cityName = json['cityName'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    isMetro = json['isMetro'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    stateMasterID = json['stateMasterID'];
    stateMaster = json['stateMaster'] != null ? StateMaster.fromJson(json['stateMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['cityMasterID'] = cityMasterID;
    data['cityName'] = cityName;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['isMetro'] = isMetro;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['stateMasterID'] = stateMasterID;
    if (stateMaster != null) {
      data['stateMaster'] = stateMaster!.toJson();
    }
    return data;
  }
}
