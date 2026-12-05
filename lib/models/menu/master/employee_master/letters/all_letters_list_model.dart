class AllLettersListModel {
  int? status;
  List<Data>? data;

  AllLettersListModel({this.status, this.data});

  AllLettersListModel.fromJson(Map<String, dynamic> json) {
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
  dynamic offerLetterID;
  dynamic joiningLetterID;
  dynamic experienceLetterID;
  dynamic terminationLetterID;
  dynamic appointmentLetterID;

  Data(
      {this.label,
        this.path,
        this.htmlContent,
        this.offerLetterID,
        this.joiningLetterID,
        this.experienceLetterID,
        this.terminationLetterID});

  Data.fromJson(Map<String, dynamic> json) {
    label = json['label'];
    path = json['path'];
    htmlContent = json['htmlContent'];
    offerLetterID = json['offerLetterID'];
    joiningLetterID = json['joiningLetterID'];
    appointmentLetterID = json['appointmentLetterID'];
    experienceLetterID = json['experienceLetterID'];
    terminationLetterID = json['terminationLetterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['label'] = this.label;
    data['path'] = this.path;
    data['htmlContent'] = this.htmlContent;
    data['offerLetterID'] = this.offerLetterID;
    data['joiningLetterID'] = this.joiningLetterID;
    data['appointmentLetterID'] = this.appointmentLetterID;
    data['experienceLetterID'] = this.experienceLetterID;
    data['terminationLetterID'] = this.terminationLetterID;
    return data;
  }
}
