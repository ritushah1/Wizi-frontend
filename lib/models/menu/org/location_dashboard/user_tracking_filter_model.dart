class UserTrackingFilterModel {
  int? status;
  List<UserTrackingFilterData>? data;
  int? totalcount;

  UserTrackingFilterModel({this.status, this.data, this.totalcount});

  UserTrackingFilterModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <UserTrackingFilterData>[];
      json['data'].forEach((v) {
        data!.add(UserTrackingFilterData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class UserTrackingFilterData {
  int? userTrackingID;
  String? trackingTime;
  int? trackStatus;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  int? statusMonitoring;
  int? notifyReportTo;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  int? companyMasterID;
  UserData? user;
  bool isSelected = false;

  UserTrackingFilterData({
    this.userTrackingID,
    this.trackingTime,
    this.trackStatus,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.statusMonitoring,
    this.notifyReportTo,
    this.createdAt,
    this.updatedAt,
    this.userMasterID,
    this.companyMasterID,
    this.user,
    this.isSelected = false,
  });

  UserTrackingFilterData.fromJson(Map<String, dynamic> json) {
    userTrackingID = json['userTrackingID'];
    trackingTime = json['trackingTime'];
    trackStatus = json['trackStatus'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    statusMonitoring = json['statusMonitoring'];
    notifyReportTo = json['notifyReportTo'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    user = json['user'] != null ? UserData.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['userTrackingID'] = userTrackingID;
    data['trackingTime'] = trackingTime;
    data['trackStatus'] = trackStatus;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['statusMonitoring'] = statusMonitoring;
    data['notifyReportTo'] = notifyReportTo;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['userMasterID'] = userMasterID;
    data['companyMasterID'] = companyMasterID;
    if (user != null) {
      data['user'] = user!.toJson();
    }
    return data;
  }
}

class UserData {
  String? displayName;
  int? userMasterID;
  List<EmployeeBranches>? employeeBranches;

  UserData({this.displayName, this.userMasterID, this.employeeBranches});

  UserData.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userMasterID = json['userMasterID'];
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(EmployeeBranches.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['displayName'] = displayName;
    data['userMasterID'] = userMasterID;
    if (employeeBranches != null) {
      data['employeeBranches'] = employeeBranches!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeBranches {
  int? branchID;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    branchMaster = json['branchMaster'] != null ? BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchID'] = branchID;
    if (branchMaster != null) {
      data['branchMaster'] = branchMaster!.toJson();
    }
    return data;
  }
}

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['branchName'] = branchName;
    return data;
  }
}
