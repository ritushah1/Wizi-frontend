class MissPunchOutReportModel {
  int? status;
  List<Data>? data;

  MissPunchOutReportModel({this.status, this.data});

  MissPunchOutReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? userMasterID;
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  String? attendanceTransID;
  String? designationID;
  UserMaster? userMaster;

  Data(
      {this.userMasterID,
      this.inDatetime,
      this.outDateTime,
      this.attendanceDate,
      this.attendanceTransID,
      this.designationID,
      this.userMaster});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    attendanceTransID = json['AttendanceTransID'];
    designationID = json['designationID'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['AttendanceDate'] = this.attendanceDate;
    data['AttendanceTransID'] = this.attendanceTransID;
    data['designationID'] = this.designationID;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  String? displayName;
  String? photo;
  String? companyMasterId;

  UserMaster({this.displayName, this.photo, this.companyMasterId});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['photo'] = this.photo;
    data['companyMasterId'] = this.companyMasterId;
    return data;
  }
}
