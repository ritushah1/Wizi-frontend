class ExperienceLettersListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ExperienceLettersListModel({this.status, this.data, this.totalcount});

  ExperienceLettersListModel.fromJson(Map<String, dynamic> json) {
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
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? experienceLetterID;
  String? experienceLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.experienceLetterID,
        this.experienceLetterName,
        this.letterTemplate,
        this.letterHead,
        this.status,
        this.companyMasterID,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    experienceLetterID = json['experienceLetterID'];
    experienceLetterName = json['experienceLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['experienceLetterID'] = this.experienceLetterID;
    data['experienceLetterName'] = this.experienceLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
