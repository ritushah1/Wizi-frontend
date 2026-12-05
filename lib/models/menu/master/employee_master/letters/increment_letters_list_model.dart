class IncrementLetterModel {
  int? status;
  List<Data>? data;

  IncrementLetterModel({this.status, this.data});

  IncrementLetterModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? label;
  String? path;
  String? htmlContent;
  String? incrementLetterID;
  String? userincrementLetterID;

  Data(
      {this.label,
        this.path,
        this.htmlContent,
        this.incrementLetterID,
        this.userincrementLetterID});

  Data.fromJson(Map<String, dynamic> json) {
    label = json['label'];
    path = json['path'];
    htmlContent = json['htmlContent'];
    incrementLetterID = json['incrementLetterID'];
    userincrementLetterID = json['userincrementLetterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['label'] = this.label;
    data['path'] = this.path;
    data['htmlContent'] = this.htmlContent;
    data['incrementLetterID'] = this.incrementLetterID;
    data['userincrementLetterID'] = this.userincrementLetterID;
    return data;
  }
}
