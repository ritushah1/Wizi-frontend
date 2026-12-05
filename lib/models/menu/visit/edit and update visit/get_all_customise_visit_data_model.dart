class GetAllCustomiseVisitDataModel {
  int? status;
  List<Data>? data;

  GetAllCustomiseVisitDataModel({this.status, this.data});

  GetAllCustomiseVisitDataModel.fromJson(Map<String, dynamic> json) {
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
  int? visitFormCustomizeValueID;
  int? visitFormCustomizeID;
  int? visitID;
  String? value;
  VisitFormCustomize? visitFormCustomize;

  Data(
      {this.visitFormCustomizeValueID,
      this.visitFormCustomizeID,
      this.visitID,
      this.value,
      this.visitFormCustomize});

  Data.fromJson(Map<String, dynamic> json) {
    visitFormCustomizeValueID = json['visitFormCustomizeValueID'];
    visitFormCustomizeID = json['visitFormCustomizeID'];
    visitID = json['visitID'];
    value = json['value'];
    visitFormCustomize = json['visitFormCustomize'] != null
        ? new VisitFormCustomize.fromJson(json['visitFormCustomize'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitFormCustomizeValueID'] = this.visitFormCustomizeValueID;
    data['visitFormCustomizeID'] = this.visitFormCustomizeID;
    data['visitID'] = this.visitID;
    data['value'] = this.value;
    if (this.visitFormCustomize != null) {
      data['visitFormCustomize'] = this.visitFormCustomize!.toJson();
    }
    return data;
  }
}

class VisitFormCustomize {
  int? visitFormCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;

  VisitFormCustomize(
      {this.visitFormCustomizeID, this.fieldLabel, this.inputType, this.value, this.isRequired});

  VisitFormCustomize.fromJson(Map<String, dynamic> json) {
    visitFormCustomizeID = json['visitFormCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value'] == null ? [] : json['value']?.cast<String>();
    isRequired = json['isRequired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitFormCustomizeID'] = this.visitFormCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['isRequired'] = this.isRequired;
    return data;
  }
}
