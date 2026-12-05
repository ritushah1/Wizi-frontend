class GetGatePassByID {
  int? status;
  Data? data;

  GetGatePassByID({this.status, this.data});

  GetGatePassByID.fromJson(Map<String, dynamic> json) {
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
  int? gatePassid;
  int? visitorsid;
  int? companyMasterID;
  int? userMasterID;
  String? date;
  String? fromTime;
  String? toTime;
  int? meetingPlaceID;
  String? remarks;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? attachment;
  String? visitortype;
  String? vehicleNo;
  int? noofperson;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.gatePassid,
      this.visitorsid,
      this.companyMasterID,
      this.userMasterID,
      this.date,
      this.fromTime,
      this.toTime,
      this.meetingPlaceID,
      this.remarks,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.attachment,
      this.visitortype,
      this.vehicleNo,
      this.noofperson,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    gatePassid = json['gatePassid'];
    visitorsid = json['visitorsid'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    date = json['date'];
    fromTime = json['fromTime'];
    toTime = json['toTime'];
    meetingPlaceID = json['meetingPlaceID'];
    remarks = json['remarks'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    attachment = json['attachment'];
    visitortype = json['visitortype'];
    vehicleNo = json['vehicleNo'];
    noofperson = json['noofperson'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gatePassid'] = this.gatePassid;
    data['visitorsid'] = this.visitorsid;
    data['companyMasterID'] = this.companyMasterID;
    data['userMasterID'] = this.userMasterID;
    data['date'] = this.date;
    data['fromTime'] = this.fromTime;
    data['toTime'] = this.toTime;
    data['meetingPlaceID'] = this.meetingPlaceID;
    data['remarks'] = this.remarks;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['attachment'] = this.attachment;
    data['visitortype'] = this.visitortype;
    data['vehicleNo'] = this.vehicleNo;
    data['noofperson'] = this.noofperson;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
