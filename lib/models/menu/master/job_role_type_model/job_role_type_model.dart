class JobRoleTypeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  JobRoleTypeModel({this.status, this.data, this.totalcount});

  JobRoleTypeModel.fromJson(Map<String, dynamic> json) {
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
  int? jobRoleClassificationID;
  int? companyMasterID;
  String? jobRoleClassificationName;
  String? jobRoleClassificationDescription;
  int? status;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;

  Data(
      {this.jobRoleClassificationID,
        this.companyMasterID,
        this.jobRoleClassificationName,
        this.jobRoleClassificationDescription,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    jobRoleClassificationID = json['jobRoleClassificationID'];
    companyMasterID = json['companyMasterID'];
    jobRoleClassificationName = json['jobRoleClassificationName'];
    jobRoleClassificationDescription = json['jobRoleClassificationDescription'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['jobRoleClassificationID'] = this.jobRoleClassificationID;
    data['companyMasterID'] = this.companyMasterID;
    data['jobRoleClassificationName'] = this.jobRoleClassificationName;
    data['jobRoleClassificationDescription'] =
        this.jobRoleClassificationDescription;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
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
