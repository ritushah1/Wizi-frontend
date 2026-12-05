class attendancePolicyModel {
  int? status;
  List<Data>? data;

  attendancePolicyModel({this.status, this.data});

  attendancePolicyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }
}

class Data {
  int? employeeAttendancePolicyID;
  int? userMasterID;
  int? attendancePolicyID;
  String? startDate;
  String? endDate;
  String? createdAt;
  String? updatedAt;
  AttendancePolicy? attendancePolicy;
  String? attendancepolicystatus;
  int? deleteshow;
  CreatedByUserDetails? createdByUserDetails;

  Data(
      {this.employeeAttendancePolicyID,
      this.userMasterID,
      this.attendancePolicyID,
      this.startDate,
      this.endDate,
      this.createdAt,
      this.updatedAt,
      this.attendancePolicy,
      this.createdByUserDetails,
      this.attendancepolicystatus,
      this.deleteshow});

  Data.fromJson(Map<String, dynamic> json) {
    employeeAttendancePolicyID = json['employeeAttendancePolicyID'];
    userMasterID = json['userMasterID'];
    attendancePolicyID = json['attendancePolicyID'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    attendancePolicy =
        json['attendancePolicy'] != null ? new AttendancePolicy.fromJson(json['attendancePolicy']) : null;
    attendancepolicystatus = json['attendancepolicystatus'];
    deleteshow = json['deleteshow'];
    createdByUserDetails =
        json['createdByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['createdByUserDetails']) : null;
  }
}

class AttendancePolicy {
  int? attendancePolicyID;
  String? attendancePolicyName;
  String? attnCorrPermission;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  AttendancePolicy(
      {this.attendancePolicyID,
      this.attendancePolicyName,
      this.attnCorrPermission,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails,
      this.updatedByUserDetails});

  AttendancePolicy.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicyName = json['attendancePolicyName'];
    attnCorrPermission = json['attnCorrPermission'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails =
        json['createdByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['createdByUserDetails']) : null;
    updatedByUserDetails =
        json['updatedByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails']) : null;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? firstName;
  dynamic middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUserDetails(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}
