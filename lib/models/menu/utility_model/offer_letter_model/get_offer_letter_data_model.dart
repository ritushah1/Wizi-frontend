class GetOfferLetterDataModel {
  int? status;
  Data? data;

  GetOfferLetterDataModel({this.status, this.data});

  GetOfferLetterDataModel.fromJson(Map<String, dynamic> json) {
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
  int? offerLetterID;
  String? offerLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  String? createBy;
  int? companyMasterID;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;
  bool? setReferenceNumber;
  String? prefix;
  String? refNoFormat;
  int? startingSequence;
  int? currentSequence;
  bool? resetRefNumber;

  Data(
      {this.offerLetterID,
      this.offerLetterName,
      this.letterTemplate,
      this.letterHead,
      this.status,
      this.createBy,
      this.setReferenceNumber,
      this.prefix,
      this.refNoFormat,
      this.startingSequence,
      this.currentSequence,
      this.resetRefNumber,
      this.companyMasterID,
      this.companyMasterCompanyMasterID,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    offerLetterID = json['offerLetterID'];
    offerLetterName = json['offerLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    createBy = json['createBy'];
    setReferenceNumber = json['setReferenceNumber'];
    prefix = json['prefix'];
    refNoFormat = json['refNoFormat'];
    startingSequence = json['startingSequence'];
    currentSequence = json['currentSequence'];
    resetRefNumber = json['resetRefNumber'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['offerLetterID'] = this.offerLetterID;
    data['offerLetterName'] = this.offerLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['setReferenceNumber'] = this.setReferenceNumber;
    data['prefix'] = this.prefix;
    data['refNoFormat'] = this.refNoFormat;
    data['startingSequence'] = this.startingSequence;
    data['currentSequence'] = this.currentSequence;
    data['resetRefNumber'] = this.resetRefNumber;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyMasterID'] = this.companyMasterCompanyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
