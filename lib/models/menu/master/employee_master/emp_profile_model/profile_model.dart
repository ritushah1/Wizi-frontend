class ProfileUserListModelForEDITProfilePage {
  int? status;
  Data? data;

  ProfileUserListModelForEDITProfilePage({this.status, this.data});

  ProfileUserListModelForEDITProfilePage.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;
  String? gender;
  String? dob;
  String? maratialStatus;
  String? physicalDisability;
  String? admin;
  String? password;
  String? email;
  List<String>? userFaces;
  String? otherContactNumber;
  int? isPhotoLock;
  String? userNumberCountryMasterID;
  String? companyMasterCompanyName;
  String? userNamePrefix;
  String? cugNumber;
  String? officalEmail;
  String? skillCategory;

  Data({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
    this.photo,
    this.companyMasterId,
    this.gender,
    this.dob,
    this.maratialStatus,
    this.physicalDisability,
    this.admin,
    this.password,
    this.email,
    this.userFaces,
    this.otherContactNumber,
    this.companyMasterCompanyName,
    this.userNamePrefix,
    this.isPhotoLock,
    this.userNumberCountryMasterID,
    this.cugNumber,
    this.officalEmail,
    this.skillCategory,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    gender = json['gender'];
    dob = json['dob'];
    maratialStatus = json['maratialStatus'];
    physicalDisability = json['physicalDisability'];
    admin = json['admin'];
    password = json['password'];
    userFaces = json['userFaces'] != null ? json['userFaces']?.cast<String>() : [];
    email = json['email'];
    otherContactNumber = json['otherContactNumber'];
    isPhotoLock = json['isPhotoLock'];
    userNumberCountryMasterID = json['userNumberCountryMasterID'];
    cugNumber = json['cugNumber'];
    officalEmail = json['officalEmail'];
    userNamePrefix = json['userNamePrefix'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    skillCategory = json['skillCategory'];
  }
}
