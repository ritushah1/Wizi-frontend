class GetEditNotificationSetupModel {
  int? status;
  Data? data;

  GetEditNotificationSetupModel({this.status, this.data});

  GetEditNotificationSetupModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? notificationType;
  int? time;
  String? timeType;
  String? timeFormat;
  String? timeForNotification;
  int? time1;
  String? timeFormat1;
  int? time2;
  String? timeFormat2;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  int? companyMasterId;
  String? companyMasterCompanyName;

  Data(
      {this.id,
      this.notificationType,
      this.time,
      this.timeType,
      this.timeFormat,
      this.timeForNotification,
      this.time1,
      this.timeFormat1,
      this.time2,
      this.timeFormat2,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.companyMasterId,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    notificationType = json['notificationType'];
    time = json['time'];
    timeType = json['timeType'];
    timeFormat = json['timeFormat'];
    timeForNotification = json['timeForNotification'];
    time1 = json['time1'];
    timeFormat1 = json['timeFormat1'];
    time2 = json['time2'];
    timeFormat2 = json['timeFormat2'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    companyMasterId = json['companyMasterId'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['notificationType'] = this.notificationType;
    data['time'] = this.time;
    data['timeType'] = this.timeType;
    data['timeFormat'] = this.timeFormat;
    data['timeForNotification'] = this.timeForNotification;
    data['time1'] = this.time1;
    data['timeFormat1'] = this.timeFormat1;
    data['time2'] = this.time2;
    data['timeFormat2'] = this.timeFormat2;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['companyMasterId'] = this.companyMasterId;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
