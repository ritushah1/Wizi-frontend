class EmployeeGatePassAuthDetailModel {
  int? status;
  Data? data;

  EmployeeGatePassAuthDetailModel({this.status, this.data});

  EmployeeGatePassAuthDetailModel.fromJson(Map<String, dynamic> json) {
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
  String? description;
  String? date;
  String? fromTime;
  String? toTime;
  int? authorizationStatus;
  int? userMasterId;
  String? displayName;
  String? authorizationCriteria;
  List<AuthUserStatus>? authUserStatus;

  Data(
      {this.description,
        this.date,
        this.fromTime,
        this.toTime,
        this.authorizationStatus,
        this.userMasterId,
        this.displayName,
        this.authorizationCriteria,
        this.authUserStatus});

  Data.fromJson(Map<String, dynamic> json) {
    description = json['description'];
    date = json['date'];
    fromTime = json['fromTime'];
    toTime = json['toTime'];
    authorizationStatus = json['authorizationStatus'];
    userMasterId = json['userMasterId'];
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
    data['description'] = this.description;
    data['date'] = this.date;
    data['fromTime'] = this.fromTime;
    data['toTime'] = this.toTime;
    data['authorizationStatus'] = this.authorizationStatus;
    data['userMasterId'] = this.userMasterId;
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
  String? userMasterID;
  String? displayName;
  int? authstatus;
  dynamic remarks;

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
