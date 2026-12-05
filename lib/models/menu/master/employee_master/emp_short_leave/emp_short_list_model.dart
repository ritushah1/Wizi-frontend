class EmpShortLeavePolicyModel {
  int? status;
  List<Data>? data;

  EmpShortLeavePolicyModel({this.status, this.data});

  EmpShortLeavePolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  int? userMasterID;
  int? shortLeavePolicyID;
  String? applicableDate;
  String? endDate;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  String? createdByUserDisplayName;
  String? leavePolicyStatus;
  List<LeavePolicy>? leavePolicy;

  Data(
      {this.id,
      this.userMasterID,
      this.shortLeavePolicyID,
      this.applicableDate,
      this.endDate,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.createdByUserDisplayName,
      this.leavePolicyStatus,
      this.leavePolicy});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userMasterID = json['userMasterID'];
    shortLeavePolicyID = json['shortLeavePolicyID'];
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    leavePolicyStatus = json['leavePolicyStatus'];
    createdByUserDisplayName = json['createdByUser.displayName'];
    if (json['leavePolicy'] != null) {
      leavePolicy = <LeavePolicy>[];
      json['leavePolicy'].forEach((v) {
        leavePolicy!.add(new LeavePolicy.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userMasterID'] = this.userMasterID;
    data['shortLeavePolicyID'] = this.shortLeavePolicyID;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['leavePolicyStatus'] = this.leavePolicyStatus;
    if (this.leavePolicy != null) {
      data['leavePolicy'] = this.leavePolicy!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LeavePolicy {
  String? shortLeaveName;
  int? shortLeavePolicyID;
  String? createdByUserName;
  String? updatedByUserName;
  String? createdAt;
  String? updatedAt;

  LeavePolicy(
      {this.shortLeaveName,
      this.shortLeavePolicyID,
      this.createdByUserName,
      this.updatedByUserName,
      this.createdAt,
      this.updatedAt});

  LeavePolicy.fromJson(Map<String, dynamic> json) {
    shortLeaveName = json['shortLeaveName'];
    shortLeavePolicyID = json['shortLeavePolicyID'];
    createdByUserName = json['createdByUserName'];
    updatedByUserName = json['updatedByUserName'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shortLeaveName'] = this.shortLeaveName;
    data['shortLeavePolicyID'] = this.shortLeavePolicyID;
    return data;
  }
}
