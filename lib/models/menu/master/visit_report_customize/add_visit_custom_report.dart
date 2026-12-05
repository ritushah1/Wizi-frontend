class AddVisitCustomReport {
  int? status;
  String? message;
  Data? data;

  AddVisitCustomReport({this.status, this.message, this.data});

  AddVisitCustomReport.fromJson(Map<String, dynamic> json) {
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
  int? status;
  int? visitReportCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  int? companyMasterID;
  int? visitReportMasterID;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data(
      {this.status,
      this.visitReportCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.value,
      this.isRequired,
      this.companyMasterID,
      this.visitReportMasterID,
      this.createBy,
      this.createByIp,
      this.updatedAt,
      this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    visitReportCustomizeID = json['visitReportCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    companyMasterID = json['companyMasterID'];
    visitReportMasterID = json['visitReportMasterID'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['visitReportCustomizeID'] = this.visitReportCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['value'] = this.value;
    data['isRequired'] = this.isRequired;
    data['companyMasterID'] = this.companyMasterID;
    data['visitReportMasterID'] = this.visitReportMasterID;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
