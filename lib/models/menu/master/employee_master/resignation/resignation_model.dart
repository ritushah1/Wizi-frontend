class GetResignationModel {
  int? status;
  Data? data;

  GetResignationModel({this.status, this.data});

  GetResignationModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeJoiningDetailId;
  int? userMasterID;
  String? employeeCode;
  String? dob;
  String? joiningDate;
  String? noticePeriod;
  String? applicableDate;
  String? employment;
  UserMaster? userMaster;

  Data(
      {this.employeeJoiningDetailId,
        this.userMasterID,
        this.employeeCode,
        this.dob,
        this.joiningDate,
        this.noticePeriod,
        this.applicableDate,
        this.employment,
        this.userMaster});

  Data.fromJson(Map<String, dynamic> json) {
    employeeJoiningDetailId = json['employeeJoiningDetailId'];
    userMasterID = json['userMasterID'];
    employeeCode = json['employeeCode'];
    dob = json['dob'];
    joiningDate = json['joiningDate'];
    noticePeriod = json['noticePeriod'];
    applicableDate = json['applicableDate'];
    employment = json['employment'];
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeJoiningDetailId'] = this.employeeJoiningDetailId;
    data['userMasterID'] = this.userMasterID;
    data['employeeCode'] = this.employeeCode;
    data['dob'] = this.dob;
    data['joiningDate'] = this.joiningDate;
    data['noticePeriod'] = this.noticePeriod;
    data['applicableDate'] = this.applicableDate;
    data['employment'] = this.employment;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;
  String? gender;
  String? dob;
  String? maratialStatus;
  String? email;
  String? uniqueID;
  String? otherContactNumber;

  UserMaster(
      {this.userMasterID,
        this.displayName,
        this.userNumber,
        this.photo,
        this.companyMasterId,
        this.gender,
        this.dob,
        this.maratialStatus,
        this.email,
        this.uniqueID,
        this.otherContactNumber});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    gender = json['gender'];
    dob = json['dob'];
    maratialStatus = json['maratialStatus'];
    email = json['email'];
    uniqueID = json['uniqueID'];
    otherContactNumber = json['otherContactNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['companyMasterId'] = this.companyMasterId;
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['maratialStatus'] = this.maratialStatus;
    data['email'] = this.email;
    data['uniqueID'] = this.uniqueID;
    data['otherContactNumber'] = this.otherContactNumber;
    return data;
  }
}
