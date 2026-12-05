class visitReportMasterCustomizeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  visitReportMasterCustomizeModel({this.status, this.data, this.totalcount});

  visitReportMasterCustomizeModel.fromJson(Map<String, dynamic> json) {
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
  int? visitReportCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<String>? value;
  bool? isRequired;
  VisitReportMaster? visitReportMaster;

  Data(
      {this.visitReportCustomizeID,
      this.fieldLabel,
      this.inputType,
      this.value,
      this.isRequired,
      this.visitReportMaster});

  Data.fromJson(Map<String, dynamic> json) {
    visitReportCustomizeID = json['visitReportCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    value = json['value']?.cast<String>();
    isRequired = json['isRequired'];
    visitReportMaster = json['visitReportMaster'] != null
        ? new VisitReportMaster.fromJson(json['visitReportMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportCustomizeID'] = this.visitReportCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    data['isRequired'] = this.isRequired;
    if (this.visitReportMaster != null) {
      data['visitReportMaster'] = this.visitReportMaster!.toJson();
    }
    return data;
  }
}

class VisitReportMaster {
  String? visitReportName;

  VisitReportMaster({
    this.visitReportName,
  });

  VisitReportMaster.fromJson(Map<String, dynamic> json) {
    visitReportName = json['visitReportName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportName'] = this.visitReportName;
    return data;
  }
}
