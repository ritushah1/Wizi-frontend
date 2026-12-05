class ShortLeaveEditModel {
  int? status;
  Data? data;

  ShortLeaveEditModel({this.status, this.data});

  ShortLeaveEditModel.fromJson(Map<String, dynamic> json) {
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
  String? userShortLeaveId;
  String? date;
  String? remarks;
  String? cancelRemarks;
  int? authorizationStatus;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  String? attendanceTransID;

  Data(
      {this.userShortLeaveId,
        this.date,
        this.remarks,
        this.cancelRemarks,
        this.authorizationStatus,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.userMasterID,
        this.attendanceTransID});

  Data.fromJson(Map<String, dynamic> json) {
    userShortLeaveId = json['userShortLeaveId'];
    date = json['date'];
    remarks = json['remarks'];
    cancelRemarks = json['cancelRemarks'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    attendanceTransID = json['AttendanceTransID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userShortLeaveId'] = this.userShortLeaveId;
    data['date'] = this.date;
    data['remarks'] = this.remarks;
    data['cancelRemarks'] = this.cancelRemarks;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    data['AttendanceTransID'] = this.attendanceTransID;
    return data;
  }
}
