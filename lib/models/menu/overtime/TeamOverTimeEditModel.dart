class TeamOverTimeEditModel {
  int? status;
  Data? data;

  TeamOverTimeEditModel({this.status, this.data});

  TeamOverTimeEditModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }
}

class Data {
  int? teamOvertimePlanningID;
  String? date;
  String? description;
  int? createBy;
  String? createdAt;
  String? updatedAt;
  List<Details>? details;
  CreatedBy? createdBy;

  Data(
      {this.teamOvertimePlanningID,
      this.date,
      this.description,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.details,
      this.createdBy});

  Data.fromJson(Map<String, dynamic> json) {
    teamOvertimePlanningID = json['teamOvertimePlanningID'];
    date = json['date'];
    description = json['description'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(Details.fromJson(v));
      });
    }
    createdBy = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
  }
}

class Details {
  int? teamOvertimePlanningDetailsID;
  int? userMasterID;
  int? teamOvertimePlanningID;
  int? createBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;

  Details(
      {this.teamOvertimePlanningDetailsID,
      this.userMasterID,
      this.teamOvertimePlanningID,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster});

  Details.fromJson(Map<String, dynamic> json) {
    teamOvertimePlanningDetailsID = json['teamOvertimePlanningDetailsID'];
    userMasterID = json['userMasterID'];
    teamOvertimePlanningID = json['teamOvertimePlanningID'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null
        ? UserMaster.fromJson(json['userMaster'])
        : null;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;

  UserMaster({this.userMasterID, this.displayName});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
  }
}

class CreatedBy {
  String? displayName;

  CreatedBy({this.displayName});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }
}
