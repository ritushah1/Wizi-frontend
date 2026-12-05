class HrLeaveTypeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  HrLeaveTypeModel({this.status, this.data, this.totalcount});

  HrLeaveTypeModel.fromJson(Map<String, dynamic> json) {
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
  int? leaveTranId;
  int? leaveID;
  int? companyMasterID;
  int? sortIndex;
  String? leaveAllow;
  int? effTotal;
  String? allowFieldEntry;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;
  LeaveMaster? leaveMaster;

  Data(
      {this.leaveTranId,
      this.leaveID,
      this.companyMasterID,
      this.sortIndex,
      this.leaveAllow,
      this.effTotal,
      this.allowFieldEntry,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.companyMaster,
      this.leaveMaster});

  Data.fromJson(Map<String, dynamic> json) {
    leaveTranId = json['LeaveTranId'];
    leaveID = json['LeaveID'];
    companyMasterID = json['companyMasterID'];
    sortIndex = json['SortIndex'];
    leaveAllow = json['Leave_Allow'];
    effTotal = json['Eff_Total'];
    allowFieldEntry = json['Allow_Field_Entry'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    leaveMaster =
        json['LeaveMaster'] != null ? new LeaveMaster.fromJson(json['LeaveMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveTranId'] = this.leaveTranId;
    data['LeaveID'] = this.leaveID;
    data['companyMasterID'] = this.companyMasterID;
    data['SortIndex'] = this.sortIndex;
    data['Leave_Allow'] = this.leaveAllow;
    data['Eff_Total'] = this.effTotal;
    data['Allow_Field_Entry'] = this.allowFieldEntry;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.leaveMaster != null) {
      data['LeaveMaster'] = this.leaveMaster!.toJson();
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

class LeaveMaster {
  int? leaveID;
  String? leaveName;
  String? leaveDesc;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;

  LeaveMaster(
      {this.leaveID,
      this.leaveName,
      this.leaveDesc,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt});

  LeaveMaster.fromJson(Map<String, dynamic> json) {
    leaveID = json['LeaveID'];
    leaveName = json['LeaveName'];
    leaveDesc = json['LeaveDesc'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['LeaveID'] = this.leaveID;
    data['LeaveName'] = this.leaveName;
    data['LeaveDesc'] = this.leaveDesc;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
