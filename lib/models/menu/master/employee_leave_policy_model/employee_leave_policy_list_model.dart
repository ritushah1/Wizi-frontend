class EmployeeLeavePolicyModel {
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  EmployeeLeavePolicyModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  EmployeeLeavePolicyModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    page = json['page'];
    pageSize = json['pageSize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['totalcount'] = this.totalcount;
    data['page'] = this.page;
    data['pageSize'] = this.pageSize;
    return data;
  }
}

class Data {
  int? id;
  String? leavePolicyName;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;
  CreatedByUser? createdByUser;
  CreatedByUser? updatedByUser;

  Data({
    this.id,
    this.leavePolicyName,
    this.companyMaster,
    this.createdByUser,
    this.updatedByUser,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    leavePolicyName = json['leavePolicyName'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    createdByUser = json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    updatedByUser = json['updatedByUser'] != null ? new CreatedByUser.fromJson(json['updatedByUser']) : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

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

class CreatedByUser {
  int? userMasterID;
  String? displayName;

  CreatedByUser({
    this.userMasterID,
    this.displayName,
  });

  CreatedByUser.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    return data;
  }
}
