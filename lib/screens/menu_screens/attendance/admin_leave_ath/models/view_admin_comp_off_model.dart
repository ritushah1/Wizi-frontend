class ViewCompOffAuthModel {
  int? status;
  Data? data;

  ViewCompOffAuthModel({this.status, this.data});

  ViewCompOffAuthModel.fromJson(Map<String, dynamic> json) {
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
  String? leaveCreatedDate;
  String? expiryDate;
  int? authorizationStatus;
  int? userMasterID;
  String? displayName;
  String? authorizationCriteria;
  List<AuthUserStatus>? authUserStatus;
  String? leaveAddNew;
  String? createdByUser;
  String? inDateTime;
  String? outDateTime;
  String? employeeCode;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? createdAt;
  String? userNumber;

  Data(
      {this.leaveCreatedDate,
      this.expiryDate,
      this.authorizationStatus,
      this.userMasterID,
      this.displayName,
      this.authorizationCriteria,
      this.authUserStatus,
      this.leaveAddNew,
      this.createdByUser,
      this.inDateTime,
      this.outDateTime,
      this.employeeCode,
      this.branch,
      this.department,
      this.designation,
      this.division,
      this.workingArea,
      this.createdAt,
      this.userNumber});

  Data.fromJson(Map<String, dynamic> json) {
    leaveCreatedDate = json['LeaveCreatedDate'];
    expiryDate = json['expiryDate'];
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
    leaveAddNew = json['LeaveAddNew'];
    createdByUser = json['createdByUser'];
    inDateTime = json['InDateTime'];
    outDateTime = json['OutDateTime'];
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
    data['LeaveCreatedDate'] = this.leaveCreatedDate;
    data['expiryDate'] = this.expiryDate;
    data['authorizationStatus'] = this.authorizationStatus;
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    if (this.authUserStatus != null) {
      data['authUserStatus'] = this.authUserStatus!.map((v) => v.toJson()).toList();
    }
    data['LeaveAddNew'] = this.leaveAddNew;
    data['createdByUser'] = this.createdByUser;
    data['InDateTime'] = this.inDateTime;
    data['OutDateTime'] = this.outDateTime;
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
  int? authstatus;
  String? remarks;
  String? updatedAt;

  AuthUserStatus({this.userMasterID, this.displayName, this.authstatus, this.remarks, this.updatedAt});

  AuthUserStatus.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    authstatus = json['authstatus'];
    remarks = json['remarks'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['authstatus'] = this.authstatus;
    data['remarks'] = this.remarks;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
