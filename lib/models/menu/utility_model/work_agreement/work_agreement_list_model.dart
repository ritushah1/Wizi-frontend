class WorkAgreementListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  WorkAgreementListModel({this.status, this.data, this.totalcount});

  WorkAgreementListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? workAgreementID;
  String? workAgreementName;
  String? letterTemplate;
  String? letterHead;
  int? status;
  String? createBy;
  dynamic updateBy;
  dynamic createByIp;
  dynamic updateByIp;
  bool? setReferenceNumber;
  String? prefix;
  String? refNoFormat;
  int? startingSequence;
  int? currentSequence;
  bool? resetRefNumber;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data({
    this.workAgreementID,
    this.workAgreementName,
    this.letterTemplate,
    this.letterHead,
    this.status,
    this.createBy,
    this.updateBy,
    this.createByIp,
    this.updateByIp,
    this.setReferenceNumber,
    this.prefix,
    this.refNoFormat,
    this.startingSequence,
    this.currentSequence,
    this.resetRefNumber,
    this.createdAt,
    this.updatedAt,
    this.companyMasterID,
    this.companyMasterCompanyName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    workAgreementID = json['workAgreementID'];
    workAgreementName = json['workAgreementName'];
    letterTemplate = json['letterTemplate'];
    letterHead = json['letterHead'];
    status = json['status'];
    createBy = json['createBy']?.toString();
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    setReferenceNumber = json['setReferenceNumber'];
    prefix = json['prefix'];
    refNoFormat = json['refNoFormat'];
    startingSequence = json['startingSequence'];
    currentSequence = json['currentSequence'];
    resetRefNumber = json['resetRefNumber'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['workAgreementID'] = this.workAgreementID;
    data['workAgreementName'] = this.workAgreementName;
    data['letterTemplate'] = this.letterTemplate;
    data['letterHead'] = this.letterHead;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['setReferenceNumber'] = this.setReferenceNumber;
    data['prefix'] = this.prefix;
    data['refNoFormat'] = this.refNoFormat;
    data['startingSequence'] = this.startingSequence;
    data['currentSequence'] = this.currentSequence;
    data['resetRefNumber'] = this.resetRefNumber;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
