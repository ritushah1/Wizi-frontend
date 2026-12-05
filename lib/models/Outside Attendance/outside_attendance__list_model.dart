class OutsideAttendanceListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  OutsideAttendanceListModel({this.status, this.data, this.totalcount});

  OutsideAttendanceListModel.fromJson(Map<String, dynamic> json) {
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
  int? datewiseAttendancepolicyID;
  String? fromDate;
  String? toDate;
  UserMaster? userMaster;
  String? createdAt;
  String? updatedAt;
  CreatedByUserDetails? createdByUserDetails;
  CreatedByUserDetails? updatedByUserDetails;

  Data({
    this.datewiseAttendancepolicyID,
    this.fromDate,
    this.toDate,
    this.userMaster,
      this.createdAt,
      this.updatedAt,
    this.createdByUserDetails,
    this.updatedByUserDetails,
  });

  Data.fromJson(Map<String, dynamic> json) {
    datewiseAttendancepolicyID = json['datewiseAttendancepolicyID'];

    fromDate = json['fromDate'];
    toDate = json['ToDate'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdByUserDetails = json['createdByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['createdByUserDetails'])
        : null;
    updatedByUserDetails = json['updatedByUserDetails'] != null
        ? new CreatedByUserDetails.fromJson(json['updatedByUserDetails'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['datewiseAttendancepolicyID'] = this.datewiseAttendancepolicyID;
    data['fromDate'] = this.fromDate;
    data['ToDate'] = this.toDate;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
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

class UserMaster {
  String? displayName;
  int? userMasterID;
  int? status;

  UserMaster({
    this.displayName,
    this.userMasterID,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    status = json['status'];
    userMasterID = json['userMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['displayName'] = this.displayName;

    data['status'] = this.status;
    data['userMasterID'] = this.userMasterID;

    return data;
  }
}

class CreatedByUserDetails {
  int? userMasterID;
  String? displayName;

  CreatedByUserDetails({
    this.userMasterID,
    this.displayName,
  });

  CreatedByUserDetails.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    return data;
  }
}
