class EditOrgAuthModel {
  Data? data;
  int? status;

  EditOrgAuthModel({this.data, this.status});

  EditOrgAuthModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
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
  String? createBy;
  String? createdAt;
  String? updatedAt;
  BranchMaster? branchMaster;
  Site? site;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;
  OrgAuthorizationType? orgAuthorizationType;
  List<int>? authorizedCompany;
  dynamic? companyMasterID;

  Data(
      {this.organizationAuthorizationID,
        this.orgAuthorizationTypeID,
        this.branchMasterID,
        this.siteID,
        this.authorizedByUserMasterId,
        this.authorizationCriteriaID,
        this.sequenceNo,
        this.status,
        this.createBy,
        this.createdAt,
        this.updatedAt,
        this.branchMaster,
        this.site,
        this.authorizationCriteriaMaster,
        this.orgAuthorizationType,
        this.authorizedCompany,
        this.companyMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    organizationAuthorizationID = json['organizationAuthorizationID'];
    orgAuthorizationTypeID = json['orgAuthorizationTypeID'];
    branchMasterID = json['branchMasterID'];
    siteID = json['siteID'];
    authorizedByUserMasterId = json['AuthorizedByUserMasterId']?.cast<int>();
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    sequenceNo = json['SequenceNo']?.cast<int>();
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
    authorizedCompany = json['authorizedCompany']?.cast<int>();
    companyMasterID = json['companyMasterID'];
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
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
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
    data['authorizedCompany'] = this.authorizedCompany;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class BranchMaster {
  String? branchName;
  int? branchMasterID;
  int? companyMasterID;

  BranchMaster({this.branchName, this.branchMasterID, this.companyMasterID});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
    branchMasterID = json['branchMasterID'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    data['branchMasterID'] = this.branchMasterID;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class Site {
  String? siteName;
  String? companyMasterID;

  Site({this.siteName, this.companyMasterID});

  Site.fromJson(Map<String, dynamic> json) {
    siteName = json['siteName'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['siteName'] = this.siteName;
    data['companyMasterID'] = this.companyMasterID;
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
