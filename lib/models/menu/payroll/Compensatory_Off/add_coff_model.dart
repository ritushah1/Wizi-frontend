class AddCompensatoryOffModel {
  int? status;
  String? message;
  Data? data;

  AddCompensatoryOffModel({this.status, this.message, this.data});

  AddCompensatoryOffModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  int? coffMasterID;
  int? leaveTranId;
  int? userMasterID;
  String? leaveCreatedDate;
  String? leaveAddNew;
  String? createBy;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.coffMasterID,
    this.leaveTranId,
    this.userMasterID,
    this.leaveCreatedDate,
    this.leaveAddNew,
    this.createBy,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    coffMasterID = json['coffMasterID'];
    leaveTranId = json['LeaveTranId'];
    userMasterID = json['userMasterID'];
    leaveCreatedDate = json['LeaveCreatedDate'];
    leaveAddNew = json['LeaveAddNew'];
    createBy = json['createBy'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['coffMasterID'] = this.coffMasterID;
    data['LeaveTranId'] = this.leaveTranId;
    data['userMasterID'] = this.userMasterID;
    data['LeaveCreatedDate'] = this.leaveCreatedDate;
    data['LeaveAddNew'] = this.leaveAddNew;
    data['createBy'] = this.createBy;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
