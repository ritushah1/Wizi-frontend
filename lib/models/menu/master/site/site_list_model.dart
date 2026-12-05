class SiteListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SiteListModel({this.status, this.data, this.totalcount});

  SiteListModel.fromJson(Map<String, dynamic> json) {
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
  String? siteID;
  String? siteName;
  String? siteCode;
  String? branchMasterID;
  String? companyMasterID;
  CreatedByUserDetails? createdByUserDetails;
  CompanyMaster? companyMaster;
  BranchMaster? branchMaster;

  Data(
      {this.siteID,
        this.siteName,
        this.siteCode,
        this.branchMasterID,
        this.companyMasterID,
        this.createdByUserDetails,
        this.companyMaster,
        this.branchMaster});

  Data.fromJson(Map<String, dynamic> json) {
    siteID = json['siteID'];
    siteName = json['siteName'];
    siteCode = json['siteCode'];
    branchMasterID = json['branchMasterID'];
    companyMasterID = json['companyMasterID'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['siteID'] = this.siteID;
    data['siteName'] = this.siteName;
    data['siteCode'] = this.siteCode;
    data['branchMasterID'] = this.branchMasterID;
    data['companyMasterID'] = this.companyMasterID;
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUserDetails(
      {this.userMasterID,
        this.displayName,
        this.companyMasterId,
        this.email,
        this.userNumber,
        this.photo});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster(
      {this.companyMasterID,
        this.companyName});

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

class BranchMaster {
  int? branchMasterID;
  String? branchName;
  String? branchCode;

  BranchMaster({this.branchMasterID, this.branchName, this.branchCode});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
    branchName = json['branchName'];
    branchCode = json['branchCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchMasterID'] = this.branchMasterID;
    data['branchName'] = this.branchName;
    data['branchCode'] = this.branchCode;
    return data;
  }
}
