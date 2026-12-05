class MyWfhEditModel {
  int? status;
  String? message;
  Data? data;

  MyWfhEditModel({this.status, this.message, this.data});

  MyWfhEditModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? dayType;
  String? fromDate;
  String? toDate;
  String? workFromHomeDays;
  String? remark;
  int? authorizationStatus;
  int? status;
  String? authorizationCriteriaID;

  Data(
      {this.id,
        this.dayType,
        this.fromDate,
        this.toDate,
        this.workFromHomeDays,
        this.remark,
        this.authorizationStatus,
        this.status,
        this.authorizationCriteriaID});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    dayType = json['dayType'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    workFromHomeDays = json['workFromHomeDays'];
    remark = json['remark'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    authorizationCriteriaID = json['AuthorizationCriteriaID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['dayType'] = this.dayType;
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
    data['workFromHomeDays'] = this.workFromHomeDays;
    data['remark'] = this.remark;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['AuthorizationCriteriaID'] = this.authorizationCriteriaID;
    return data;
  }
}
