class TaskTrackStageModel {
  int? status;
  List<StageTrackData>? data;

  TaskTrackStageModel({this.status, this.data});

  TaskTrackStageModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <StageTrackData>[];
      json['data'].forEach((v) {
        data!.add(new StageTrackData.fromJson(v));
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

class StageTrackData {
  int? taskremarkID;
  String? remark;
  String? tasksStagesID;
  String? userTasksID;
  int? status;
  String? createBy;
  String? attachment;
  String? createdAt;
  String? updatedAt;
  TasksStage? tasksStage;

  StageTrackData(
      {this.taskremarkID,
      this.remark,
      this.tasksStagesID,
      this.userTasksID,
      this.status,
      this.createBy,
      this.attachment,
      this.createdAt,
      this.updatedAt,
      this.tasksStage});

  StageTrackData.fromJson(Map<String, dynamic> json) {
    taskremarkID = json['taskremarkID'];
    remark = json['remark'];
    tasksStagesID = json['tasks_stagesID'];
    userTasksID = json['user_TasksID'];
    status = json['status'];
    createBy = json['createBy'];
    attachment = json['attachment'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    tasksStage = json['tasks_stage'] != null ? new TasksStage.fromJson(json['tasks_stage']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['taskremarkID'] = this.taskremarkID;
    data['remark'] = this.remark;
    data['tasks_stagesID'] = this.tasksStagesID;
    data['user_TasksID'] = this.userTasksID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['attachment'] = this.attachment;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.tasksStage != null) {
      data['tasks_stage'] = this.tasksStage!.toJson();
    }
    return data;
  }
}

class TasksStage {
  int? tasksStagesID;
  String? taskStage;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  TasksStage(
      {this.tasksStagesID,
      this.taskStage,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt});

  TasksStage.fromJson(Map<String, dynamic> json) {
    tasksStagesID = json['tasks_stagesID'];
    taskStage = json['TaskStage'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tasks_stagesID'] = this.tasksStagesID;
    data['TaskStage'] = this.taskStage;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
