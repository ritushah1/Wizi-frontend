class GetCheckListQuestionModel {
  int? status;
  List<Data>? data;
  String? date;
  String? presentDate;

  GetCheckListQuestionModel({this.status, this.data, this.date, this.presentDate});

  GetCheckListQuestionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    date = json['date'];
    presentDate = json['presentDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['date'] = this.date;
    data['presentDate'] = this.presentDate;
    return data;
  }
}

class Data {
  int? checkListQuestionID;
  String? checkListQuestion;
  int? checkListID;
  int? status;
  String? createBy;
  String? createByIp;
  String? createdAt;
  String? updatedAt;
  String? currentDate;

  Data(
      {this.checkListQuestionID,
      this.checkListQuestion,
      this.checkListID,
      this.status,
      this.createBy,
      this.createByIp,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    checkListQuestionID = json['checkListQuestionID'];
    checkListQuestion = json['checkListQuestion'];
    checkListID = json['checkListID'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['checkListQuestionID'] = this.checkListQuestionID;
    data['checkListQuestion'] = this.checkListQuestion;
    data['checkListID'] = this.checkListID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
