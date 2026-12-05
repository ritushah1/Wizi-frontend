class GetCoffFilterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  GetCoffFilterModel({this.status, this.data, this.totalcount});

  GetCoffFilterModel.fromJson(Map<String, dynamic> json) {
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
  int? coffMasterID;
  int? leaveTranId;
  int? userMasterID;
  String? leaveCreatedDate;
  String? leaveAddNew;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterUserMasterID;
  String? userMasterFirstName;
  String? userMasterMiddleName;
  String? userMasterLastName;
  String? userMasterDisplayName;
  Attendance? attendance;
  String? createdby;

  Data(
      {this.coffMasterID,
      this.leaveTranId,
      this.userMasterID,
      this.leaveCreatedDate,
      this.leaveAddNew,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.userMasterUserMasterID,
      this.userMasterFirstName,
      this.userMasterMiddleName,
      this.userMasterLastName,
      this.userMasterDisplayName,
      this.attendance,
      this.createdby});

  Data.fromJson(Map<String, dynamic> json) {
    coffMasterID = json['coffMasterID'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    leaveCreatedDate = json['LeaveCreatedDate'];
    leaveAddNew = json['LeaveAddNew'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterUserMasterID = json['userMaster.userMasterID'];
    userMasterFirstName = json['userMaster.firstName'];
    userMasterMiddleName = json['userMaster.middleName'];
    userMasterLastName = json['userMaster.lastName'];
    userMasterDisplayName = json['userMaster.displayName'];
    attendance = json['attendance'] != null ? new Attendance.fromJson(json['attendance']) : null;
    createdby = json['createdby'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['coffMasterID'] = this.coffMasterID;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['LeaveCreatedDate'] = this.leaveCreatedDate;
    data['LeaveAddNew'] = this.leaveAddNew;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMaster.userMasterID'] = this.userMasterUserMasterID;
    data['userMaster.firstName'] = this.userMasterFirstName;
    data['userMaster.middleName'] = this.userMasterMiddleName;
    data['userMaster.lastName'] = this.userMasterLastName;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    if (this.attendance != null) {
      data['attendance'] = this.attendance!.toJson();
    }
    data['createdby'] = this.createdby;
    return data;
  }
}

class Attendance {
  String? inDatetime;
  String? outDateTime;

  Attendance({this.inDatetime, this.outDateTime});

  Attendance.fromJson(Map<String, dynamic> json) {
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    return data;
  }
}
