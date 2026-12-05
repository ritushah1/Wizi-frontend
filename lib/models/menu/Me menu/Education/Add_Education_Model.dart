class AddEducationModel {
  int? status;
  String? message;
  Data? data;

  AddEducationModel({this.status, this.message, this.data});

  AddEducationModel.fromJson(Map<String, dynamic> json) {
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
  int? userEducationID;
  int? userMasterID;
  String? qualification;
  String? yearOfPassing;
  String? grade;
  String? degree;
  String? percentageObtained;
  String? institute;
  String? university;
  String? createBy;
  String? createByIp;
  int? verifyStatus;
  String? updatedAt;
  String? createdAt;
  int? verifyBy;

  Data(
      {this.status,
      this.userEducationID,
      this.userMasterID,
      this.qualification,
      this.yearOfPassing,
      this.grade,
      this.degree,
      this.percentageObtained,
      this.institute,
      this.university,
      this.createBy,
      this.createByIp,
      this.verifyStatus,
      this.updatedAt,
      this.createdAt,
      this.verifyBy});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userEducationID = json['userEducationID'];
    userMasterID = json['userMasterID'];
    qualification = json['qualification'];
    yearOfPassing = json['yearOfPassing'];
    grade = json['grade'];
    degree = json['degree'];
    percentageObtained = json['percentageObtained'];
    institute = json['institute'];
    university = json['university'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    verifyStatus = json['verifyStatus'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    verifyBy = json['verifyBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['userEducationID'] = this.userEducationID;
    data['userMasterID'] = this.userMasterID;
    data['qualification'] = this.qualification;
    data['yearOfPassing'] = this.yearOfPassing;
    data['grade'] = this.grade;
    data['degree'] = this.degree;
    data['percentageObtained'] = this.percentageObtained;
    data['institute'] = this.institute;
    data['university'] = this.university;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['verifyStatus'] = this.verifyStatus;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['verifyBy'] = this.verifyBy;
    return data;
  }
}
