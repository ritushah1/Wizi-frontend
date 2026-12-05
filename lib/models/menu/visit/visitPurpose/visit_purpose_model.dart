class VisitPurposeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  VisitPurposeModel({this.status, this.data, this.totalcount});

  VisitPurposeModel.fromJson(Map<String, dynamic> json) {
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
  int? visitPurposeID;
  String? visitPurpose;
  int? companyMasterID;
  String? status;
  dynamic authorizationStatus;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  String? companyMasterCompanyName;

  Data(
      {this.visitPurposeID,
        this.visitPurpose,
        this.companyMasterID,
        this.status,
        this.authorizationStatus,
        this.createBy,
        this.updateBy,
        this.createByIp,
        this.updateByIp,
        this.createdAt,
        this.updatedAt,
        this.companyMasterCompanyName});

  Data.fromJson(Map<String, dynamic> json) {
    visitPurposeID = json['visitPurposeID'];
    visitPurpose = json['visitPurpose'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    authorizationStatus = json['authorizationStatus'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitPurposeID'] = this.visitPurposeID;
    data['visitPurpose'] = this.visitPurpose;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['authorizationStatus'] = this.authorizationStatus;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
