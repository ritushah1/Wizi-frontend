class GetCheckListModel {
  int? status;
  String? message;
  List<Data>? data;

  GetCheckListModel({this.status, this.message, this.data});

  GetCheckListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? checkListID;
  String? checkListName;
  int? pastdays;

  Data({
    this.checkListID,
    this.checkListName,
    this.pastdays,
  });

  Data.fromJson(Map<String, dynamic> json) {
    checkListID = json['checkListID'];
    checkListName = json['checkListName'];
    pastdays = json['pastdays'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['checkListID'] = this.checkListID;
    data['checkListName'] = this.checkListName;
    data['pastdays'] = this.pastdays;
    return data;
  }
}
