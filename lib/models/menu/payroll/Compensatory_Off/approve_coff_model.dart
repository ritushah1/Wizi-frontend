class ApproveCoffModel {
  int? status;
  String? message;
  Data? data;

  ApproveCoffModel({this.status, this.message, this.data});

  ApproveCoffModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;

    return data;
  }
}

class Data {
  int? leaveBalTranId;
  int? leaveTranId;
  int? userMasterID;
  String? createBy;
  String? updatedAt;
  String? createdAt;

  Data({
    this.leaveBalTranId,
    this.leaveTranId,
    this.userMasterID,
    this.createBy,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    leaveBalTranId = json['LeaveBalTranId'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    createBy = json['createBy'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }
}
