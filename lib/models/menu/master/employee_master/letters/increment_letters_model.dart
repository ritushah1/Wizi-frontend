class IncrementLettersModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  IncrementLettersModel({this.status, this.data, this.totalcount});

  IncrementLettersModel.fromJson(Map<String, dynamic> json) {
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
  int? incrementLetterID;
  String? incrementLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.incrementLetterID,
        this.incrementLetterName,
        this.letterTemplate,
        this.letterHead,
        this.status,
        this.companyMasterID,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    incrementLetterID = json['incrementLetterID'];
    incrementLetterName = json['incrementLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['incrementLetterID'] = this.incrementLetterID;
    data['incrementLetterName'] = this.incrementLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
