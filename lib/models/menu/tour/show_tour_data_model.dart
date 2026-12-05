class ShowTourDataModel {
  int? status;
  Data? data;

  ShowTourDataModel({this.status, this.data});

  ShowTourDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  dynamic authorizationStatus;
  String? userMasterID;
  String? displayName;
  String? authorizationCriteria;
  List<AuthUserStatus>? authUserStatus;
  String? employeeCode;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? createdAt;
  String? userNumber;
  String? authorizer;
  String? authorizerRemark;
  String? toursName;
  String? fromDate;
  String? toDate;
  String? totalDays;
  List<dynamic>? coPersonId;
  String? description;
  dynamic rejectionremarks;

  Data({
    this.authorizationStatus,
    this.userMasterID,
    this.displayName,
    this.authorizationCriteria,
    this.authUserStatus,
    this.employeeCode,
    this.branch,
    this.department,
    this.designation,
    this.division,
    this.workingArea,
    this.createdAt,
    this.userNumber,
    this.authorizer,
    this.authorizerRemark,
    this.toursName,
    this.fromDate,
    this.toDate,
    this.totalDays,
    this.coPersonId,
    this.description,
    this.rejectionremarks,
  });

  Data.fromJson(Map<String, dynamic> json) {
    authorizationStatus = json['authorizationStatus'];
    userMasterID = json['userMasterID']?.toString();
    displayName = json['displayName'];
    authorizationCriteria = json['AuthorizationCriteria'];
    if (json['authUserStatus'] != null) {
      authUserStatus = <AuthUserStatus>[];
      json['authUserStatus'].forEach((v) {
        authUserStatus!.add(AuthUserStatus.fromJson(v));
      });
    }
    employeeCode = json['employeeCode'];
    branch = json['branch'];
    department = json['department'];
    designation = json['designation'];
    division = json['division'];
    workingArea = json['workingArea'];
    createdAt = json['createdAt'];
    userNumber = json['userNumber'];
    authorizer = json['authorizer'];
    authorizerRemark = json['authorizerRemark'];
    toursName = json['toursName'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    totalDays = json['totalDays']?.toString();
    if (json['coPersonId'] != null) {
      coPersonId = <dynamic>[];
      json['coPersonId'].forEach((v) {
        coPersonId!.add(v);
      });
    }
    description = json['description'];
    rejectionremarks = json['rejectionremarks'];
  }
}

class AuthUserStatus {
  String? userMasterID;
  String? displayName;
  int? authStatus;
  String? remarks;
  String? updatedAt;

  AuthUserStatus({
    this.userMasterID,
    this.displayName,
    this.authStatus,
    this.remarks,
    this.updatedAt,
  });

  AuthUserStatus.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID']?.toString();
    displayName = json['displayName'];
    authStatus = json['authStatus'];
    remarks = json['remarks'];
    updatedAt = json['updatedAt'];
  }
}
