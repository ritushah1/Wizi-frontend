class LeaveDateModel {
  int? status;
  String? message;
  List<String>? finaldate;
  List<String>? sandwichdate;
  List<Leavebalance>? leavebalance;
  Leavedata? leavedata;

  LeaveDateModel({this.status, this.message, this.finaldate, this.sandwichdate, this.leavebalance, this.leavedata});

  LeaveDateModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    finaldate = json['finaldate']?.cast<String>();
    sandwichdate = json['sandwichdate']?.cast<String>();
    if (json['leavebalance'] != null) {
      leavebalance = <Leavebalance>[];
      json['leavebalance'].forEach((v) {
        leavebalance!.add(new Leavebalance.fromJson(v));
      });
    }
    leavedata = json['leavedata'] != null ? new Leavedata.fromJson(json['leavedata']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['finaldate'] = this.finaldate;
    data['sandwichdate'] = this.sandwichdate;
    if (this.leavebalance != null) {
      data['leavebalance'] = this.leavebalance!.map((v) => v.toJson()).toList();
    }
    if (this.leavedata != null) {
      data['leavedata'] = this.leavedata!.toJson();
    }
    return data;
  }
}

class Leavebalance {
  dynamic userMasterID;
  String? leaveName;
  String? leaveDesc;
  int? leaveTranId;
  int? leaveID;
  dynamic balance;

  Leavebalance({this.userMasterID, this.leaveName, this.leaveDesc, this.leaveTranId, this.leaveID, this.balance});

  Leavebalance.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    leaveName = json['leaveName'];
    leaveDesc = json['LeaveDesc'];
    leaveTranId = json['LeaveTranId'];
    leaveID = json['LeaveID'];
    balance = json['Balance'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['leaveName'] = this.leaveName;
    data['LeaveDesc'] = this.leaveDesc;
    data['LeaveTranId'] = this.leaveTranId;
    data['LeaveID'] = this.leaveID;
    data['Balance'] = this.balance;
    return data;
  }
}

class Leavedata {
  String? userLeaveApplicationID;
  String? leaveTranId;
  String? userMasterID;
  String? companyMasterID;
  String? dayType;
  String? fromDate;
  String? toDate;
  String? leaveDays;
  dynamic authorizationStatus;
  String? createBy;
  HrLeaveType? hrLeaveType;
  UserMaster? userMaster;

  Leavedata({
    this.userLeaveApplicationID,
    this.leaveTranId,
    this.userMasterID,
    this.companyMasterID,
    this.dayType,
    this.fromDate,
    this.toDate,
    this.leaveDays,
    this.authorizationStatus,
    this.createBy,
    this.hrLeaveType,
    this.userMaster,
  });

  Leavedata.fromJson(Map<String, dynamic> json) {
    userLeaveApplicationID = json['UserLeaveApplicationID'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    dayType = json['DayType'];
    fromDate = json['FromDate'];
    toDate = json['ToDate'];
    leaveDays = json['LeaveDays'];
    authorizationStatus = json['authorizationStatus'];
    createBy = json['createBy'];
    hrLeaveType = json['hrLeaveType'] != null ? new HrLeaveType.fromJson(json['hrLeaveType']) : null;
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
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
    data['authorizationStatus'] = this.authorizationStatus;
    data['createBy'] = this.createBy;
    if (this.hrLeaveType != null) {
      data['hrLeaveType'] = this.hrLeaveType!.toJson();
    }
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? companyMasterId;

  UserMaster({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
      this.companyMasterId,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    userNumber = json['userNumber'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['companyMasterId'] = this.companyMasterId;
    return data;
  }
}

class HrLeaveType {
  int? leaveTranId;
  int? leaveID;
  int? companyMasterID;
  int? sortIndex;
  String? leaveAllow;
  bool? leaveTypeChange;

  HrLeaveType({
    this.leaveTranId,
    this.leaveID,
    this.companyMasterID,
    this.sortIndex,
    this.leaveAllow,
    this.leaveTypeChange,
  });

  HrLeaveType.fromJson(Map<String, dynamic> json) {
    leaveTranId = json['LeaveTranId'];
    leaveID = json['LeaveID'];
    companyMasterID = json['companyMasterID'];
    sortIndex = json['SortIndex'];
    leaveAllow = json['Leave_Allow'];
    leaveTypeChange = json['leaveTypeChange'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveTranId'] = this.leaveTranId;
    data['LeaveID'] = this.leaveID;
    data['companyMasterID'] = this.companyMasterID;
    data['SortIndex'] = this.sortIndex;
    data['Leave_Allow'] = this.leaveAllow;
    data['leaveTypeChange'] = this.leaveTypeChange;
    return data;
  }
}
