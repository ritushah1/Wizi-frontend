class AddSkillsModel {
  int? status;
  String? message;
  Data? data;

  AddSkillsModel({this.status, this.message, this.data});

  AddSkillsModel.fromJson(Map<String, dynamic> json) {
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
  int? userSkillsID;
  int? userMasterID;
  String? type;
  String? details;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.userSkillsID,
    this.userMasterID,
    this.type,
    this.details,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userSkillsID = json['userSkillsID'];
    userMasterID = json['userMasterID'];
    type = json['type'];
    details = json['details'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['userSkillsID'] = this.userSkillsID;
    data['userMasterID'] = this.userMasterID;
    data['type'] = this.type;
    data['details'] = this.details;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;

    return data;
  }
}
