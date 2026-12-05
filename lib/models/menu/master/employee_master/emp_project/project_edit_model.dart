class EditProjectModel {
  int? status;
  Data? data;

  EditProjectModel({this.status, this.data});

  EditProjectModel.fromJson(Map<String, dynamic> json) {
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
  String? projectID;
  String? projectName;
  String? displayId;
  String? shortName;
  String? projectDescription;
  int? status;
  String? branchMasterID;
  String? siteID;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  CompanyMaster? companyMaster;

  Data(
      {this.projectID,
      this.projectName,
      this.displayId,
      this.shortName,
      this.projectDescription,
      this.status,
      this.branchMasterID,
      this.siteID,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    projectID = json['projectID'];
    projectName = json['projectName'];
    displayId = json['display_id'];
    shortName = json['short_name'];
    projectDescription = json['projectDescription'];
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
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['projectID'] = this.projectID;
    data['projectName'] = this.projectName;
    data['display_id'] = this.displayId;
    data['short_name'] = this.shortName;
    data['projectDescription'] = this.projectDescription;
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
    return data;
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
