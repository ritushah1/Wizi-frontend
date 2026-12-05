class EmpLeavePolicyModel {
  int? status;
  List<Data>? data;

  EmpLeavePolicyModel({this.status, this.data});

  EmpLeavePolicyModel.fromJson(Map<String, dynamic> json) {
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
  List<int>? employeeLeavePolicyID;
  String? applicableDate;
  String? endDate;
  int? status;
  String? leavePolicyStatus;
  List<LeavePolicy>? leavePolicy;

  Data(
      {this.id,
      this.userMasterID,
      this.employeeLeavePolicyID,
      this.applicableDate,
      this.endDate,
      this.status,
      this.leavePolicyStatus,
      this.leavePolicy});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userMasterID = json['userMasterID'];
    employeeLeavePolicyID = json['employeeLeavePolicyID']?.cast<int>();
    applicableDate = json['applicableDate'];
    endDate = json['endDate'];
    status = json['status'];
    leavePolicyStatus = json['leavePolicyStatus'];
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
    data['employeeLeavePolicyID'] = this.employeeLeavePolicyID;
    data['applicableDate'] = this.applicableDate;
    data['endDate'] = this.endDate;
    data['status'] = this.status;
    data['leavePolicyStatus'] = this.leavePolicyStatus;
    if (this.leavePolicy != null) {
      data['leavePolicy'] = this.leavePolicy!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class LeavePolicy {
  String? leavePolicyName;
  int? employeeLeavePolicyID;
  dynamic leaveId;
  dynamic minLeaveAttachment;

  LeavePolicy(
      {this.leavePolicyName, this.employeeLeavePolicyID, this.leaveId, this.minLeaveAttachment});

  LeavePolicy.fromJson(Map<String, dynamic> json) {
    leavePolicyName = json['leavePolicyName'];
    employeeLeavePolicyID = json['employeeLeavePolicyID'];
    leaveId = json['leaveId'];
    minLeaveAttachment = json['min_leave_attachment'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['leavePolicyName'] = this.leavePolicyName;
    data['employeeLeavePolicyID'] = this.employeeLeavePolicyID;
    data['leaveId'] = this.leaveId;
    data['min_leave_attachment'] = this.minLeaveAttachment;
    return data;
  }
}
