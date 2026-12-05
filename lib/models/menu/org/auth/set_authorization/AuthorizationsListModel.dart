class AuthorizationsListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AuthorizationsListModel({this.status, this.data, this.totalcount});

  AuthorizationsListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  String? authorizationDetailsId;
  String? authorizationMasterID;
  String? userMasterID;
  List<int>? authorizedByUserMasterId;
  String? authorizationCriteriaID;
  int? status;
  int? companyMasterID;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  CompanyMaster? companyMaster;
  AuthorizationMaster? authorizationMaster;
  String? authorizedPersonName;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  Data(
      {this.authorizationDetailsId,
      this.authorizationMasterID,
      this.userMasterID,
      this.authorizedByUserMasterId,
      this.authorizationCriteriaID,
      this.status,
      this.companyMasterID,
        this.createdAt,
        this.updatedAt,
      this.userMaster,
      this.authorizationCriteriaMaster,
      this.companyMaster,
      this.authorizationMaster,
      this.createdByUserDetails,
      this.updatedByUserDetails,
      this.authorizedPersonName});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationDetailsId = json['AuthorizationDetailsId'];
    authorizationMasterID = json['AuthorizationMasterID'];
    userMasterID = json['userMasterID'];
    authorizedByUserMasterId = json['AuthorizedByUserMasterId']?.cast<int>();
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(
            json['AuthorizationCriteriaMaster'])
        : null;
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    authorizationMaster = json['authorizationMaster'] != null
        ? new AuthorizationMaster.fromJson(json['authorizationMaster'])
        : null;
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
    authorizedPersonName = json['AuthorizedPersonName'];
  }
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;

  UserMaster({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteriaID;
  String? authorizationCriteria;
  int? status;
  dynamic createBy;
  dynamic updateBy;
  dynamic createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;

  AuthorizationCriteriaMaster(
      {this.authorizationCriteriaID,
      this.authorizationCriteria,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    authorizationCriteria = json['AuthorizationCriteria'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class AuthorizationMaster {
  int? authorizationMasterID;
  String? authorizationMasterName;
  int? status;
  String? createBy;

  AuthorizationMaster({
    this.authorizationMasterID,
    this.authorizationMasterName,
    this.status,
    this.createBy,
  });

  AuthorizationMaster.fromJson(Map<String, dynamic> json) {
    authorizationMasterID = json['authorizationMasterID'];
    authorizationMasterName = json['authorizationMasterName'];
    status = json['status'];
    createBy = json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authorizationMasterID'] = this.authorizationMasterID;
    data['authorizationMasterName'] = this.authorizationMasterName;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? firstName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUserDetails(
      {this.userMasterID,
      this.firstName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}
