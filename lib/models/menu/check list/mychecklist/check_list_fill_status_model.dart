class checkListFillStatusModel {
  int? status;
  String? message;
  Data? data;

  checkListFillStatusModel({this.status, this.message, this.data});

  checkListFillStatusModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? userChecklistID;
  int? checkListID;
  int? userMasterID;
  String? date;
  List<int>? filledChecklistQID;
  List<String>? filledChecklistQDate;
  int? status;
  String? createBy;
  String? createdAt;
  Checklist? checklist;

  Data({
    this.userChecklistID,
    this.checkListID,
    this.userMasterID,
    this.date,
    this.filledChecklistQID,
    this.filledChecklistQDate,
    this.status,
    this.createBy,
    this.createdAt,
    this.checklist,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userChecklistID = json['userChecklistID'];
    checkListID = json['checkListID'];
    userMasterID = json['userMasterID'];
    date = json['date'];
    filledChecklistQID = json['filledChecklistQID']?.cast<int>();
    filledChecklistQDate = json['filledChecklistQDate']?.cast<String>();
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    checklist = json['checklist'] != null ? new Checklist.fromJson(json['checklist']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userChecklistID'] = this.userChecklistID;
    data['checkListID'] = this.checkListID;
    data['userMasterID'] = this.userMasterID;
    data['date'] = this.date;
    data['filledChecklistQID'] = this.filledChecklistQID;
    data['filledChecklistQDate'] = this.filledChecklistQDate;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    if (this.checklist != null) {
      data['checklist'] = this.checklist!.toJson();
    }

    return data;
  }
}

class Checklist {
  int? checkListID;
  String? checkListName;
  int? pastdays;
  int? designationId;
  int? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;

  Checklist(
      {this.checkListID,
      this.checkListName,
      this.pastdays,
      this.designationId,
      this.status,
      this.createBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt});

  Checklist.fromJson(Map<String, dynamic> json) {
    checkListID = json['checkListID'];
    checkListName = json['checkListName'];
    pastdays = json['pastdays'];
    designationId = json['designationId'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['checkListID'] = this.checkListID;
    data['checkListName'] = this.checkListName;
    data['pastdays'] = this.pastdays;
    data['designationId'] = this.designationId;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
