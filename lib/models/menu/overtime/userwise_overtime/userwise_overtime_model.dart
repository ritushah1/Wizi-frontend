class UserwiseOvertimeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  UserwiseOvertimeModel({this.status, this.data, this.totalcount});

  UserwiseOvertimeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;

    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? overTimeID;
  String? companyMasterID;
  String? attendancePolicyID;
  String? userMasterID;
  String? overTimeDate;
  String? overTimeIn;
  String? overTimeOut;
  String? overTimeHourAndMin;
  String? updateTimeIn;
  String? updateTimeOut;
  String? updateOverTimeHourAndMin;
  int? authorizationRequired;
  String? createBy;
  String? createByIp;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterUserMasterID;
  String? userMasterFirstName;
  String? userMasterMiddleName;
  String? userMasterLastName;
  String? userMasterDisplayName;
  String? userMasterUserNumber;
  String? userMasterPhoto;
  String? userMasterCompanyMasterId;
  String? userMasterGender;
  String? userMasterDob;
  String? userMasterMaratialStatus;
  String? userMasterPhysicalDisability;
  String? userMasterAdmin;
  String? userMasterPassword;
  String? userMasterEmail;
  String? userMasterFirebaseToken;
  String? userMasterUniqueID;
  int? userMasterPasswordToken;
  int? userMasterStatus;
  String? userMasterCreateBy;
  String? userMasterUpdateBy;
  String? userMasterCreateByIp;
  String? userMasterUpdateByIp;
  String? userMasterFacePhoto;
  int? userMasterResetpassword;
  String? userMasterDeviceType;
  List<String>? userMasterUserFaces;
  String? userMasterOtherContactNumber;
  String? userMasterCreatedAt;
  String? userMasterUpdatedAt;
  int? userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId;
  String? userMasterEmployeeJoiningDetailsEmployeeCode;
  String? overtimehour;
  int? finalovertimehour;
  int? finalovertimemin;
  String? overtimeAmount;

  Data(
      {this.overTimeID,
      this.companyMasterID,
      this.attendancePolicyID,
      this.userMasterID,
      this.overTimeDate,
      this.overTimeIn,
      this.overTimeOut,
      this.overTimeHourAndMin,
      this.updateTimeIn,
      this.updateTimeOut,
      this.updateOverTimeHourAndMin,
      this.authorizationRequired,
      this.createBy,
      this.createByIp,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.userMasterUserMasterID,
      this.userMasterFirstName,
      this.userMasterMiddleName,
      this.userMasterLastName,
      this.userMasterDisplayName,
      this.userMasterUserNumber,
      this.userMasterPhoto,
      this.userMasterCompanyMasterId,
      this.userMasterGender,
      this.userMasterDob,
      this.userMasterMaratialStatus,
      this.userMasterPhysicalDisability,
      this.userMasterAdmin,
      this.userMasterPassword,
      this.userMasterEmail,
      this.userMasterFirebaseToken,
      this.userMasterUniqueID,
      this.userMasterPasswordToken,
      this.userMasterStatus,
      this.userMasterCreateBy,
      this.userMasterUpdateBy,
      this.userMasterCreateByIp,
      this.userMasterUpdateByIp,
      this.userMasterFacePhoto,
      this.userMasterResetpassword,
      this.userMasterDeviceType,
      this.userMasterUserFaces,
      this.userMasterOtherContactNumber,
      this.userMasterCreatedAt,
      this.userMasterUpdatedAt,
      this.userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId,
      this.userMasterEmployeeJoiningDetailsEmployeeCode,
      this.overtimehour,
      this.finalovertimehour,
      this.finalovertimemin,
      this.overtimeAmount});

  Data.fromJson(Map<String, dynamic> json) {
    overTimeID = json['OverTimeID'];
    companyMasterID = json['CompanyMasterID'];
    attendancePolicyID = json['AttendancePolicyID'];
    userMasterID = json['UserMasterID'];
    overTimeDate = json['OverTimeDate'];
    overTimeIn = json['OverTimeIn'];
    overTimeOut = json['OverTimeOut'];
    overTimeHourAndMin = json['OverTimeHourAndMin'];
    updateTimeIn = json['UpdateTimeIn'];
    updateTimeOut = json['UpdateTimeOut'];
    updateOverTimeHourAndMin = json['UpdateOverTimeHourAndMin'];
    authorizationRequired = json['AuthorizationRequired'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterUserMasterID = json['userMaster.userMasterID'];
    userMasterFirstName = json['userMaster.firstName'];
    userMasterMiddleName = json['userMaster.middleName'];
    userMasterLastName = json['userMaster.lastName'];
    userMasterDisplayName = json['userMaster.displayName'];
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterPhoto = json['userMaster.photo'];
    userMasterCompanyMasterId = json['userMaster.companyMasterId'];
    userMasterGender = json['userMaster.gender'];
    userMasterDob = json['userMaster.dob'];
    userMasterMaratialStatus = json['userMaster.maratialStatus'];
    userMasterPhysicalDisability = json['userMaster.physicalDisability'];
    userMasterAdmin = json['userMaster.admin'];
    userMasterPassword = json['userMaster.password'];
    userMasterEmail = json['userMaster.email'];
    userMasterFirebaseToken = json['userMaster.firebaseToken'];
    userMasterUniqueID = json['userMaster.uniqueID'];
    userMasterPasswordToken = json['userMaster.passwordToken'];
    userMasterStatus = json['userMaster.status'];
    userMasterCreateBy = json['userMaster.createBy'];
    userMasterUpdateBy = json['userMaster.updateBy'];
    userMasterCreateByIp = json['userMaster.createByIp'];
    userMasterUpdateByIp = json['userMaster.updateByIp'];
    userMasterFacePhoto = json['userMaster.facePhoto'];
    userMasterResetpassword = json['userMaster.resetpassword'];
    userMasterDeviceType = json['userMaster.deviceType'];
    userMasterUserFaces = json['userMaster.userFaces']?.cast<String>();
    userMasterOtherContactNumber = json['userMaster.otherContactNumber'];
    userMasterCreatedAt = json['userMaster.createdAt'];
    userMasterUpdatedAt = json['userMaster.updatedAt'];
    userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId =
        json['userMaster.employeeJoiningDetails.employeeJoiningDetailId'];
    userMasterEmployeeJoiningDetailsEmployeeCode =
        json['userMaster.employeeJoiningDetails.employeeCode'];
    overtimehour = json['overtimehour'];
    finalovertimehour = json['finalovertimehour'];
    finalovertimemin = json['finalovertimemin'];
    overtimeAmount = json['overtimeAmount'];
  }
}
