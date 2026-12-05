class VisitReportMasterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  VisitReportMasterModel({this.status, this.data, this.totalcount});

  VisitReportMasterModel.fromJson(Map<String, dynamic> json) {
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
  int? visitReportMasterID;
  String? visitReportName;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.visitReportMasterID,
      this.visitReportName,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    visitReportMasterID = json['visitReportMasterID'];
    visitReportName = json['visitReportName'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitReportMasterID'] = this.visitReportMasterID;
    data['visitReportName'] = this.visitReportName;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
