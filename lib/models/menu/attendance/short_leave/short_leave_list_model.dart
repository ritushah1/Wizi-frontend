class ShortLeaveListModel {
  int? status;
  List<Data>? data;
  int? totalcount;
  String? authCritereaData;

  ShortLeaveListModel({this.status, this.data, this.totalcount, this.authCritereaData});

  ShortLeaveListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    authCritereaData = json['authCritereaData'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    data['authCritereaData'] = this.authCritereaData;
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
  bool? isAutoApproved;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  String? attendanceTransID;
  List<ShortLeaveAuthorizations>? shortLeaveAuthorizations;
  bool? isEditDelete;

  Data(
      {this.userShortLeaveId,
      this.date,
      this.remarks,
      this.authorizationStatus,
      this.status,
      this.createBy,
      this.updateBy,
      this.isAutoApproved,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
      this.attendanceTransID,
      this.shortLeaveAuthorizations,
      this.isEditDelete});

  Data.fromJson(Map<String, dynamic> json) {
    userShortLeaveId = json['userShortLeaveId'];
    date = json['date'];
    remarks = json['remarks'];
    cancelRemarks = json['cancelRemarks'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    isAutoApproved = json['isAutoApproved'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    attendanceTransID = json['AttendanceTransID'];
    if (json['shortLeaveAuthorizations'] != null) {
      shortLeaveAuthorizations = <ShortLeaveAuthorizations>[];
      json['shortLeaveAuthorizations'].forEach((v) {
        shortLeaveAuthorizations!.add(new ShortLeaveAuthorizations.fromJson(v));
      });
    }
    isEditDelete = json['isEditDelete'];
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
    data['isAutoApproved'] = this.isAutoApproved;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    data['AttendanceTransID'] = this.attendanceTransID;
    if (this.shortLeaveAuthorizations != null) {
      data['shortLeaveAuthorizations'] = this.shortLeaveAuthorizations!.map((v) => v.toJson()).toList();
    }
    data['isEditDelete'] = this.isEditDelete;
    return data;
  }
}

class ShortLeaveAuthorizations {
  int? authstatus;

  ShortLeaveAuthorizations({this.authstatus});

  ShortLeaveAuthorizations.fromJson(Map<String, dynamic> json) {
    authstatus = json['authstatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authstatus'] = this.authstatus;
    return data;
  }
}
