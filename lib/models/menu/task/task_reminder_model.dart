class TaskReminderModel {
  int? status;
  int? totalRecords;
  int? totalPages;
  int? currentPage;
  List<Data>? data;

  TaskReminderModel(
      {this.status,
        this.totalRecords,
        this.totalPages,
        this.currentPage,
        this.data});

  TaskReminderModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalRecords = json['totalRecords'];
    totalPages = json['totalPages'];
    currentPage = json['currentPage'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['totalRecords'] = this.totalRecords;
    data['totalPages'] = this.totalPages;
    data['currentPage'] = this.currentPage;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? taskReminderID;
  String? receiverId;
  String? message;
  String? createBy;
  String? userTasksID;
  String? userMasterID;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.taskReminderID,
        this.receiverId,
        this.message,
        this.createBy,
        this.userTasksID,
        this.userMasterID,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    taskReminderID = json['taskReminderID'];
    receiverId = json['receiverId'];
    message = json['message'];
    createBy = json['createBy'];
    userTasksID = json['user_TasksID'];
    userMasterID = json['userMasterID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['taskReminderID'] = this.taskReminderID;
    data['receiverId'] = this.receiverId;
    data['message'] = this.message;
    data['createBy'] = this.createBy;
    data['user_TasksID'] = this.userTasksID;
    data['userMasterID'] = this.userMasterID;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
