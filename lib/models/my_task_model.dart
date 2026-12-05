class MyTaskModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MyTaskModel({this.status, this.data, this.totalcount});

  MyTaskModel.fromJson(Map<String, dynamic> json) {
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
  List<int>? allTaskStage;
  String? taskStatus;
  dynamic parentuserTasksID;
  String? taskWeightage;
  String? hasSubTask;
  int? status;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;
  TasksStage? tasksStage;
  CreateByUser? createByUser;
  int? completionPercentage;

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
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt,
      this.userMaster,
      this.tasksStage,
      this.createByUser,
      this.completionPercentage});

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
    endDate = json['endDate'];
    tasksStagesID = json['tasks_stagesID'];
    allTaskStage = json['allTaskStage']?.cast<int>();
    taskStatus = json['taskStatus'];
    parentuserTasksID = json['parentuserTasksID'];
    taskWeightage = json['taskWeightage'];
    hasSubTask = json['hasSubTask'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    tasksStage = json['tasks_stage'] != null ? new TasksStage.fromJson(json['tasks_stage']) : null;
    createByUser = json['createByUser'] != null ? new CreateByUser.fromJson(json['createByUser']) : null;
    completionPercentage = json['completionPercentage'];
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
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.tasksStage != null) {
      data['tasks_stage'] = this.tasksStage!.toJson();
    }
    if (this.createByUser != null) {
      data['createByUser'] = this.createByUser!.toJson();
    }
    data['completionPercentage'] = this.completionPercentage;
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;
  String? companyMasterId;
  String? createBy;
  String? updateBy;
  CompanyMaster? companyMaster;

  UserMaster(
      {this.userMasterID,
      this.displayName,
      this.userNumber,
      this.companyMasterId,
      this.createBy,
      this.updateBy,
      this.companyMaster});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    companyMasterId = json['companyMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['companyMasterId'] = this.companyMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;
  String? status;
  String? createBy;
  String? updateBy;

  CompanyMaster(
      {this.companyMasterID, this.companyName, this.companyAddress, this.status, this.createBy, this.updateBy});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    return data;
  }
}

class TasksStage {
  int? tasksStagesID;
  String? taskStage;

  TasksStage({this.tasksStagesID, this.taskStage});

  TasksStage.fromJson(Map<String, dynamic> json) {
    tasksStagesID = json['tasks_stagesID'];
    taskStage = json['TaskStage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tasks_stagesID'] = this.tasksStagesID;
    data['TaskStage'] = this.taskStage;
    return data;
  }
}

class CreateByUser {
  String? displayName;

  CreateByUser({this.displayName});

  CreateByUser.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}
