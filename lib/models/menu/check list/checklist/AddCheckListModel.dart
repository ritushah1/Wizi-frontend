class AddCheckListModel {
  int? status;
  String? message;
  Data? data;

  AddCheckListModel({this.status, this.message, this.data});

  AddCheckListModel.fromJson(Map<String, dynamic> json) {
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
  int? status;
  int? checkListID;
  int? designationId;
  String? checkListName;
  int? pastdays;

  Data({
    this.status,
    this.checkListID,
    this.designationId,
    this.checkListName,
    this.pastdays,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    checkListID = json['checkListID'];
    designationId = json['designationId'];
    checkListName = json['checkListName'];
    pastdays = json['pastdays'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['checkListID'] = this.checkListID;
    data['designationId'] = this.designationId;
    data['checkListName'] = this.checkListName;
    data['pastdays'] = this.pastdays;

    return data;
  }
}
