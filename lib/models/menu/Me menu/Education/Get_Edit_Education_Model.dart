class GetEditEducationModel {
  int? status;
  Data? data;

  GetEditEducationModel({this.status, this.data});

  GetEditEducationModel.fromJson(Map<String, dynamic> json) {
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
  int? userEducationID;
  String? qualification;
  String? yearOfPassing;
  String? grade;
  String? percentageObtained;
  String? institute;
  String? university;
  int? status;
  String? createBy;
  String? createByIp;
  String? degree;
  int? verifyStatus;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;

  Data({
    this.userEducationID,
    this.qualification,
    this.yearOfPassing,
    this.grade,
    this.percentageObtained,
    this.institute,
    this.university,
    this.status,
    this.createBy,
    this.createByIp,
    this.degree,
    this.verifyStatus,
    this.createdAt,
    this.updatedAt,
    this.userMasterID,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userEducationID = json['userEducationID'];
    qualification = json['qualification'];
    yearOfPassing = json['yearOfPassing'];
    grade = json['grade'];
    percentageObtained = json['percentageObtained'];
    institute = json['institute'];
    university = json['university'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    degree = json['degree'];
    verifyStatus = json['verifyStatus'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userEducationID'] = this.userEducationID;
    data['qualification'] = this.qualification;
    data['yearOfPassing'] = this.yearOfPassing;
    data['grade'] = this.grade;
    data['percentageObtained'] = this.percentageObtained;
    data['institute'] = this.institute;
    data['university'] = this.university;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['degree'] = this.degree;
    data['verifyStatus'] = this.verifyStatus;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    return data;
  }
}
