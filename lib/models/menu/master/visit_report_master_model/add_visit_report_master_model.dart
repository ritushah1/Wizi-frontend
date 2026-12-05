class AddVisitReportModel {
  int? status;
  String? message;
  Data? data;

  AddVisitReportModel({this.status, this.message, this.data});

  AddVisitReportModel.fromJson(Map<String, dynamic> json) {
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
  int? visitReportMasterID;
  String? visitReportName;
  int? companyMasterID;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.visitReportMasterID,
    this.visitReportName,
    this.companyMasterID,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    visitReportMasterID = json['visitReportMasterID'];
    visitReportName = json['visitReportName'];
    companyMasterID = json['companyMasterID'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['visitReportMasterID'] = this.visitReportMasterID;
    data['visitReportName'] = this.visitReportName;
    data['companyMasterID'] = this.companyMasterID;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
