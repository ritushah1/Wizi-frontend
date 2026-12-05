class GetTaskByCompanyIdModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  GetTaskByCompanyIdModel({this.status, this.data, this.totalcount});

  GetTaskByCompanyIdModel.fromJson(Map<String, dynamic> json) {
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
  int? userTasksID;
  String? userMasterID;
  String? taskName;
  String? taskDesc;
  String? attachment;
  String? priority;
  String? tasktype;
  String? isrecurringtype;
  String? recurringtimeline;
  String? startDate;
  String? startTime;
  String? endDate;
  String? tasksStagesID;
  List<dynamic>? allTaskStage;
  String? taskStatus;
  dynamic parentuserTasksID;
  String? taskWeightage;
  String? hasSubTask;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  TasksStage? tasksStage;
  List<TaskReminders>? taskReminders;
  int? completionPercentage;
  String? createByUser;

  Data(
      {this.userTasksID,
      this.userMasterID,
      this.taskName,
      this.taskDesc,
      this.attachment,
      this.priority,
      this.tasktype,
      this.isrecurringtype,
      this.recurringtimeline,
      this.startDate,
      this.startTime,
      this.endDate,
      this.tasksStagesID,
      this.allTaskStage,
      this.taskStatus,
      this.parentuserTasksID,
      this.taskWeightage,
      this.hasSubTask,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.tasksStage,
      this.taskReminders,
      this.completionPercentage,
      this.createByUser});

  Data.fromJson(Map<String, dynamic> json) {
    userTasksID = json['user_TasksID'];
    userMasterID = json['userMasterID'];
    taskName = json['TaskName'];
    taskDesc = json['TaskDesc'];
    attachment = json['attachment'];
    priority = json['priority'];
    tasktype = json['tasktype'];
    isrecurringtype = json['isrecurringtype'];
    recurringtimeline = json['recurringtimeline'];
    startDate = json['startDate'];
    startTime = json['startTime'];
    endDate = json['endDate'] ?? '';
    tasksStagesID = json['tasks_stagesID'];
    allTaskStage = json['allTaskStage']?.cast<int>();
    taskStatus = json['taskStatus'];
    parentuserTasksID = json['parentuserTasksID'];
    taskWeightage = json['taskWeightage'];
    hasSubTask = json['hasSubTask'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    tasksStage = json['tasks_stage'] != null ? new TasksStage.fromJson(json['tasks_stage']) : null;
    if (json['task_reminders'] != null) {
      taskReminders = <TaskReminders>[];
      json['task_reminders'].forEach((v) {
        taskReminders!.add(new TaskReminders.fromJson(v));
      });
    }
    completionPercentage = json['completionPercentage'];
    createByUser = json['createByUser'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['user_TasksID'] = this.userTasksID;
    data['userMasterID'] = this.userMasterID;
    data['TaskName'] = this.taskName;
    data['TaskDesc'] = this.taskDesc;
    data['attachment'] = this.attachment;
    data['priority'] = this.priority;
    data['tasktype'] = this.tasktype;
    data['isrecurringtype'] = this.isrecurringtype;
    data['recurringtimeline'] = this.recurringtimeline;
    data['startDate'] = this.startDate;
    data['startTime'] = this.startTime;
    data['endDate'] = this.endDate;
    data['tasks_stagesID'] = this.tasksStagesID;
    data['allTaskStage'] = this.allTaskStage;
    data['taskStatus'] = this.taskStatus;
    data['parentuserTasksID'] = this.parentuserTasksID;
    data['taskWeightage'] = this.taskWeightage;
    data['hasSubTask'] = this.hasSubTask;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.tasksStage != null) {
      data['tasks_stage'] = this.tasksStage!.toJson();
    }
    if (this.taskReminders != null) {
      data['task_reminders'] = this.taskReminders!.map((v) => v.toJson()).toList();
    }
    data['completionPercentage'] = this.completionPercentage;
    data['createByUser'] = this.createByUser;
    return data;
  }
}

class UserMaster {
  String? displayName;

  UserMaster({
    this.displayName,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['displayName'] = this.displayName;

    return data;
  }
}

class TasksStage {
  String? taskStage;

  TasksStage({this.taskStage});

  TasksStage.fromJson(Map<String, dynamic> json) {
    taskStage = json['TaskStage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TaskStage'] = this.taskStage;
    return data;
  }
}

class TaskReminders {
  int? taskReminderID;
  String? receiverId;
  String? message;
  String? createBy;
  int? status;
  String? userTasksID;
  String? userMasterID;
  String? createdAt;
  String? updatedAt;

  TaskReminders(
      {this.taskReminderID,
      this.receiverId,
      this.message,
      this.createBy,
      this.status,
      this.userTasksID,
      this.userMasterID,
      this.createdAt,
      this.updatedAt});

  TaskReminders.fromJson(Map<String, dynamic> json) {
    taskReminderID = json['taskReminderID'];
    receiverId = json['receiverId'];
    message = json['message'];
    createBy = json['createBy'];
    status = json['status'];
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
    data['status'] = this.status;
    data['user_TasksID'] = this.userTasksID;
    data['userMasterID'] = this.userMasterID;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
