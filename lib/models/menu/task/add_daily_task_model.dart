class AddDailyTaskModel {
  int? status;
  String? message;
  Data? data;

  AddDailyTaskModel({this.status, this.message, this.data});

  AddDailyTaskModel.fromJson(Map<String, dynamic> json) {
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
  int? dailyTaskID;
  String? userMasterID;
  String? taskDate;
  String? taskDesc;
  String? attachment;
  String? createBy;

  Data({
    this.status,
    this.dailyTaskID,
    this.userMasterID,
    this.taskDate,
    this.taskDesc,
    this.attachment,
    this.createBy,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    dailyTaskID = json['dailyTaskID'];
    userMasterID = json['userMasterID'];
    taskDate = json['taskDate'];
    taskDesc = json['taskDesc'];
    attachment = json['attachment'];
    createBy = json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['dailyTaskID'] = this.dailyTaskID;
    data['userMasterID'] = this.userMasterID;
    data['taskDate'] = this.taskDate;
    data['taskDesc'] = this.taskDesc;
    data['attachment'] = this.attachment;
    data['createBy'] = this.createBy;

    return data;
  }
}
