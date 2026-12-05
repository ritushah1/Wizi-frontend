class ViewExtraDayModel {
  int? status;
  Data? data;

  ViewExtraDayModel({this.status, this.data});

  ViewExtraDayModel.fromJson(Map<String, dynamic> json) {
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
  String? date;
  int? authorizationStatus;
  int? userMasterID;
  String? displayName;
  String? authorizationCriteria;
  List<AuthUserStatus>? authUserStatus;
  String? createdByUser;
  dynamic days;
  String? remarks;
  String? cancelRemarks;
  String? employeeCode;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? createdAt;
  String? userNumber;

  Data(
      {this.date,
      this.authorizationStatus,
      this.userMasterID,
      this.displayName,
      this.authorizationCriteria,
      this.authUserStatus,
      this.createdByUser,
      this.days,
      this.remarks,
      this.cancelRemarks,
      this.employeeCode,
      this.branch,
      this.department,
      this.designation,
      this.division,
      this.workingArea,
      this.createdAt,
      this.userNumber});

  Data.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    authorizationStatus = json['authorizationStatus'];
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    authorizationCriteria = json['AuthorizationCriteria'];
    if (json['authUserStatus'] != null) {
      authUserStatus = <AuthUserStatus>[];
      json['authUserStatus'].forEach((v) {
        authUserStatus!.add(new AuthUserStatus.fromJson(v));
      });
    }
    createdByUser = json['createdByUser'];
    days = json['days'];
    remarks = json['remarks'];
    cancelRemarks = json['cancelRemarks'];
    employeeCode = json['employeeCode'];
    branch = json['branch'];
    department = json['department'];
    designation = json['designation'];
    division = json['division'];
    workingArea = json['workingArea'];
    createdAt = json['createdAt'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['authorizationStatus'] = this.authorizationStatus;
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    if (this.authUserStatus != null) {
      data['authUserStatus'] = this.authUserStatus!.map((v) => v.toJson()).toList();
    }
    data['createdByUser'] = this.createdByUser;
    data['days'] = this.days;
    data['remarks'] = this.remarks;
    data['cancelRemarks'] = this.cancelRemarks;
    data['employeeCode'] = this.employeeCode;
    data['branch'] = this.branch;
    data['department'] = this.department;
    data['designation'] = this.designation;
    data['division'] = this.division;
    data['workingArea'] = this.workingArea;
    data['createdAt'] = this.createdAt;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class AuthUserStatus {
  int? userMasterID;
  String? displayName;
  int? authStatus;
  String? remarks;
  String? updatedAt;

  AuthUserStatus({this.userMasterID, this.displayName, this.authStatus, this.remarks, this.updatedAt});

  AuthUserStatus.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    authStatus = json['authStatus'];
    remarks = json['remarks'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['authStatus'] = this.authStatus;
    data['remarks'] = this.remarks;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
