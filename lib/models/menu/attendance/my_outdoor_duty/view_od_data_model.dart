class ViewOdDataModel {
  int? status;
  List<Data>? data;

  ViewOdDataModel({this.status, this.data});

  ViewOdDataModel.fromJson(Map<String, dynamic> json) {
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
  int? userLeaveTransactionID;
  int? referenceID;
  dynamic leaveAuthID;
  int? leaveTranId;
  dynamic days;
  String? date;
  int? issandwichleave;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  String? leaveCancelRemark;
  String? leaveTypeAfterAuth;
  String? leaveTypeAfterAuthStatus;

  Data(
      {this.userLeaveTransactionID,
        this.referenceID,
        this.leaveAuthID,
        this.leaveTranId,
        this.days,
        this.date,
        this.issandwichleave,
        this.status,
        this.createBy,
        this.createdAt,
        this.updatedAt,
        this.leaveCancelRemark,
        this.leaveTypeAfterAuth,
        this.leaveTypeAfterAuthStatus});

  Data.fromJson(Map<String, dynamic> json) {
    userLeaveTransactionID = json['userLeaveTransactionID'];
    referenceID = json['ReferenceID'];
    leaveAuthID = json['leaveAuthID'];
    leaveTranId = json['LeaveTranId'];
    days = json['days'].toString();
    date = json['date'];
    issandwichleave = json['issandwichleave'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    leaveCancelRemark = json['LeaveCancelRemark'];
    leaveTypeAfterAuth = json['LeaveTypeAfterAuth'];
    leaveTypeAfterAuthStatus = json['LeaveTypeAfterAuthStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userLeaveTransactionID'] = this.userLeaveTransactionID;
    data['ReferenceID'] = this.referenceID;
    data['leaveAuthID'] = this.leaveAuthID;
    data['LeaveTranId'] = this.leaveTranId;
    data['days'] = this.days;
    data['date'] = this.date;
    data['issandwichleave'] = this.issandwichleave;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['LeaveCancelRemark'] = this.leaveCancelRemark;
    data['LeaveTypeAfterAuth'] = this.leaveTypeAfterAuth;
    data['LeaveTypeAfterAuthStatus'] = this.leaveTypeAfterAuthStatus;
    return data;
  }
}
