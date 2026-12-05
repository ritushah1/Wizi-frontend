class PenaltyMasterDataModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  PenaltyMasterDataModel({this.status, this.data, this.totalcount});

  PenaltyMasterDataModel.fromJson(Map<String, dynamic> json) {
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
  int? penaltyID;
  String? penaltyName;
  dynamic penaltyAmount;
  bool? deductionFromSalary;
  int? status;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  String? companyMasterCompanyName;

  Data(
      {this.penaltyID,
        this.penaltyName,
        this.penaltyAmount,
        this.deductionFromSalary,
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
    penaltyID = json['penaltyID'];
    penaltyName = json['penaltyName'];
    penaltyAmount = json['penaltyAmount'];
    deductionFromSalary = json['deductionFromSalary'];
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
    data['penaltyID'] = this.penaltyID;
    data['penaltyName'] = this.penaltyName;
    data['penaltyAmount'] = this.penaltyAmount;
    data['deductionFromSalary'] = this.deductionFromSalary;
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
