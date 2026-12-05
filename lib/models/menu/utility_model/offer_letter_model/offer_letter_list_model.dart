class OfferLetterListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  OfferLetterListModel({this.status, this.data, this.totalcount});

  OfferLetterListModel.fromJson(Map<String, dynamic> json) {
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
  int? offerLetterID;
  String? offerLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  bool? setReferenceNumber;
  String? prefix;
  String? refNoFormat;
  dynamic startingSequence;
  dynamic currentSequence;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.offerLetterID,
      this.offerLetterName,
      this.letterTemplate,
      this.letterHead,
      this.status,
      this.setReferenceNumber,
      this.prefix,
      this.refNoFormat,
      this.startingSequence,
      this.currentSequence,
      this.companyMasterID,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    offerLetterID = json['offerLetterID'];
    offerLetterName = json['offerLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    setReferenceNumber = json['setReferenceNumber'];
    prefix = json['prefix'];
    refNoFormat = json['refNoFormat'];
    startingSequence = json['startingSequence'];
    currentSequence = json['currentSequence'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['offerLetterID'] = this.offerLetterID;
    data['offerLetterName'] = this.offerLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['setReferenceNumber'] = this.setReferenceNumber;
    data['prefix'] = this.prefix;
    data['refNoFormat'] = this.refNoFormat;
    data['startingSequence'] = this.startingSequence;
    data['currentSequence'] = this.currentSequence;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
