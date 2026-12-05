class AddFamilyModel {
  int? status;
  String? message;
  Data? data;

  AddFamilyModel({this.status, this.message, this.data});

  AddFamilyModel.fromJson(Map<String, dynamic> json) {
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
  int? userFamilyID;
  int? userMasterID;
  String? memberName;
  String? dob;
  String? gender;
  String? relation;
  String? contact;
  String? createBy;
  int? verifyStatus;
  int? nominee;
  int? percentForNominee;
  String? updatedAt;
  String? createdAt;
  String? verifyBy;

  Data(
      {this.status,
      this.userFamilyID,
      this.userMasterID,
      this.memberName,
      this.dob,
      this.gender,
      this.relation,
      this.contact,
      this.createBy,
      this.verifyStatus,
      this.nominee,
      this.percentForNominee,
      this.updatedAt,
      this.createdAt,
      this.verifyBy});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userFamilyID = json['userFamilyID'];
    userMasterID = json['userMasterID'];
    memberName = json['memberName'];
    dob = json['dob'];
    gender = json['gender'];
    relation = json['relation'];
    contact = json['contact'];
    createBy = json['createBy'];
    verifyStatus = json['verifyStatus'];
    nominee = json['nominee'];
    percentForNominee = json['percentForNominee'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    verifyBy = json['verifyBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['userFamilyID'] = this.userFamilyID;
    data['userMasterID'] = this.userMasterID;
    data['memberName'] = this.memberName;
    data['dob'] = this.dob;
    data['gender'] = this.gender;
    data['relation'] = this.relation;
    data['contact'] = this.contact;
    data['createBy'] = this.createBy;
    data['verifyStatus'] = this.verifyStatus;
    data['nominee'] = this.nominee;
    data['percentForNominee'] = this.percentForNominee;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['verifyBy'] = this.verifyBy;
    return data;
  }
}
