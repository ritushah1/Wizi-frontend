class GetExperienceModel {
  int? status;
  List<Data>? data;

  GetExperienceModel({this.status, this.data});

  GetExperienceModel.fromJson(Map<String, dynamic> json) {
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
  int? userExperienceID;
  String? designation;
  String? fromDate;
  String? toDate;
  String? organization;
  List<String>? roleRespo;
  String? createBy;
  String? rejectionRemarks;
  int? verifyStatus;
  String? verifyBy;

  Data({
    this.userExperienceID,
    this.designation,
    this.fromDate,
    this.toDate,
    this.organization,
    this.roleRespo,
    this.rejectionRemarks,
    this.createBy,
    this.verifyStatus,
    this.verifyBy,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userExperienceID = json['userExperienceID'];
    designation = json['designation'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    organization = json['organization'];
    roleRespo = json['roleRespo']?.cast<String>();
    createBy = json['createBy'];
    rejectionRemarks = json['rejectionRemarks'] == null ? "" : json['rejectionRemarks'];
    verifyStatus = json['verifyStatus'];
    verifyBy = json['verifyBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExperienceID'] = this.userExperienceID;
    data['designation'] = this.designation;
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
    data['organization'] = this.organization;
    data['roleRespo'] = this.roleRespo;
    data['createBy'] = this.createBy;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['verifyStatus'] = this.verifyStatus;
    data['verifyBy'] = this.verifyBy;
    return data;
  }
}
