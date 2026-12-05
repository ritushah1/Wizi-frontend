class MainSubTaskTabModel {
  int? status;
  List<Data>? data;

  MainSubTaskTabModel({this.status, this.data});

  MainSubTaskTabModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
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
  List<dynamic>? allTaskStage;
  String? taskStatus;
  dynamic parentuserTasksID;
  String? taskWeightage;
  String? hasSubTask;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? userMasterUserMasterID;
  String? userMasterFirstName;
  String? userMasterMiddleName;
  String? userMasterLastName;
  String? userMasterDisplayName;
  String? userMasterUserNumber;
  String? userMasterCompanyMasterId;
  String? userMasterCreateBy;
  String? userMasterUpdateBy;
  int? userMasterCompanyMasterCompanyMasterID;
  String? userMasterCompanyMasterCompanyName;
  String? userMasterCompanyMasterCompanyAddress;
  String? userMasterCompanyMasterStatus;
  String? userMasterCompanyMasterCreateBy;
  String? userMasterCompanyMasterUpdateBy;
  int? tasksStageTasksStagesID;
  String? tasksStageTaskStage;
  int? tasksStageCompanyMasterID;
  int? tasksStageStatus;
  String? tasksStageCreateBy;
  dynamic tasksStageUpdateBy;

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
        this.updateByIp,
        this.createdAt,
        this.updatedAt,
        this.userMasterUserMasterID,
        this.userMasterFirstName,
        this.userMasterMiddleName,
        this.userMasterLastName,
        this.userMasterDisplayName,
        this.userMasterUserNumber,
        this.userMasterCompanyMasterId,
        this.userMasterCreateBy,
        this.userMasterUpdateBy,
        this.userMasterCompanyMasterCompanyMasterID,
        this.userMasterCompanyMasterCompanyName,
        this.userMasterCompanyMasterCompanyAddress,
        this.userMasterCompanyMasterStatus,
        this.userMasterCompanyMasterCreateBy,
        this.userMasterCompanyMasterUpdateBy,
        this.tasksStageTasksStagesID,
        this.tasksStageTaskStage,
        this.tasksStageCompanyMasterID,
        this.tasksStageStatus,
        this.tasksStageCreateBy,
        this.tasksStageUpdateBy});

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
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterUserMasterID = json['userMaster.userMasterID'];
    userMasterFirstName = json['userMaster.firstName'];
    userMasterMiddleName = json['userMaster.middleName'];
    userMasterLastName = json['userMaster.lastName'];
    userMasterDisplayName = json['userMaster.displayName'];
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterCompanyMasterId = json['userMaster.companyMasterId'];
    userMasterCreateBy = json['userMaster.createBy'];
    userMasterUpdateBy = json['userMaster.updateBy'];
    userMasterCompanyMasterCompanyMasterID =
    json['userMaster.companyMaster.companyMasterID'];
    userMasterCompanyMasterCompanyName =
    json['userMaster.companyMaster.companyName'];
    userMasterCompanyMasterCompanyAddress =
    json['userMaster.companyMaster.companyAddress'];
    userMasterCompanyMasterStatus = json['userMaster.companyMaster.status'];
    userMasterCompanyMasterCreateBy = json['userMaster.companyMaster.createBy'];
    userMasterCompanyMasterUpdateBy = json['userMaster.companyMaster.updateBy'];
    tasksStageTasksStagesID = json['tasks_stage.tasks_stagesID'];
    tasksStageTaskStage = json['tasks_stage.TaskStage'];
    tasksStageCompanyMasterID = json['tasks_stage.companyMasterID'];
    tasksStageStatus = json['tasks_stage.status'];
    tasksStageCreateBy = json['tasks_stage.createBy'];
    tasksStageUpdateBy = json['tasks_stage.updateBy'];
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
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMaster.userMasterID'] = this.userMasterUserMasterID;
    data['userMaster.firstName'] = this.userMasterFirstName;
    data['userMaster.middleName'] = this.userMasterMiddleName;
    data['userMaster.lastName'] = this.userMasterLastName;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['userMaster.userNumber'] = this.userMasterUserNumber;
    data['userMaster.companyMasterId'] = this.userMasterCompanyMasterId;
    data['userMaster.createBy'] = this.userMasterCreateBy;
    data['userMaster.updateBy'] = this.userMasterUpdateBy;
    data['userMaster.companyMaster.companyMasterID'] =
        this.userMasterCompanyMasterCompanyMasterID;
    data['userMaster.companyMaster.companyName'] =
        this.userMasterCompanyMasterCompanyName;
    data['userMaster.companyMaster.companyAddress'] =
        this.userMasterCompanyMasterCompanyAddress;
    data['userMaster.companyMaster.status'] =
        this.userMasterCompanyMasterStatus;
    data['userMaster.companyMaster.createBy'] =
        this.userMasterCompanyMasterCreateBy;
    data['userMaster.companyMaster.updateBy'] =
        this.userMasterCompanyMasterUpdateBy;
    data['tasks_stage.tasks_stagesID'] = this.tasksStageTasksStagesID;
    data['tasks_stage.TaskStage'] = this.tasksStageTaskStage;
    data['tasks_stage.companyMasterID'] = this.tasksStageCompanyMasterID;
    data['tasks_stage.status'] = this.tasksStageStatus;
    data['tasks_stage.createBy'] = this.tasksStageCreateBy;
    data['tasks_stage.updateBy'] = this.tasksStageUpdateBy;
    return data;
  }
}
