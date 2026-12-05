class TrackingEmpList {
  int? status;
  List<Data>? data;
  int? totalcount;

  TrackingEmpList({this.status, this.data, this.totalcount});

  TrackingEmpList.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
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
  String? userNumber;

  User({
    this.userMasterID,
    this.displayName,
    this.userNumber,
  });

  User.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class Company {
  String? companyName;

  Company({
    this.companyName,
  });

  Company.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;

    return data;
  }
}
