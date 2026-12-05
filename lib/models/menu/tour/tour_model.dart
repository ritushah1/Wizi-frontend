class TourModel {
  int? status;
  String? message;
  List<TourData>? data;
  int? totalcount;

  TourModel({this.status, this.message, this.data, this.totalcount});

  TourModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <TourData>[];
      json['data'].forEach((v) {
        data!.add(TourData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class TourData {
  String? toursMasterID;
  String? toursName;
  String? fromDate;
  String? toDate;
  String? totalDays;
  List<CoPersonId>? coPersonId;
  String? description;
  String? userMasterID;
  dynamic authorizationStatus;
  int? status;
  String? createBy;
  String? updateBy;
  String? authorizedBy;
  String? authorizedAt;
  bool? isAuthorizedBy;
  String? authorizerRemark;
  String? rejectionremarks;
  String? authorizationCriteriaID;

  String? createdAt;
  String? updatedAt;
  Assign? assign;
  CreateByUser? createByUser;
  CreateByUser? updateByUser;
  List<TourAuth>? tourAuth;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  bool? isApprovedByAny;

  TourData(
      {this.toursMasterID,
      this.toursName,
      this.fromDate,
      this.toDate,
      this.totalDays,
      this.coPersonId,
      this.description,
      this.userMasterID,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.authorizedBy,
      this.authorizedAt,
      this.isAuthorizedBy,
      this.authorizerRemark,
      this.rejectionremarks,
      this.authorizationCriteriaID,
      this.createdAt,
      this.updatedAt,
      this.assign,
      this.createByUser,
      this.updateByUser,
      this.tourAuth,
      this.authorizationCriteriaMaster,
      this.isApprovedByAny});

  TourData.fromJson(Map<String, dynamic> json) {
    toursMasterID = json['ToursMasterID']?.toString();
    toursName = json['ToursName'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    totalDays = json['TotalDays']?.toString();
    if (json['CoPersonId'] != null) {
      coPersonId = <CoPersonId>[];
      json['CoPersonId'].forEach((v) {
        coPersonId!.add(new CoPersonId.fromJson(v));
      });
    }
    description = json['Description'];
    userMasterID = json['UserMasterID']?.toString();
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    authorizedBy = json['authorizedBy'];
    authorizedAt = json['authorizedAt'];
    isAuthorizedBy = json['isAuthorizedBy'];
    authorizerRemark = json['authorizerRemark'];
    rejectionremarks = json['rejectionremarks'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    assign = json['assign'] != null ? Assign.fromJson(json['assign']) : null;
    createByUser = json['createByUser'] != null ? CreateByUser.fromJson(json['createByUser']) : null;
    updateByUser = json['updateByUser'] != null ? CreateByUser.fromJson(json['updateByUser']) : null;
    if (json['tourAuth'] != null) {
      tourAuth = <TourAuth>[];
      json['tourAuth'].forEach((v) {
        tourAuth!.add(TourAuth.fromJson(v));
      });
    }
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? AuthorizationCriteriaMaster.fromJson(json['AuthorizationCriteriaMaster'])
        : null;
    isApprovedByAny = json['isApprovedByAny'];
  }
}

class CoPersonId {
  int? userMasterID;
  String? displayName;
  String? userNumber;

  CoPersonId({this.userMasterID, this.displayName, this.userNumber});

  CoPersonId.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }
}

class Assign {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? createBy;
  String? updateBy;

  Assign({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.createBy,
    this.updateBy,
  });

  Assign.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;

    return data;
  }
}

class CreateByUser {
  String? displayName;

  CreateByUser({this.displayName});

  CreateByUser.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }
}

class TourAuth {
  String? userMasterID;
  int? authStatus;
  String? tourAuthorizationID;
  CreateByUser? authorizedPerson;

  TourAuth({this.userMasterID, this.authStatus, this.tourAuthorizationID, this.authorizedPerson});

  TourAuth.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    authStatus = json['authStatus'];
    tourAuthorizationID = json['tourAuthorizationID'];
    authorizedPerson = json['authorizedPerson'] != null ? CreateByUser.fromJson(json['authorizedPerson']) : null;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
  }
}
