class UpdateTaskStageModel {
  int? status;
  Data? data;

  UpdateTaskStageModel({this.status, this.data});

  UpdateTaskStageModel.fromJson(Map<String, dynamic> json) {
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
  int? tasksStagesID;
  String? taskStage;
  int? companyMasterID;
  int? status;

  Data({this.tasksStagesID, this.taskStage, this.companyMasterID, this.status});

  Data.fromJson(Map<String, dynamic> json) {
    tasksStagesID = json['tasks_stagesID'];
    taskStage = json['TaskStage'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tasks_stagesID'] = this.tasksStagesID;
    data['TaskStage'] = this.taskStage;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
