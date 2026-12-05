class UserTrackingAdd {
  int? status;
  String? message;
  Data? data;

  UserTrackingAdd({this.status, this.message, this.data});

  UserTrackingAdd.fromJson(Map<String, dynamic> json) {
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
  int? userTrackingID;
  int? userMasterID;
  int? companyMasterID;
  int? trackStatus;
  String? trackingTime;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.userTrackingID,
    this.userMasterID,
    this.companyMasterID,
    this.trackStatus,
    this.trackingTime,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userTrackingID = json['userTrackingID'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    trackStatus = json['trackStatus'];
    trackingTime = json['trackingTime'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userTrackingID'] = this.userTrackingID;
    data['userMasterID'] = this.userMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['trackStatus'] = this.trackStatus;
    data['trackingTime'] = this.trackingTime;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
