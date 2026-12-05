class EditOdDataModel {
  int? status;
  Data? data;

  EditOdDataModel({this.status, this.data});

  EditOdDataModel.fromJson(Map<String, dynamic> json) {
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
  String? userLeaveApplicationID;
  String? leaveTranId;
  String? userMasterID;
  String? companyMasterID;
  String? dayType;
  String? fromDate;
  String? toDate;
  String? leaveDays;
  String? remark;
  int? authorizationStatus;
  String? createBy;
  int? status;

  Data(
      {this.userLeaveApplicationID,
        this.leaveTranId,
        this.userMasterID,
        this.companyMasterID,
        this.dayType,
        this.fromDate,
        this.toDate,
        this.leaveDays,
        this.remark,
        this.authorizationStatus,
        this.createBy,
        this.status,
       });

  Data.fromJson(Map<String, dynamic> json) {
    userLeaveApplicationID = json['UserLeaveApplicationID'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    dayType = json['DayType'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    leaveDays = json['LeaveDays'];
    remark = json['Remark'];
    authorizationStatus = json['authorizationStatus'];
    createBy = json['createBy'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserLeaveApplicationID'] = this.userLeaveApplicationID;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['DayType'] = this.dayType;
    data['FromDate'] = this.fromDate;
    data['ToDate'] = this.toDate;
    data['LeaveDays'] = this.leaveDays;
    data['Remark'] = this.remark;
    data['authorizationStatus'] = this.authorizationStatus;
    data['createBy'] = this.createBy;
    data['status'] = this.status;
    return data;
  }
}
