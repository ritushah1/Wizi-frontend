class viewVisitReportModel {
  int? status;
  List<Data>? data;

  viewVisitReportModel({this.status, this.data});

  viewVisitReportModel.fromJson(Map<String, dynamic> json) {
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
  int? visitReportCustomizeValueID;
  int? visitReportCustomizeID;
  int? visitID;
  String? value;
  String? createBy;
  String? updateBy;
  VisitReportCustomize? visitReportCustomize;

  Data(
      {this.visitReportCustomizeValueID,
      this.visitReportCustomizeID,
      this.visitID,
      this.value,
      this.createBy,
      this.updateBy,
      this.visitReportCustomize});

  Data.fromJson(Map<String, dynamic> json) {
    visitReportCustomizeValueID = json['visitReportCustomizeValueID'];
    visitReportCustomizeID = json['visitReportCustomizeID'];
    visitID = json['visitID'];
    value = json['value'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    visitReportCustomize = json['visitReportCustomize'] != null
        ? new VisitReportCustomize.fromJson(json['visitReportCustomize'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportCustomizeValueID'] = this.visitReportCustomizeValueID;
    data['visitReportCustomizeID'] = this.visitReportCustomizeID;
    data['visitID'] = this.visitID;
    data['value'] = this.value;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.visitReportCustomize != null) {
      data['visitReportCustomize'] = this.visitReportCustomize!.toJson();
    }
    return data;
  }
}

class VisitReportCustomize {
  int? visitReportCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  int? visitReportMasterID;

  VisitReportCustomize(
      {this.visitReportCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.value,
      this.isRequired,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.visitReportMasterID});

  VisitReportCustomize.fromJson(Map<String, dynamic> json) {
    visitReportCustomizeID = json['visitReportCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    visitReportMasterID = json['visitReportMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportCustomizeID'] = this.visitReportCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['isRequired'] = this.isRequired;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['visitReportMasterID'] = this.visitReportMasterID;
    return data;
  }
}
