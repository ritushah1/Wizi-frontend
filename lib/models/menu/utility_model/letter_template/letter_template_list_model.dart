class LetterTemplateListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LetterTemplateListModel({this.status, this.data, this.totalcount});

  LetterTemplateListModel.fromJson(Map<String, dynamic> json) {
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
  int? letterTemplateID;
  int? companyMasterID;
  int? letterTypeID;
  String? letter;
  String? path;
  String? letterhead;
  String? status;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;
  int? letterTemplateTypeLetterTypeID;
  String? letterTemplateTypeLetterTypename;

  Data({
    this.letterTemplateID,
    this.companyMasterID,
    this.letterTypeID,
    this.letter,
    this.path,
    this.letterhead,
    this.status,
    this.companyMasterCompanyMasterID,
    this.companyMasterCompanyName,
    this.letterTemplateTypeLetterTypeID,
    this.letterTemplateTypeLetterTypename,
  });

  Data.fromJson(Map<String, dynamic> json) {
    letterTemplateID = json['letterTemplateID'];
    companyMasterID = json['companyMasterID'];
    letterTypeID = json['letterTypeID'];
    letter = json['letter'];
    path = json['path'];
    letterhead = json['letterhead'];
    status = json['status'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    letterTemplateTypeLetterTypeID = json['letterTemplateType.letterTypeID'];
    letterTemplateTypeLetterTypename = json['letterTemplateType.letterTypename'];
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
    data['companyMaster.companyMasterID'] = this.companyMasterCompanyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    data['letterTemplateType.letterTypeID'] = this.letterTemplateTypeLetterTypeID;
    data['letterTemplateType.letterTypename'] = this.letterTemplateTypeLetterTypename;
    return data;
  }
}
