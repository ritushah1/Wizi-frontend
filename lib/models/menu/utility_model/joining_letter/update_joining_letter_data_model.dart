class UpdateJoiningLetterDataModel {
  int? status;
  Data? data;

  UpdateJoiningLetterDataModel({this.status, this.data});

  UpdateJoiningLetterDataModel.fromJson(Map<String, dynamic> json) {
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
  int? joiningLetterID;
  String? joiningLetterName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  bool? setReferenceNumber;
  String? prefix;
  String? refNoFormat;
  dynamic startingSequence;
  dynamic currentSequence;
  bool? resetRefNumber;
  int? companyMasterID;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.joiningLetterID,
      this.joiningLetterName,
      this.letterTemplate,
      this.letterHead,
      this.status,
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
    joiningLetterID = json['joiningLetterID'];
    joiningLetterName = json['joiningLetterName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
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
    data['joiningLetterID'] = this.joiningLetterID;
    data['joiningLetterName'] = this.joiningLetterName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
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
