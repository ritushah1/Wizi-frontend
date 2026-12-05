class GetLetterTemplateDataModel {
  int? status;
  Data? data;

  GetLetterTemplateDataModel({this.status, this.data});

  GetLetterTemplateDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? letterTemplateID;
  int? companyMasterID;
  int? letterTypeID;
  String? letter;
  String? path;
  String? letterhead;
  String? status;

  Data(
      {this.letterTemplateID,
      this.companyMasterID,
      this.letterTypeID,
      this.letter,
      this.path,
      this.letterhead,
      this.status});

  Data.fromJson(Map<String, dynamic> json) {
    letterTemplateID = json['letterTemplateID'];
    companyMasterID = json['companyMasterID'];
    letterTypeID = json['letterTypeID'];
    letter = json['letter'];
    path = json['path'];
    letterhead = json['letterhead'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['letterTemplateID'] = this.letterTemplateID;
    data['companyMasterID'] = this.companyMasterID;
    data['letterTypeID'] = this.letterTypeID;
    data['letter'] = this.letter;
    data['path'] = this.path;
    data['letterhead'] = this.letterhead;
    data['status'] = this.status;
    return data;
  }
}
