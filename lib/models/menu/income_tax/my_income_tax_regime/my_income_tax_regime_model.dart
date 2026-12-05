class MyIncomeTaxRegimeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MyIncomeTaxRegimeModel({this.status, this.data, this.totalcount});

  MyIncomeTaxRegimeModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeTaxRegimeID;
  int? userMasterID;
  String? financialYear;
  String? regime;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  dynamic deleteBy;
  dynamic deleteByIp;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  Data(
      {this.employeeTaxRegimeID,
      this.userMasterID,
      this.financialYear,
      this.regime,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.deleteBy,
      this.deleteByIp,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Data.fromJson(Map<String, dynamic> json) {
    employeeTaxRegimeID = json['employeeTaxRegimeID'];
    userMasterID = json['userMasterID'];
    financialYear = json['financialYear'];
    regime = json['regime'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    deleteBy = json['deleteBy'];
    deleteByIp = json['deleteByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeTaxRegimeID'] = this.employeeTaxRegimeID;
    data['userMasterID'] = this.userMasterID;
    data['financialYear'] = this.financialYear;
    data['regime'] = this.regime;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['deleteBy'] = this.deleteBy;
    data['deleteByIp'] = this.deleteByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    return data;
  }
}
