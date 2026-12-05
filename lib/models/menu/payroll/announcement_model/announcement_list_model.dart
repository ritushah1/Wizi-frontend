class AnnouncementListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AnnouncementListModel({this.status, this.data, this.totalcount});

  AnnouncementListModel.fromJson(Map<String, dynamic> json) {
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
  int? announcementID;
  String? announcement;
  String? attachment;
  int? companyMasterID;
  int? branchMasterID;
  int? designationId;
  int? departmentId;
  String? gender;
  String? announcementDate;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;

  Data(
      {this.announcementID,
      this.announcement,
      this.attachment,
      this.companyMasterID,
      this.branchMasterID,
      this.designationId,
      this.departmentId,
      this.gender,
      this.announcementDate,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    announcementID = json['announcementID'];
    announcement = json['announcement'];
    attachment = json['attachment'];
    companyMasterID = json['companyMasterID'];
    branchMasterID = json['branchMasterID'];
    designationId = json['designationId'];
    departmentId = json['departmentId'];
    gender = json['gender'];
    announcementDate = json['announcementDate'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['announcementID'] = this.announcementID;
    data['announcement'] = this.announcement;
    data['attachment'] = this.attachment;
    data['companyMasterID'] = this.companyMasterID;
    data['branchMasterID'] = this.branchMasterID;
    data['designationId'] = this.designationId;
    data['departmentId'] = this.departmentId;
    data['gender'] = this.gender;
    data['announcementDate'] = this.announcementDate;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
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
