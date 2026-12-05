class MyCheckListModel {
  int? status;
  String? message;
  List<MycheckListData>? data;
  int? totalcount;
  int? id;
  String? date;

  MyCheckListModel({this.status, this.message, this.data, this.id, this.totalcount, this.date});

  MyCheckListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    id = json['id'];
    if (json['data'] != null) {
      data = <MycheckListData>[];
      json['data'].forEach((v) {
        data!.add(new MycheckListData.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    data['id'] = this.id;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    data['date'] = this.date;
    return data;
  }
}

class MycheckListData {
  int? userChecklistID;
  int? checkListID;
  int? userMasterID;
  String? date;
  List<int>? filledChecklistQID;
  int? status;
  int? checklistCheckListID;
  String? checklistCheckListName;
  int? checklistPastdays;
  int? checklistDesignationId;
  int? checklistStatus;
  int? userMasterUserMasterID;
  String? userMasterFirstName;
  String? userMasterMiddleName;
  String? userMasterLastName;
  String? userMasterDisplayName;
  String? userMasterUserNumber;

  MycheckListData({
    this.userChecklistID,
    this.checkListID,
    this.userMasterID,
    this.date,
    this.filledChecklistQID,
    this.status,
    this.checklistCheckListID,
    this.checklistCheckListName,
    this.checklistPastdays,
    this.checklistDesignationId,
    this.checklistStatus,
    this.userMasterUserMasterID,
    this.userMasterFirstName,
    this.userMasterMiddleName,
    this.userMasterLastName,
    this.userMasterDisplayName,
    this.userMasterUserNumber,
  });

  MycheckListData.fromJson(Map<String, dynamic> json) {
    userChecklistID = json['userChecklistID'];
    checkListID = json['checkListID'];
    userMasterID = json['userMasterID'];
    date = json['date'];
    filledChecklistQID = json['filledChecklistQID']?.cast<int>();
    status = json['status'];
    checklistCheckListID = json['checklist.checkListID'];
    checklistCheckListName = json['checklist.checkListName'];
    checklistPastdays = json['checklist.pastdays'];
    checklistDesignationId = json['checklist.designationId'];
    checklistStatus = json['checklist.status'];
    userMasterUserMasterID = json['userMaster.userMasterID'];
    userMasterFirstName = json['userMaster.firstName'];
    userMasterMiddleName = json['userMaster.middleName'];
    userMasterLastName = json['userMaster.lastName'];
    userMasterDisplayName = json['userMaster.displayName'];
    userMasterUserNumber = json['userMaster.userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userChecklistID'] = this.userChecklistID;
    data['checkListID'] = this.checkListID;
    data['userMasterID'] = this.userMasterID;
    data['date'] = this.date;
    data['filledChecklistQID'] = this.filledChecklistQID;
    data['status'] = this.status;
    data['checklist.checkListID'] = this.checklistCheckListID;
    data['checklist.checkListName'] = this.checklistCheckListName;
    data['checklist.pastdays'] = this.checklistPastdays;
    data['checklist.designationId'] = this.checklistDesignationId;
    data['checklist.status'] = this.checklistStatus;
    data['userMaster.userMasterID'] = this.userMasterUserMasterID;
    data['userMaster.firstName'] = this.userMasterFirstName;
    data['userMaster.middleName'] = this.userMasterMiddleName;
    data['userMaster.lastName'] = this.userMasterLastName;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['userMaster.userNumber'] = this.userMasterUserNumber;
    return data;
  }
}
