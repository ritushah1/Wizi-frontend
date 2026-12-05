class EditCheckListDataModel {
  int? status;
  String? message;
  Data? data;

  EditCheckListDataModel({this.status, this.message, this.data});

  EditCheckListDataModel.fromJson(Map<String, dynamic> json) {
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
  int? checkListID;
  int? userMasterID;
  String? date;
  List<int>? filledChecklistQID;
  List<String>? filledChecklistQDate;
  Data({
    this.checkListID,
    this.userMasterID,
    this.date,
    this.filledChecklistQID,
    this.filledChecklistQDate,
  });

  Data.fromJson(Map<String, dynamic> json) {
    checkListID = json['checkListID'];
    userMasterID = json['userMasterID'];
    date = json['date'];
    filledChecklistQID = json['filledChecklistQID']?.cast<int>();
    filledChecklistQDate = json['filledChecklistQDate']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['checkListID'] = this.checkListID;
    data['userMasterID'] = this.userMasterID;
    data['date'] = this.date;
    data['filledChecklistQID'] = this.filledChecklistQID;
    data['filledChecklistQDate'] = this.filledChecklistQDate;

    return data;
  }
}

class Checklist {
  int? checkListID;
  String? checkListName;
  int? pastdays;
  int? designationId;
  int? status;

  Checklist({
    this.checkListID,
    this.checkListName,
    this.pastdays,
    this.designationId,
    this.status,
  });

  Checklist.fromJson(Map<String, dynamic> json) {
    checkListID = json['checkListID'];
    checkListName = json['checkListName'];
    pastdays = json['pastdays'];
    designationId = json['designationId'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['checkListID'] = this.checkListID;
    data['checkListName'] = this.checkListName;
    data['pastdays'] = this.pastdays;
    data['designationId'] = this.designationId;
    data['status'] = this.status;
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;

  UserMaster({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    return data;
  }
}
