class GetEditdatepolicy {
  int? status;
  Data? data;

  GetEditdatepolicy({this.status, this.data});

  GetEditdatepolicy.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? datewiseAttendancepolicyID;
  String? companyMasterID;
  String? userMasterID;
  String? fromDate;
  String? toDate;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.datewiseAttendancepolicyID,
      this.companyMasterID,
      this.userMasterID,
      this.fromDate,
      this.toDate,
      this.createBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    datewiseAttendancepolicyID = json['datewiseAttendancepolicyID'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    fromDate = json['fromDate'];
    toDate = json['ToDate'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['datewiseAttendancepolicyID'] = this.datewiseAttendancepolicyID;
    data['companyMasterID'] = this.companyMasterID;
    data['userMasterID'] = this.userMasterID;
    data['fromDate'] = this.fromDate;
    data['ToDate'] = this.toDate;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
