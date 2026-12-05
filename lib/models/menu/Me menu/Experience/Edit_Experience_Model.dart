class EditExperienceModel {
  int? status;
  Data? data;

  EditExperienceModel({this.status, this.data});

  EditExperienceModel.fromJson(Map<String, dynamic> json) {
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
  int? userExperienceID;
  String? designation;
  String? fromDate;
  String? toDate;
  String? organization;
  List<String>? roleRespo;

  Data({
    this.userExperienceID,
    this.designation,
    this.fromDate,
    this.toDate,
    this.organization,
    this.roleRespo,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userExperienceID = json['userExperienceID'];
    designation = json['designation'];
    fromDate = json['fromDate'];
    toDate = json['toDate'];
    organization = json['organization'];
    roleRespo = json['roleRespo']?.cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userExperienceID'] = this.userExperienceID;
    data['designation'] = this.designation;
    data['fromDate'] = this.fromDate;
    data['toDate'] = this.toDate;
    data['organization'] = this.organization;
    data['roleRespo'] = this.roleRespo;
    return data;
  }
}
