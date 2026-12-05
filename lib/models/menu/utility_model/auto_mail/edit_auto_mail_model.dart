class EditAutoMailModel {
  int? status;
  Data? data;

  EditAutoMailModel({this.status, this.data});

  EditAutoMailModel.fromJson(Map<String, dynamic> json) {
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
  int? id;
  List<int>? userMasterID;
  String? mailType;
  String? mailMode;
  String? time;
  String? day;
  int? status;
  int? companyMasterID;
  CompanyMaster? companyMaster;

  Data(
      {this.id,
      this.userMasterID,
      this.mailType,
      this.mailMode,
      this.time,
      this.day,
      this.status,
      this.companyMasterID,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userMasterID = json['userMasterID']?.cast<int>();
    mailType = json['mailType'];
    mailMode = json['mailMode'];
    time = json['time'];
    day = json['day'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['userMasterID'] = this.userMasterID;
    data['mailType'] = this.mailType;
    data['mailMode'] = this.mailMode;
    data['time'] = this.time;
    data['day'] = this.day;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}
