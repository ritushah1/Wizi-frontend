class TeamDailyReport_Model {
  int? status;
  List<Data>? data;
  int? totalcount;

  TeamDailyReport_Model({this.status, this.data, this.totalcount});

  TeamDailyReport_Model.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? dailyTaskID;
  String? userMasterID;
  String? taskDate;
  String? taskDesc;

  int? status;
  List<String>? attachments;
  UserMaster? userMaster;

  Data(
      {this.dailyTaskID,
      this.userMasterID,
      this.taskDate,
      this.taskDesc,
      this.status,
      this.attachments,
      this.userMaster});

  Data.fromJson(Map<String, dynamic> json) {
    dailyTaskID = json['dailyTaskID'];
    userMasterID = json['userMasterID'];
    taskDate = json['taskDate'];
    taskDesc = json['taskDesc'];
    status = json['status'];
    attachments = json['attachments'] == null ? [] : json['attachments']?.cast<String>();
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['dailyTaskID'] = this.dailyTaskID;
    data['userMasterID'] = this.userMasterID;
    data['taskDate'] = this.taskDate;
    data['taskDesc'] = this.taskDesc;
    data['status'] = this.status;
    data['attachments'] = this.attachments;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;

  String? displayName;
  String? userNumber;

  UserMaster({
    this.userMasterID,
    this.displayName,
    this.userNumber,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}
