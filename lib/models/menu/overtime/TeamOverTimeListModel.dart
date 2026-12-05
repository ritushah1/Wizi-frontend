class TeamOverTimeListModel {
  int? status;
  List<Data>? data;
  int? totalCount;

  TeamOverTimeListModel({this.status, this.data, this.totalCount});

  TeamOverTimeListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalCount = json['totalCount'];
  }
}

class Data {
  int? teamOvertimePlanningID;
  String? date;
  String? description;
  int? createBy;
  String? createdAt;
  String? updatedAt;
  CreatedBy? createdBy;
  CreatedBy? updatedBy; // Adding updatedBy as it is present in details
  List<Details>? details;

  Data(
      {this.teamOvertimePlanningID,
      this.date,
      this.description,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.createdBy,
      this.updatedBy,
      this.details});

  Data.fromJson(Map<String, dynamic> json) {
    teamOvertimePlanningID = json['teamOvertimePlanningID'];
    date = json['date'];
    description = json['description'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createdBy = json['createdBy'] != null
        ? CreatedBy.fromJson(json['createdBy'])
        : null;
    updatedBy = json['updatedBy'] != null
        ? CreatedBy.fromJson(json['updatedBy'])
        : null;
    if (json['details'] != null) {
      details = <Details>[];
      json['details'].forEach((v) {
        details!.add(Details.fromJson(v));
      });
    }
  }
}

class CreatedBy {
  String? displayName;

  CreatedBy({this.displayName});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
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
