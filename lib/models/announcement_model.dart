class AnnouncementModel {
  int? status;
  String? message;
  List<Announcement>? data;
  int? totalcount;

  AnnouncementModel({this.status, this.message, this.data, this.totalcount});

  AnnouncementModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Announcement>[];
      json['data'].forEach((v) {
        data!.add(Announcement.fromJson(v));
      });
      totalcount = json['totalcount'];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Announcement {
  int? announcementID;
  String? announcement;
  String? attachment;
  int? companyMasterID;
  String? announcementDate;
  int? status;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;

  Announcement(
      {this.announcementID,
      this.announcement,
      this.attachment,
      this.companyMasterID,
      this.announcementDate,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt});

  Announcement.fromJson(Map<String, dynamic> json) {
    announcementID = json['announcementID'];
    announcement = json['announcement'];
    attachment = json['attachment'];
    companyMasterID = json['companyMasterID'];
    announcementDate = json['announcementDate'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['announcementID'] = announcementID;
    data['announcement'] = announcement;
    data['attachment'] = this.attachment;
    data['companyMasterID'] = companyMasterID;
    data['announcementDate'] = announcementDate;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
