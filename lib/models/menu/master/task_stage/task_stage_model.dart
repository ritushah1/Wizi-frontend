class TaskStageModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  TaskStageModel({this.status, this.data, this.totalcount});

  TaskStageModel.fromJson(Map<String, dynamic> json) {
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
  int? tasksStagesID;
  String? taskStage;
  int? companyMasterID;
  int? status;
  String? companyCompanyName;
  bool? delete;

  Data(
      {this.tasksStagesID,
        this.taskStage,
        this.companyMasterID,
        this.status,
        this.companyCompanyName,
        this.delete});

  Data.fromJson(Map<String, dynamic> json) {
    tasksStagesID = json['tasks_stagesID'];
    taskStage = json['TaskStage'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    companyCompanyName = json['company.companyName'];
    delete = json['delete'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['tasks_stagesID'] = this.tasksStagesID;
    data['TaskStage'] = this.taskStage;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['company.companyName'] = this.companyCompanyName;
    data['delete'] = this.delete;
    return data;
  }
}
