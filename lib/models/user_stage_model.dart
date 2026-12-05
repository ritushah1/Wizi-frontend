class UserStageModel {
  int? status;
  List<StageData>? data;

  UserStageModel({this.status, this.data});

  UserStageModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <StageData>[];
      json['data'].forEach((v) {
        data!.add(new StageData.fromJson(v));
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

class StageData {
  int? tasksStagesID;
  String? taskStage;

  StageData({
    this.tasksStagesID,
    this.taskStage,
  });

  StageData.fromJson(Map<String, dynamic> json) {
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
