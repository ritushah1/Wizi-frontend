class MyOutDoorDutyModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MyOutDoorDutyModel({this.status, this.data, this.totalcount});

  MyOutDoorDutyModel.fromJson(Map<String, dynamic> json) {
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
  String? updateBy;
  int? status;
  dynamic attachment;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;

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
        this.updateBy,
        this.status,
        this.attachment,
        this.createdAt,
        this.updatedAt,
        this.userMaster});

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
    updateBy = json['updateBy'];
    status = json['status'];
    attachment = json['attachment'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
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
    data['updateBy'] = this.updateBy;
    data['status'] = this.status;
    data['attachment'] = this.attachment;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  List<AuthorizationDetails>? authorizationDetails;

  UserMaster({this.userMasterID, this.authorizationDetails});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    if (json['authorizationDetails'] != null) {
      authorizationDetails = <AuthorizationDetails>[];
      json['authorizationDetails'].forEach((v) {
        authorizationDetails!.add(new AuthorizationDetails.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    if (this.authorizationDetails != null) {
      data['authorizationDetails'] =
          this.authorizationDetails!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AuthorizationDetails {
  String? authorizationCriteriaID;
  AuthorizationCriteriaMaster? authorizationCriteriaMaster;

  AuthorizationDetails(
      {this.authorizationCriteriaID, this.authorizationCriteriaMaster});

  AuthorizationDetails.fromJson(Map<String, dynamic> json) {
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
    authorizationCriteriaMaster = json['AuthorizationCriteriaMaster'] != null
        ? new AuthorizationCriteriaMaster.fromJson(
        json['AuthorizationCriteriaMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    if (this.authorizationCriteriaMaster != null) {
      data['AuthorizationCriteriaMaster'] =
          this.authorizationCriteriaMaster!.toJson();
    }
    return data;
  }
}

class AuthorizationCriteriaMaster {
  String? authorizationCriteria;

  AuthorizationCriteriaMaster({this.authorizationCriteria});

  AuthorizationCriteriaMaster.fromJson(Map<String, dynamic> json) {
    authorizationCriteria = json['AuthorizationCriteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationCriteria'] = this.authorizationCriteria;
    return data;
  }
}
