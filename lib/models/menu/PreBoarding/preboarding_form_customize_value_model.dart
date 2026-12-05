class PreBoardingFormCustomizeValueModel {
  int? status;
  List<Data>? data;

  PreBoardingFormCustomizeValueModel({this.status, this.data});

  PreBoardingFormCustomizeValueModel.fromJson(Map<String, dynamic> json) {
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
  int? preboardingFormCustomizeValueID;
  int? preboardingFormCustomizeID;
  int? preboardingID;
  String? value;
  String? documentNumber;
  String? docFrontPhoto;
  String? docBackPhoto;
  PreboardingFormCustomize? preboardingFormCustomize;

  Data(
      {this.preboardingFormCustomizeValueID,
      this.preboardingFormCustomizeID,
      this.preboardingID,
      this.value,
      this.documentNumber,
      this.docFrontPhoto,
      this.docBackPhoto,
      this.preboardingFormCustomize});

  Data.fromJson(Map<String, dynamic> json) {
    preboardingFormCustomizeValueID = json['preboardingFormCustomizeValueID'];
    preboardingFormCustomizeID = json['preboardingFormCustomizeID'];
    preboardingID = json['preboardingID'];
    value = json['value'];
    documentNumber = json['documentNumber'];
    docFrontPhoto = json['docFrontPhoto'];
    docBackPhoto = json['docBackPhoto'];
    preboardingFormCustomize = json['preboardingFormCustomize'] != null
        ? new PreboardingFormCustomize.fromJson(json['preboardingFormCustomize'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingFormCustomizeValueID'] = this.preboardingFormCustomizeValueID;
    data['preboardingFormCustomizeID'] = this.preboardingFormCustomizeID;
    data['preboardingID'] = this.preboardingID;
    data['value'] = this.value;
    data['documentNumber'] = this.documentNumber;
    data['docFrontPhoto'] = this.docFrontPhoto;
    data['docBackPhoto'] = this.docBackPhoto;
    if (this.preboardingFormCustomize != null) {
      data['preboardingFormCustomize'] = this.preboardingFormCustomize!.toJson();
    }
    return data;
  }
}

class PreboardingFormCustomize {
  int? preboardingFormCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  String? mousehovermessage;
  bool? isRequired;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  int? sortingindex;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;

  PreboardingFormCustomize(
      {this.preboardingFormCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.value,
      this.mousehovermessage,
      this.isRequired,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.sortingindex,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID});

  PreboardingFormCustomize.fromJson(Map<String, dynamic> json) {
    preboardingFormCustomizeID = json['preboardingFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    mousehovermessage = json['mousehovermessage'];
    isRequired = json['isRequired'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    sortingindex = json['sortingindex'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['preboardingFormCustomizeID'] = this.preboardingFormCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['mousehovermessage'] = this.mousehovermessage;
    data['isRequired'] = this.isRequired;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['sortingindex'] = this.sortingindex;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
