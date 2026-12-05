class AddExperienceModel {
  int? status;
  String? message;
  Data? data;

  AddExperienceModel({this.status, this.message, this.data});

  AddExperienceModel.fromJson(Map<String, dynamic> json) {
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
  int? userExperienceID;
  int? userMasterID;
  String? designation;
  String? fromDate;
  String? toDate;
  String? organization;
  List<String>? roleRespo;
  String? createBy;
  int? verifyStatus;
  String? updatedAt;
  String? createdAt;
  String? verifyBy;

  Data(
      {this.status,
      this.userExperienceID,
      this.userMasterID,
      this.designation,
      this.fromDate,
      this.toDate,
      this.organization,
      this.roleRespo,
      this.createBy,
      this.verifyStatus,
      this.updatedAt,
      this.createdAt,
      this.verifyBy});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userExperienceID = json['userExperienceID'];
    userMasterID = json['userMasterID'];
    designation = json['designation'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    organization = json['organization'];
    roleRespo = json['roleRespo']?.cast<String>();
    createBy = json['createBy'];
    verifyStatus = json['verifyStatus'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    verifyBy = json['verifyBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['userExperienceID'] = this.userExperienceID;
    data['userMasterID'] = this.userMasterID;
    data['designation'] = this.designation;
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
    data['organization'] = this.organization;
    data['roleRespo'] = this.roleRespo;
    data['createBy'] = this.createBy;
    data['verifyStatus'] = this.verifyStatus;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['verifyBy'] = this.verifyBy;
    return data;
  }
}
