class GetFamilyModel {
  int? status;
  List<Data>? data;

  GetFamilyModel({this.status, this.data});

  GetFamilyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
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
  String? createBy;
  int? verifyStatus;
  dynamic verifyBy;
  int? nominee;
  int? percentForNominee;
  String? rejectionRemarks;
  String? aadhaarNumber;
  String? aadhaarFront;
  String? aadhaarBack;
  String? relationAttachment;

  Data({
    this.userFamilyID,
    this.memberName,
    this.dob,
    this.gender,
    this.relation,
    this.contact,
    this.createBy,
    this.verifyStatus,
    this.verifyBy,
    this.nominee,
    this.percentForNominee,
    this.rejectionRemarks,
    this.aadhaarNumber,
    this.aadhaarFront,
    this.aadhaarBack,
    this.relationAttachment,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userFamilyID = json['userFamilyID'];
    memberName = json['memberName'];
    dob = json['dob'];
    gender = json['gender'];
    relation = json['relation'];
    contact = json['contact'];
    createBy = json['createBy'];
    verifyStatus = json['verifyStatus'];
    verifyBy = json['verifyBy'];
    nominee = json['nominee'];
    percentForNominee = json['percentForNominee'];
    rejectionRemarks = json['rejectionRemarks'] == null ? "" : json['rejectionRemarks'];
    aadhaarNumber = json['aadhaarNumber'];
    aadhaarFront = json['aadhaarFront'];
    aadhaarBack = json['aadhaarBack'];
    relationAttachment = json['relationAttachment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userFamilyID'] = this.userFamilyID;
    data['memberName'] = this.memberName;
    data['dob'] = this.dob;
    data['gender'] = this.gender;
    data['relation'] = this.relation;
    data['contact'] = this.contact;
    data['createBy'] = this.createBy;
    data['verifyStatus'] = this.verifyStatus;
    data['verifyBy'] = this.verifyBy;
    data['nominee'] = this.nominee;
    data['percentForNominee'] = this.percentForNominee;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['aadhaarNumber'] = this.aadhaarNumber;
    data['aadhaarFront'] = this.aadhaarFront;
    data['aadhaarBack'] = this.aadhaarBack;
    data['relationAttachment'] = this.relationAttachment;
    return data;
  }
}
