class TwoFactorModel {
  int? status;
  String? uri;
  String? secretKey;
  Data? data;

  TwoFactorModel({this.status, this.uri, this.secretKey, this.data});

  TwoFactorModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    uri = json['uri'];
    secretKey = json['secretKey'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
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
  dynamic gender;
  dynamic dob;
  dynamic maratialStatus;
  String? physicalDisability;
  dynamic isonBoarding;
  String? admin;
  String? password;
  dynamic email;
  String? firebaseToken;
  String? uniqueID;
  int? passwordToken;
  dynamic passwordTokenExpiry;
  dynamic passwordTokenVerification;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  dynamic facePhoto;
  dynamic facePhotoArray;
  dynamic deactiveDate;
  int? resetpassword;
  String? deviceType;
  dynamic userFaces;
  dynamic otherContactNumber;
  int? isPhotoLock;
  String? userNumberCountryMasterID;
  dynamic localFName;
  dynamic localMName;
  dynamic localLName;
  dynamic localDisplayName;
  dynamic isFNF;
  dynamic fnfMonth;
  int? isOnline;
  dynamic cugNumber;
  dynamic officalEmail;
  dynamic deactiveRemarks;
  dynamic userNamePrefix;
  dynamic accountID;
  dynamic timezoneID;
  int? passChangedCount;
  dynamic otpDate;
  int? forgotPasswordCount;
  dynamic secretKey;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;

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
    this.isonBoarding,
    this.admin,
    this.password,
    this.email,
    this.firebaseToken,
    this.uniqueID,
    this.passwordToken,
    this.passwordTokenExpiry,
    this.passwordTokenVerification,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.facePhoto,
    this.facePhotoArray,
    this.deactiveDate,
    this.resetpassword,
    this.deviceType,
    this.userFaces,
    this.otherContactNumber,
    this.isPhotoLock,
    this.userNumberCountryMasterID,
    this.localFName,
    this.localMName,
    this.localLName,
    this.localDisplayName,
    this.isFNF,
    this.fnfMonth,
    this.isOnline,
    this.cugNumber,
    this.officalEmail,
    this.deactiveRemarks,
    this.userNamePrefix,
    this.accountID,
    this.timezoneID,
    this.passChangedCount,
    this.otpDate,
    this.forgotPasswordCount,
    this.secretKey,
    this.createdAt,
    this.updatedAt,
    this.companyMaster,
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
    isonBoarding = json['isonBoarding'];
    admin = json['admin'];
    password = json['password'];
    email = json['email'];
    firebaseToken = json['firebaseToken'];
    uniqueID = json['uniqueID'];
    passwordToken = json['passwordToken'];
    passwordTokenExpiry = json['passwordTokenExpiry'];
    passwordTokenVerification = json['passwordTokenVerification'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    facePhoto = json['facePhoto'];
    facePhotoArray = json['facePhotoArray'];
    deactiveDate = json['deactiveDate'];
    resetpassword = json['resetpassword'];
    deviceType = json['deviceType'];
    userFaces = json['userFaces'];
    otherContactNumber = json['otherContactNumber'];
    isPhotoLock = json['isPhotoLock'];
    userNumberCountryMasterID = json['userNumberCountryMasterID'];
    localFName = json['localFName'];
    localMName = json['localMName'];
    localLName = json['localLName'];
    localDisplayName = json['localDisplayName'];
    isFNF = json['isFNF'];
    fnfMonth = json['fnfMonth'];
    isOnline = json['isOnline'];
    cugNumber = json['cugNumber'];
    officalEmail = json['officalEmail'];
    deactiveRemarks = json['deactiveRemarks'];
    userNamePrefix = json['userNamePrefix'];
    accountID = json['AccountID'];
    timezoneID = json['timezoneID'];
    passChangedCount = json['passChangedCount'];
    otpDate = json['otpDate'];
    forgotPasswordCount = json['forgotPasswordCount'];
    secretKey = json['secretKey'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null
        ? CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }
}
