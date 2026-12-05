class GetAllTaskModel {
  int? status;
  Data? data;

  GetAllTaskModel({this.status, this.data});

  GetAllTaskModel.fromJson(Map<String, dynamic> json) {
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
  String? updateBy;
  int? userMasterCompanyMasterCompanyMasterID;
  String? userMasterCompanyMasterCompanyName;
  String? tasksStageTaskStage;

  int? userMasterUserMasterID;
  String? userMasterDisplayName;

  Data({
    this.userTasksID,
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
    this.userMasterCompanyMasterCompanyMasterID,
    this.userMasterCompanyMasterCompanyName,
    this.tasksStageTaskStage,
    //
    this.userMasterUserMasterID,
    this.userMasterDisplayName,
  });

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
    userMasterCompanyMasterCompanyMasterID = json['userMaster.companyMaster.companyMasterID'];
    userMasterCompanyMasterCompanyName = json['userMaster.companyMaster.companyName'];
    tasksStageTaskStage = json['tasks_stage.TaskStage'];

    userMasterUserMasterID = json['userMaster.userMasterID'];
    userMasterDisplayName = json['userMaster.displayName'];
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
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['userMaster.companyMaster.companyMasterID'] = this.userMasterCompanyMasterCompanyMasterID;
    data['userMaster.companyMaster.companyName'] = this.userMasterCompanyMasterCompanyName;
    data['tasks_stage.TaskStage'] = this.tasksStageTaskStage;

    data['userMaster.userMasterID'] = this.userMasterUserMasterID;
    data['userMaster.displayName'] = this.userMasterDisplayName;

    return data;
  }
}
