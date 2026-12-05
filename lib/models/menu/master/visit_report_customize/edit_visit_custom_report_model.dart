class EditVisitCustomReportModel {
  int? status;
  Data? data;

  EditVisitCustomReportModel({this.status, this.data});

  EditVisitCustomReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? visitReportCustomizeID;
  String? fieldLabel;
  String? index;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? status;
  String? createBy;
  CompanyMaster? companyMaster;
  VisitReportMaster? visitReportMaster;

  Data(
      {this.visitReportCustomizeID,
      this.fieldLabel,
      this.index,
      this.inputType,
      this.value,
      this.isRequired,
      this.status,
      this.createBy,
      this.companyMaster,
      this.visitReportMaster});

  Data.fromJson(Map<String, dynamic> json) {
    visitReportCustomizeID = json['visitReportCustomizeID'];
    fieldLabel = json['fieldLabel'];
    index = json['index']?.toString();
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    status = json['status'];
    createBy = json['createBy'];
    companyMaster =
        json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    visitReportMaster = json['visitReportMaster'] != null
        ? VisitReportMaster.fromJson(json['visitReportMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['visitReportCustomizeID'] = visitReportCustomizeID;
    data['fieldLabel'] = fieldLabel;
    data['index'] = index;
    data['inputType'] = inputType;
    data['value'] = value;
    data['isRequired'] = isRequired;
    data['status'] = status;
    data['createBy'] = createBy;
    if (companyMaster != null) {
      data['companyMaster'] = companyMaster!.toJson();
    }
    if (visitReportMaster != null) {
      data['visitReportMaster'] = visitReportMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;

  CompanyMaster({this.companyMasterID});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['companyMasterID'] = companyMasterID;
    return data;
  }
}

class VisitReportMaster {
  int? visitReportMasterID;

  VisitReportMaster({this.visitReportMasterID});

  VisitReportMaster.fromJson(Map<String, dynamic> json) {
    visitReportMasterID = json['visitReportMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['visitReportMasterID'] = visitReportMasterID;
    return data;
  }
}
