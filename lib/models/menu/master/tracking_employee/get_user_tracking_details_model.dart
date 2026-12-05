class GetUserTrackingDetails {
  int? status;
  Data? data;

  GetUserTrackingDetails({this.status, this.data});

  GetUserTrackingDetails.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? userTrackingID;
  String? trackingTime;
  int? trackStatus;
  String? createBy;
  String? updateBy;
  int? statusMonitoring;
  int? notifyReportTo;
  int? userMasterID;
  int? companyMasterID;
  User? user;
  Company? company;

  Data(
      {this.userTrackingID,
      this.trackingTime,
      this.trackStatus,
      this.createBy,
      this.updateBy,
      this.statusMonitoring,
      this.notifyReportTo,
      this.userMasterID,
      this.companyMasterID,
      this.user,
      this.company});

  Data.fromJson(Map<String, dynamic> json) {
    userTrackingID = json['userTrackingID'];
    trackingTime = json['trackingTime'];
    trackStatus = json['trackStatus'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    statusMonitoring = json['statusMonitoring'];
    notifyReportTo = json['notifyReportTo'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    company = json['company'] != null ? Company.fromJson(json['company']) : null;
  }
}

class User {
  int? userMasterID;
  String? displayName;

  User({this.userMasterID, this.displayName});

  User.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
  }
}

class Company {
  int? companyMasterID;
  String? companyName;
  Company({this.companyMasterID, this.companyName});

  Company.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }
}
