class ViewAdminCheckListModel {
  String? message;
  int? status;
  List<Data>? data;
  int? totalcount;

  ViewAdminCheckListModel({this.message, this.status, this.data, this.totalcount});

  ViewAdminCheckListModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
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
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? userChecklistID;
  int? checkListID;
  String? date;
  List<int>? filledChecklistQID;
  int? status;
  int? userMasterID;

  String? checklistCheckListName;

  int? userMasterUserMasterID;

  String? userMasterDisplayName;
  String? userMasterUserNumber;

  Data({
    this.userChecklistID,
    this.checkListID,
    this.date,
    this.filledChecklistQID,
    this.status,
    this.userMasterID,
    this.checklistCheckListName,
    this.userMasterUserMasterID,
    this.userMasterDisplayName,
    this.userMasterUserNumber,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userChecklistID = json['userChecklistID'];
    checkListID = json['checkListID'];
    date = json['date'];
    filledChecklistQID = json['filledChecklistQID']?.cast<int>();
    status = json['status'];

    checklistCheckListName = json['checklist.checkListName'];

    userMasterUserMasterID = json['userMaster.userMasterID'];

    userMasterDisplayName = json['userMaster.displayName'];
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterID = json['userMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userChecklistID'] = this.userChecklistID;
    data['checkListID'] = this.checkListID;
    data['date'] = this.date;
    data['filledChecklistQID'] = this.filledChecklistQID;
    data['status'] = this.status;

    data['checklist.checkListName'] = this.checklistCheckListName;

    data['userMaster.userMasterID'] = this.userMasterUserMasterID;

    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['userMaster.userNumber'] = this.userMasterUserNumber;
    data['userMasterID'] = this.userMasterID;

    return data;
  }
}
