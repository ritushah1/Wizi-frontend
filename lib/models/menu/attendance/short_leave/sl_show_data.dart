class ShortLeaveShowDataModel {
  int? status;
  List<Data>? data;

  ShortLeaveShowDataModel({this.status, this.data});

  ShortLeaveShowDataModel.fromJson(Map<String, dynamic> json) {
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
  int? authstatus;
  int? status;
  String? remarks;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  String? referenceId;
  UserMaster? userMaster;

  Data(
      {this.id,
      this.authstatus,
      this.status,
      this.remarks,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
      this.referenceId,
      this.userMaster});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    authstatus = json['authstatus'];
    status = json['status'];
    remarks = json['remarks'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    referenceId = json['referenceId'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['authstatus'] = this.authstatus;
    data['status'] = this.status;
    data['remarks'] = this.remarks;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    data['referenceId'] = this.referenceId;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  String? displayName;

  UserMaster({this.displayName});

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}
