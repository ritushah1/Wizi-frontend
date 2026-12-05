class EditFamilyModel {
  int? status;
  Data? data;

  EditFamilyModel({this.status, this.data});

  EditFamilyModel.fromJson(Map<String, dynamic> json) {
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
  int? userFamilyID;
  String? memberName;
  String? dob;
  String? gender;
  String? relation;
  String? contact;
  int? status;
  String? createBy;
  String? updateBy;
  int? verifyStatus;
  dynamic verifyBy;
  int? nominee;
  int? percentForNominee;
  String? rejectionRemarks;
  String? aadhaarNumber;
  String? aadhaarFront;
  String? aadhaarBack;
  String? relationAttachment;
  int? userMasterID;

  Data({
    this.userFamilyID,
    this.memberName,
    this.dob,
    this.gender,
    this.relation,
    this.contact,
    this.status,
    this.createBy,
    this.updateBy,
    this.verifyStatus,
    this.verifyBy,
    this.nominee,
    this.percentForNominee,
    this.rejectionRemarks,
    this.aadhaarNumber,
    this.aadhaarFront,
    this.aadhaarBack,
    this.relationAttachment,
    this.userMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userFamilyID = json['userFamilyID'] != null ? int.tryParse(json['userFamilyID'].toString()) : null;
    memberName = json['memberName'];
    dob = json['dob'];
    gender = json['gender'];
    relation = json['relation'];
    contact = json['contact'];
    status = json['status'] != null ? int.tryParse(json['status'].toString()) : null;
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy']?.toString();
    verifyStatus = json['verifyStatus'] != null ? int.tryParse(json['verifyStatus'].toString()) : null;
    verifyBy = json['verifyBy'];
    nominee = json['nominee'] != null ? int.tryParse(json['nominee'].toString()) : null;
    percentForNominee = json['percentForNominee'] != null ? int.tryParse(json['percentForNominee'].toString()) : null;
    rejectionRemarks = json['rejectionRemarks'];
    aadhaarNumber = json['aadhaarNumber'];
    aadhaarFront = json['aadhaarFront'];
    aadhaarBack = json['aadhaarBack'];
    relationAttachment = json['relationAttachment'];
    userMasterID = json['userMasterID'] != null ? int.tryParse(json['userMasterID'].toString()) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userFamilyID'] = this.userFamilyID;
    data['memberName'] = this.memberName;
    data['dob'] = this.dob;
    data['gender'] = this.gender;
    data['relation'] = this.relation;
    data['contact'] = this.contact;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['verifyStatus'] = this.verifyStatus;
    data['verifyBy'] = this.verifyBy;
    data['nominee'] = this.nominee;
    data['percentForNominee'] = this.percentForNominee;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['aadhaarNumber'] = this.aadhaarNumber;
    data['aadhaarFront'] = this.aadhaarFront;
    data['aadhaarBack'] = this.aadhaarBack;
    data['relationAttachment'] = this.relationAttachment;
    data['userMasterID'] = this.userMasterID;
    return data;
  }
}
