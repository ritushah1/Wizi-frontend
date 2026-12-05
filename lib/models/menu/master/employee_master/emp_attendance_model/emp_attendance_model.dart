class EmpAttendanceBonusModel {
  int? status;
  List<Data>? data;

  EmpAttendanceBonusModel({this.status, this.data});

  EmpAttendanceBonusModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeAttendanceBonusID;
  int? userMasterID;
  int? attendanceBonusPolicyId;
  String? startDate;
  String? endDate;
  int? status;
  AttendanceBonusPolicy? attendanceBonusPolicy;
  String? attendancebonuspolicystatus;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;

  Data(
      {this.employeeAttendanceBonusID,
      this.userMasterID,
      this.attendanceBonusPolicyId,
      this.startDate,
      this.endDate,
      this.status,
        this.createdAt,
        this.updatedAt,
        this.createdByUserDetails,
      this.attendanceBonusPolicy,
      this.attendancebonuspolicystatus});

  Data.fromJson(Map<String, dynamic> json) {
    employeeAttendanceBonusID = json['employeeAttendanceBonusID'];
    userMasterID = json['userMasterID'];
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    attendanceBonusPolicy = json['attendanceBonusPolicy'] != null
        ? new AttendanceBonusPolicy.fromJson(json['attendanceBonusPolicy'])
        : null;
    attendancebonuspolicystatus = json['attendancebonuspolicystatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeAttendanceBonusID'] = this.employeeAttendanceBonusID;
    data['userMasterID'] = this.userMasterID;
    data['attendanceBonusPolicyId'] = this.attendanceBonusPolicyId;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    if (this.attendanceBonusPolicy != null) {
      data['attendanceBonusPolicy'] = this.attendanceBonusPolicy!.toJson();
    }
    data['attendancebonuspolicystatus'] = this.attendancebonuspolicystatus;
    return data;
  }
}

class AttendanceBonusPolicy {
  int? attendanceBonusPolicyId;
  int? companyMasterID;
  String? attendanceBonusPolicyName;
  bool? setNoattendanceBonusPolicy;
  String? setPresentDay;
  int? noofPrentDay;
  String? attendanceBonustype;
  String? attendanceBonusAmount;
  int? status;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;


  AttendanceBonusPolicy({
    this.attendanceBonusPolicyId,
    this.companyMasterID,
    this.attendanceBonusPolicyName,
    this.setNoattendanceBonusPolicy,
    this.setPresentDay,
    this.noofPrentDay,
    this.attendanceBonustype,
    this.attendanceBonusAmount,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.createdByUserDetails,
    this.updatedByUserDetails
  });

  AttendanceBonusPolicy.fromJson(Map<String, dynamic> json) {
    attendanceBonusPolicyId = json['attendanceBonusPolicyId'];
    companyMasterID = json['companyMasterID'];
    attendanceBonusPolicyName = json['attendanceBonusPolicyName'];
    setNoattendanceBonusPolicy = json['setNoattendanceBonusPolicy'];
    setPresentDay = json['setPresentDay'];
    noofPrentDay = json['noofPrentDay'];
    attendanceBonustype = json['attendanceBonustype'];
    attendanceBonusAmount = json['attendanceBonusAmount'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    status = json['status'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceBonusPolicyId'] = this.attendanceBonusPolicyId;
    data['companyMasterID'] = this.companyMasterID;
    data['attendanceBonusPolicyName'] = this.attendanceBonusPolicyName;
    data['setNoattendanceBonusPolicy'] = this.setNoattendanceBonusPolicy;
    data['setPresentDay'] = this.setPresentDay;
    data['noofPrentDay'] = this.noofPrentDay;
    data['attendanceBonustype'] = this.attendanceBonustype;
    data['attendanceBonusAmount'] = this.attendanceBonusAmount;
    data['status'] = this.status;
    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? firstName;
  String? middleName;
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