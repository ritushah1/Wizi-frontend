class DetailAttendanceCorrectionModel {
  int? status;
  Data? data;

  DetailAttendanceCorrectionModel({this.status, this.data});

  DetailAttendanceCorrectionModel.fromJson(Map<String, dynamic> json) {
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
  String? attendanceDate;
  int? authorizationStatus;
  String? displayName;
  String? authorizationCriteria;
  List<AuthUserStatus>? authUserStatus;

  Data(
      {this.attendanceDate,
        this.authorizationStatus,
        this.displayName,
        this.authorizationCriteria,
        this.authUserStatus});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceDate = json['AttendanceDate'];
    authorizationStatus = json['authorizationStatus'];
    displayName = json['displayName'];
    authorizationCriteria = json['AuthorizationCriteria'];
    if (json['authUserStatus'] != null) {
      authUserStatus = <AuthUserStatus>[];
      json['authUserStatus'].forEach((v) {
        authUserStatus!.add(new AuthUserStatus.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AttendanceDate'] = this.attendanceDate;
    data['authorizationStatus'] = this.authorizationStatus;
    data['displayName'] = this.displayName;
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    if (this.authUserStatus != null) {
      data['authUserStatus'] =
          this.authUserStatus!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AuthUserStatus {
  int? userMasterID;
  String? displayName;
  int? authstatus;
  String? remarks;

  AuthUserStatus(
      {this.userMasterID, this.displayName, this.authstatus, this.remarks});

  AuthUserStatus.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    return data;
  }
}
