class getDataAnnouncementModel {
  int? status;
  Data? data;

  getDataAnnouncementModel({this.status, this.data});

  getDataAnnouncementModel.fromJson(Map<String, dynamic> json) {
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
      this.status});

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
    return data;
  }
}
