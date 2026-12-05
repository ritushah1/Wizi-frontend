class AdReasonListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AdReasonListModel({this.status, this.data, this.totalcount});

  AdReasonListModel.fromJson(Map<String, dynamic> json) {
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? attendanceCorrectionReasonID;
  String? reason;
  bool? isDefault;
  int? companyMasterID;
  int? createBy;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;

  Data(
      {this.attendanceCorrectionReasonID,
      this.reason,
      this.isDefault,
      this.companyMasterID,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDetails});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceCorrectionReasonID = json['attendanceCorrectionReasonID'];
    reason = json['reason'];
    isDefault = json['isDefault'];
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceCorrectionReasonID'] = this.attendanceCorrectionReasonID;
    data['reason'] = this.reason;
    data['isDefault'] = this.isDefault;
    data['companyMasterID'] = this.companyMasterID;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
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
