class ServiceReportDropListModel {
  int? status;
  String? message;
  List<Data>? data;

  ServiceReportDropListModel({this.status, this.message, this.data});

  ServiceReportDropListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? reportFormId;
  String? formName;
  int? companyMasterId;
  int? status;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.reportFormId,
        this.formName,
        this.companyMasterId,
        this.status,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    reportFormId = json['reportFormId'];
    formName = json['formName'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reportFormId'] = this.reportFormId;
    data['formName'] = this.formName;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
