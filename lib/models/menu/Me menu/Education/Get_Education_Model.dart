class GetEducationModel {
  int? status;
  List<Data>? data;

  GetEducationModel({this.status, this.data});

  GetEducationModel.fromJson(Map<String, dynamic> json) {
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
  int? userEducationID;
  String? qualification;
  String? yearOfPassing;
  String? grade;
  String? percentageObtained;
  String? institute;
  String? university;
  int? status;
  String? createBy;
  String? updateBy;
  String? rejectionRemarks;
  String? createByIp;
  String? updateByIp;
  String? degree;
  int? verifyStatus;
  String? verifyBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  UserMaster? userMaster;

  Data(
      {this.userEducationID,
      this.qualification,
      this.yearOfPassing,
      this.grade,
      this.percentageObtained,
      this.institute,
      this.university,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.degree,
      this.verifyStatus,
      this.rejectionRemarks,
      this.verifyBy,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
      this.userMaster});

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
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    degree = json['degree'];
    verifyStatus = json['verifyStatus'];
    rejectionRemarks = json['rejectionRemarks'] == null ? "" : json['rejectionRemarks'];
    verifyBy = json['verifyBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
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
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['degree'] = this.degree;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['verifyStatus'] = this.verifyStatus;
    data['verifyBy'] = this.verifyBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;

  UserMaster({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}
