class ReportCustomFieldsModel {
  int? status;
  String? message;
  List<ReportCustomField>? data;
  int? totalcount;

  ReportCustomFieldsModel({this.status, this.message, this.data, this.totalcount});

  ReportCustomFieldsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ReportCustomField>[];
      json['data'].forEach((v) {
        data!.add(new ReportCustomField.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class ReportCustomField {
  int? visitReportCustomizeID;
  String? fieldLabel;
  String? inputType;
  List<dynamic>? value;
  bool? isRequired;

  ReportCustomField({
    this.visitReportCustomizeID,
    this.fieldLabel,
    this.inputType,
    this.value,
    this.isRequired,
  });

  ReportCustomField.fromJson(Map<String, dynamic> json) {
    visitReportCustomizeID = json['visitReportCustomizeID'];
    fieldLabel = json['fieldLabel'];
    inputType = json['inputType'];
    if (json['value'] != null) {
      value = [];
      json['value'].forEach((v) {
        value!.add(v);
      });
    }
    isRequired = json['isRequired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportCustomizeID'] = this.visitReportCustomizeID;
    data['fieldLabel'] = this.fieldLabel;
    data['inputType'] = this.inputType;
    if (this.value != null) {
      data['value'] = this.value!.map((v) => v.toJson()).toList();
    }
    data['isRequired'] = this.isRequired;

    return data;
  }
}
