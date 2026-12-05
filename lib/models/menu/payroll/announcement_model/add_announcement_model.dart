class AddAnnouncementModel {
  int? status;
  String? message;
  Data? data;

  AddAnnouncementModel({this.status, this.message, this.data});

  AddAnnouncementModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  int? announcementID;
  String? announcement;
  String? announcementDate;
  String? attachment;
  int? companyMasterID;
  int? branchMasterID;
  int? designationId;
  int? departmentId;
  String? gender;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.announcementID,
    this.announcement,
    this.announcementDate,
    this.attachment,
    this.companyMasterID,
    this.branchMasterID,
    this.designationId,
    this.departmentId,
    this.gender,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    announcementID = json['announcementID'];
    announcement = json['announcement'];
    announcementDate = json['announcementDate'];
    attachment = json['attachment'];
    companyMasterID = json['companyMasterID'];
    branchMasterID = json['branchMasterID'];
    designationId = json['designationId'];
    departmentId = json['departmentId'];
    gender = json['gender'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['announcementID'] = this.announcementID;
    data['announcement'] = this.announcement;
    data['announcementDate'] = this.announcementDate;
    data['attachment'] = this.attachment;
    data['companyMasterID'] = this.companyMasterID;
    data['branchMasterID'] = this.branchMasterID;
    data['designationId'] = this.designationId;
    data['departmentId'] = this.departmentId;
    data['gender'] = this.gender;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
