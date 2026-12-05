class MoreInfoModel {
  int? status;
  List<Data>? data;

  MoreInfoModel({this.status, this.data});

  MoreInfoModel.fromJson(Map<String, dynamic> json) {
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
  String? remarks;
  String? requeststatus;
  String? createBy;
  String? createdAt;
  UserMaster? userMaster;

  Data({this.remarks, this.requeststatus, this.createBy, this.createdAt, this.userMaster});

  Data.fromJson(Map<String, dynamic> json) {
    remarks = json['remarks'];
    requeststatus = json['requeststatus'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['remarks'] = this.remarks;
    data['requeststatus'] = this.requeststatus;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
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
