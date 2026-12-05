class ReportTypeModel {
  int? status;
  String? message;
  List<ReportType>? data;

  ReportTypeModel({this.status, this.message, this.data});

  ReportTypeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <ReportType>[];
      json['data'].forEach((v) {
        data!.add(new ReportType.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ReportType {
  int? visitReportMasterID;
  String? visitReportName;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;

  ReportType(
      {this.visitReportMasterID,
      this.visitReportName,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID});

  ReportType.fromJson(Map<String, dynamic> json) {
    visitReportMasterID = json['visitReportMasterID'];
    visitReportName = json['visitReportName'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportMasterID'] = this.visitReportMasterID;
    data['visitReportName'] = this.visitReportName;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
