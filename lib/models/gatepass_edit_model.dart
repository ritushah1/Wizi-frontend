class getEditGatePassModel {
  int? status;
  EditData? data;

  getEditGatePassModel({this.status, this.data});

  getEditGatePassModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new EditData.fromJson(json['data']) : null;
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

class EditData {
  int? gatePassid;
  int? visitorsid;
  int? companyMasterID;
  int? userMasterID;
  String? date;
  String? inTime;
  String? outTime;
  String? fromTime;
  String? toTime;
  int? meetingPlaceID;
  String? remarks;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;

  EditData(
      {this.gatePassid,
      this.visitorsid,
      this.companyMasterID,
      this.userMasterID,
      this.date,
      this.inTime,
      this.outTime,
      this.fromTime,
      this.toTime,
      this.meetingPlaceID,
      this.remarks,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt});

  EditData.fromJson(Map<String, dynamic> json) {
    gatePassid = json['gatePassid'];
    visitorsid = json['visitorsid'];
    companyMasterID = json['companyMasterID'];
    userMasterID = json['userMasterID'];
    date = json['date'];
    inTime = json['inTime'];
    outTime = json['outTime'];
    fromTime = json['fromTime'];
    toTime = json['toTime'];
    meetingPlaceID = json['meetingPlaceID'];
    remarks = json['remarks'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['gatePassid'] = this.gatePassid;
    data['visitorsid'] = this.visitorsid;
    data['companyMasterID'] = this.companyMasterID;
    data['userMasterID'] = this.userMasterID;
    data['date'] = this.date;
    data['inTime'] = this.inTime;
    data['outTime'] = this.outTime;
    data['fromTime'] = this.fromTime;
    data['toTime'] = this.toTime;
    data['meetingPlaceID'] = this.meetingPlaceID;
    data['remarks'] = this.remarks;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
