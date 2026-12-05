class EditShiftModel {
  int? status;
  Data? data;

  EditShiftModel({this.status, this.data});

  EditShiftModel.fromJson(Map<String, dynamic> json) {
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
  int? shiftID;
  String? shiftName;
  String? shiftCode;
  String? shiftDesc;
  String? graceIntime;
  String? table;
  String? referenceId;
  String? branchID;
  int? shiftGrace;
  int? status;
  String? shiftType;
  int? companyMasterID;
  CompanyMaster? companyMaster;
  List<ShiftTime>? shiftTime;

  Data(
      {this.shiftID,
      this.shiftName,
      this.shiftCode,
      this.shiftDesc,
      this.graceIntime,
      this.table,
      this.referenceId,
      this.branchID,
      this.shiftGrace,
      this.status,
      this.shiftType,
      this.companyMasterID,
      this.companyMaster,
      this.shiftTime});

  Data.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftName = json['shiftName'];
    shiftCode = json['shiftCode'];
    shiftDesc = json['shiftDesc'];
    graceIntime = json['graceIntime'];
    table = json['table'];
    referenceId = json['referenceId'];
    branchID = json['branchID'];
    shiftGrace = json['shiftGrace'];
    status = json['status'];
    shiftType = json['shiftType'];
    companyMasterID = json['companyMasterID'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['shiftTime'] != null) {
      shiftTime = <ShiftTime>[];
      json['shiftTime'].forEach((v) {
        shiftTime!.add(new ShiftTime.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftID'] = this.shiftID;
    data['shiftName'] = this.shiftName;
    data['shiftCode'] = this.shiftCode;
    data['shiftDesc'] = this.shiftDesc;
    data['graceIntime'] = this.graceIntime;
    data['table'] = this.table;
    data['referenceId'] = this.referenceId;
    data['branchID'] = this.branchID;
    data['shiftGrace'] = this.shiftGrace;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    data['shiftType'] = this.shiftType;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.shiftTime != null) {
      data['shiftTime'] = this.shiftTime!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;

  CompanyMaster({
    this.companyMasterID,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;

    return data;
  }
}

class ShiftTime {
  dynamic shiftTimeID;
  dynamic shiftID;
  String? day;
  String? statTime;
  String? firsthalfendtime;
  String? secondhalfstarttime;
  String? endtime;
  dynamic totalhours;
  dynamic totalhourshalfday;
  String? missPunchMinutes;
  String? createdAt;
  String? updatedAt;

  ShiftTime(
      {this.shiftTimeID,
      this.shiftID,
      this.day,
      this.statTime,
      this.firsthalfendtime,
      this.secondhalfstarttime,
      this.endtime,
      this.totalhours,
      this.totalhourshalfday,
      this.missPunchMinutes,
      this.createdAt,
      this.updatedAt});

  ShiftTime.fromJson(Map<String, dynamic> json) {
    shiftTimeID = json['shiftTimeID']?.toString();
    shiftID = json['shiftID']?.toString();
    day = json['day'];
    statTime = json['statTime'];
    firsthalfendtime = json['firsthalfendtime'];
    secondhalfstarttime = json['secondhalfstarttime'];
    endtime = json['endtime'];
    totalhours = json['totalhours'];
    totalhourshalfday = json['totalhourshalfday'];
    missPunchMinutes = json['missPunchMinutes'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftTimeID'] = this.shiftTimeID;
    data['shiftID'] = this.shiftID;
    data['day'] = this.day;
    data['statTime'] = this.statTime;
    data['firsthalfendtime'] = this.firsthalfendtime;
    data['secondhalfstarttime'] = this.secondhalfstarttime;
    data['endtime'] = this.endtime;
    data['totalhours'] = this.totalhours;
    data['totalhourshalfday'] = this.totalhourshalfday;
    data['missPunchMinutes'] = this.missPunchMinutes;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
