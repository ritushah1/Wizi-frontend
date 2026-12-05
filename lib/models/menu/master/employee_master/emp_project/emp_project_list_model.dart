class EmpProjectListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EmpProjectListModel({this.status, this.data, this.totalcount});

  EmpProjectListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  bool isSelected = false;
  String? projectID;
  String? projectName;
  dynamic displayId;
  String? shortName;
  String? projectDescription;
  dynamic deactiveDate;
  int? status;
  String? branchMasterID;
  String? siteID;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  CompanyMaster? companyMaster;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;
  Site? site;
  BranchMaster? branchMaster;

  Data(
      {this.projectID,
      this.projectName,
      this.displayId,
      this.shortName,
      this.projectDescription,
      this.deactiveDate,
      this.status,
      this.branchMasterID,
      this.siteID,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMaster,
      this.createdByUserDetails,
      this.updatedByUserDetails,
      this.site,
      this.branchMaster});

  Data.fromJson(Map<String, dynamic> json) {
    projectID = json['projectID'];
    projectName = json['projectName'];
    displayId = json['display_id'];
    shortName = json['short_name'];
    projectDescription = json['projectDescription'];
    deactiveDate = json['deactiveDate'];
    status = json['status'];
    branchMasterID = json['branchMasterID'];
    siteID = json['siteID'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
    site = json['site'] != null ? new Site.fromJson(json['site']) : null;
    branchMaster =
        json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['projectID'] = this.projectID;
    data['projectName'] = this.projectName;
    data['display_id'] = this.displayId;
    data['short_name'] = this.shortName;
    data['projectDescription'] = this.projectDescription;
    data['deactiveDate'] = this.deactiveDate;
    data['status'] = this.status;
    data['branchMasterID'] = this.branchMasterID;
    data['siteID'] = this.siteID;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    if (this.updatedByUserDetails != null) {
      data['updatedByUserDetails'] = this.updatedByUserDetails!.toJson();
    }
    if (this.site != null) {
      data['site'] = this.site!.toJson();
    }
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyLogo;
  String? fileUploadType;

  CompanyMaster({this.companyMasterID, this.companyName, this.companyLogo, this.fileUploadType});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyLogo = json['companyLogo'];
    fileUploadType = json['fileUploadType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyLogo'] = this.companyLogo;
    data['fileUploadType'] = this.fileUploadType;
    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUserDetails(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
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
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}

class Site {
  String? siteID;
  String? siteName;
  String? siteCode;
  String? branchMasterID;
  String? companyMasterID;

  Site({this.siteID, this.siteName, this.siteCode, this.branchMasterID, this.companyMasterID});

  Site.fromJson(Map<String, dynamic> json) {
    siteID = json['siteID'];
    siteName = json['siteName'];
    siteCode = json['siteCode'];
    branchMasterID = json['branchMasterID'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['siteID'] = this.siteID;
    data['siteName'] = this.siteName;
    data['siteCode'] = this.siteCode;
    data['branchMasterID'] = this.branchMasterID;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class BranchMaster {
  int? branchMasterID;
  String? branchName;

  BranchMaster({this.branchMasterID, this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    return data;
  }
}
