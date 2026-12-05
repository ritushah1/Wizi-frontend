class ViewAttendancePolicyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ViewAttendancePolicyModel({this.status, this.data, this.totalcount});

  ViewAttendancePolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? attendancePolicyID;
  String? attendancePolicyName;
  int? status;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  Data({
    this.attendancePolicyID,
    this.attendancePolicyName,
    this.status,
    this.createdAt,
    this.updatedAt,
    this.companyMaster,
    this.createdByUserDetails,
    this.updatedByUserDetails,
  });

  Data.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicyName = json['attendancePolicyName'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    createdByUserDetails =
        json['createdByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['createdByUserDetails']) : null;
    updatedByUserDetails =
        json['updatedByUserDetails'] != null ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyID'] = this.attendancePolicyID;
    data['attendancePolicyName'] = this.attendancePolicyName;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.createdByUserDetails != null) {
      data['createdByUserDetails'] = this.createdByUserDetails!.toJson();
    }
    if (this.updatedByUserDetails != null) {
      data['updatedByUserDetails'] = this.updatedByUserDetails!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? displayName;
  String? companyMasterId;
  String? photo;

  CreatedByUserDetails({this.userMasterID, this.displayName, this.companyMasterId, this.photo});

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['companyMasterId'] = this.companyMasterId;
    data['photo'] = this.photo;
    return data;
  }
}
