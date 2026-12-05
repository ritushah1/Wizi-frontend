class SetAuthOrgListModel {
  List<Data>? data;
  int? totalcount;
  int? status;

  SetAuthOrgListModel({this.data, this.totalcount, this.status});

  SetAuthOrgListModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? organizationAuthorizationID;
  String? orgAuthorizationTypeID;
  String? branchMasterID;
  String? siteID;
  List<int>? authorizedByUserMasterId;
  String? authorizationCriteriaID;
  List<int>? sequenceNo;
  int? status;
  BranchMaster? branchMaster;
  Site? site;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  OrgAuthorizationType? orgAuthorizationType;
  CreatedBy? createdBy;
  CreatedBy? updatedBy;

  Data(
      {this.organizationAuthorizationID,
        this.orgAuthorizationTypeID,
        this.branchMasterID,
        this.siteID,
        this.authorizedByUserMasterId,
        this.authorizationCriteriaID,
        this.sequenceNo,
        this.status,
        this.branchMaster,
        this.site,
        this.authorizationCriteriaMaster,
        this.orgAuthorizationType,
        this.createdBy,
        this.updatedBy});

  Data.fromJson(Map<String, dynamic> json) {
    organizationAuthorizationID = json['organizationAuthorizationID'];
    orgAuthorizationTypeID = json['orgAuthorizationTypeID'];
    branchMasterID = json['branchMasterID'];
    siteID = json['siteID'];
    authorizedByUserMasterId = json['AuthorizedByUserMasterId']?.cast<int>();
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    sequenceNo = json['SequenceNo']?.cast<int>();
    status = json['status'];
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
    site = json['site'] != null ? new Site.fromJson(json['site']) : null;
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(
        json['AuthorizationCriteriaMaster'])
        : null;
    orgAuthorizationType = json['orgAuthorizationType'] != null
        ? new OrgAuthorizationType.fromJson(json['orgAuthorizationType'])
        : null;
    createdBy = json['createdBy'] != null
        ? new CreatedBy.fromJson(json['createdBy'])
        : null;
    updatedBy = json['updatedBy'] != null
        ? new CreatedBy.fromJson(json['updatedBy'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['organizationAuthorizationID'] = this.organizationAuthorizationID;
    data['orgAuthorizationTypeID'] = this.orgAuthorizationTypeID;
    data['branchMasterID'] = this.branchMasterID;
    data['siteID'] = this.siteID;
    data['AuthorizedByUserMasterId'] = this.authorizedByUserMasterId;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    data['SequenceNo'] = this.sequenceNo;
    data['status'] = this.status;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    if (this.site != null) {
      data['site'] = this.site!.toJson();
    }
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] =
          this.authorizationCriteriaMaster!.toJson();
    }
    if (this.orgAuthorizationType != null) {
      data['orgAuthorizationType'] = this.orgAuthorizationType!.toJson();
    }
    if (this.createdBy != null) {
      data['createdBy'] = this.createdBy!.toJson();
    }
    if (this.updatedBy != null) {
      data['updatedBy'] = this.updatedBy!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;
  int? branchMasterID;
  int? companyMasterID;
  CompanyMaster? companyMaster;

  BranchMaster(
      {this.branchName,
        this.branchMasterID,
        this.companyMasterID,
        this.companyMaster});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
    branchMasterID = json['branchMasterID'];
    companyMasterID = json['companyMasterID'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    data['branchMasterID'] = this.branchMasterID;
    data['companyMasterID'] = this.companyMasterID;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}

class Site {
  String? siteName;
  String? siteID;

  Site({this.siteName, this.siteID});

  Site.fromJson(Map<String, dynamic> json) {
    siteName = json['siteName'];
    siteID = json['siteID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['siteName'] = this.siteName;
    data['siteID'] = this.siteID;
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;
  String? authorizationCriteriaID;

  AuthorizationCriteriaMaster(
      {this.authorizationCriteria, this.authorizationCriteriaID});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    return data;
  }
}

class OrgAuthorizationType {
  String? orgAuthorizationType;
  int? orgAuthorizationTypeID;

  OrgAuthorizationType(
      {this.orgAuthorizationType, this.orgAuthorizationTypeID});

  OrgAuthorizationType.fromJson(Map<String, dynamic> json) {
    orgAuthorizationType = json['orgAuthorizationType'];
    orgAuthorizationTypeID = json['orgAuthorizationTypeID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['orgAuthorizationType'] = this.orgAuthorizationType;
    data['orgAuthorizationTypeID'] = this.orgAuthorizationTypeID;
    return data;
  }
}

class CreatedBy {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;

  CreatedBy(
      {this.userMasterID,
        this.displayName,
        this.companyMasterId,
        this.email,
        this.userNumber,
        this.photo,
        this.firebaseToken,
        this.deviceType});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firebaseToken = json['firebaseToken'];
    deviceType = json['deviceType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['firebaseToken'] = this.firebaseToken;
    data['deviceType'] = this.deviceType;
    return data;
  }
}
