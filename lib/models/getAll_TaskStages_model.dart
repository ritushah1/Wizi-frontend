class GetAllTaskStagesModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  GetAllTaskStagesModel({this.status, this.data, this.totalcount});

  GetAllTaskStagesModel.fromJson(Map<String, dynamic> json) {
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
  bool isSelected = false;
  int? tasksStagesID;
  String? taskStage;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  String? companyCompanyName;
  bool? delete;

  Data(
      {this.tasksStagesID,
      this.taskStage,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.companyCompanyName,
      this.delete});

  Data.fromJson(Map<String, dynamic> json) {
    tasksStagesID = json['tasks_stagesID'];
    taskStage = json['TaskStage'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];

    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyCompanyName = json['company.companyName'];
    delete = json['delete'];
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
    data['company.companyName'] = this.companyCompanyName;
    data['delete'] = this.delete;
    return data;
  }
}
