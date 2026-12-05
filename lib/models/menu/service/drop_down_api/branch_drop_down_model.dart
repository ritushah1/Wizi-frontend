class BranchDropDownModel {
  int? status;
  String? message;
  Data? data;

  BranchDropDownModel({this.status, this.message, this.data});

  BranchDropDownModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? reportFormId;
  String? formName;
  int? companyMasterId;
  int? status;
  int? createdBy;
  String? createdAt;
  String? updatedAt;
  List<ReportFields>? reportFields;

  Data(
      {this.reportFormId,
        this.formName,
        this.companyMasterId,
        this.status,
        this.createdBy,
        this.createdAt,
        this.updatedAt,
        this.reportFields});

  Data.fromJson(Map<String, dynamic> json) {
    reportFormId = json['reportFormId'];
    formName = json['formName'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['reportFields'] != null) {
      reportFields = <ReportFields>[];
      json['reportFields'].forEach((v) {
        reportFields!.add(new ReportFields.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reportFormId'] = this.reportFormId;
    data['formName'] = this.formName;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.reportFields != null) {
      data['reportFields'] = this.reportFields!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReportFields {
  String? reportFieldId;
  String? reportFormId;
  String? fieldName;
  String? fieldType;
  String? fieldLabel;
  bool? fieldIsRequired;
  int? status;
  int? createdBy;
  String? createdAt;
  String? updatedAt;
  bool? fieldIsNeeded;

  ReportFields(
      {this.reportFieldId,
        this.reportFormId,
        this.fieldName,
        this.fieldType,
        this.fieldLabel,
        this.fieldIsRequired,
        this.status,
        this.createdBy,
        this.createdAt,
        this.updatedAt,
        this.fieldIsNeeded});

  ReportFields.fromJson(Map<String, dynamic> json) {
    reportFieldId = json['reportFieldId'];
    reportFormId = json['reportFormId'];
    fieldName = json['fieldName'];
    fieldType = json['fieldType'];
    fieldLabel = json['fieldLabel'];
    fieldIsRequired = json['fieldIsRequired'];
    status = json['status'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    fieldIsNeeded = json['fieldIsNeeded'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reportFieldId'] = this.reportFieldId;
    data['reportFormId'] = this.reportFormId;
    data['fieldName'] = this.fieldName;
    data['fieldType'] = this.fieldType;
    data['fieldLabel'] = this.fieldLabel;
    data['fieldIsRequired'] = this.fieldIsRequired;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['fieldIsNeeded'] = this.fieldIsNeeded;
    return data;
  }
}
