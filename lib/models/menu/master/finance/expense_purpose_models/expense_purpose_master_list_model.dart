class ExpensePurposeMasterListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ExpensePurposeMasterListModel({this.status, this.data, this.totalcount});

  ExpensePurposeMasterListModel.fromJson(Map<String, dynamic> json) {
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
  int? expensePurposeID;
  int? companyMasterID;
  String? status;
  String? name;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;
  CreatedBy? createdBy;
  CreatedBy? updatedBy;

  Data(
      {this.expensePurposeID,
      this.companyMasterID,
      this.status,
      this.name,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMaster,
      this.createdBy,
      this.updatedBy});

  Data.fromJson(Map<String, dynamic> json) {
    expensePurposeID = json['expensePurposeID'];
    companyMasterID = json['companyMasterID'];
    status = json['status'].toString();
    name = json['name'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    createdBy = json['createdBy'] != null ? new CreatedBy.fromJson(json['createdBy']) : null;
    updatedBy = json['updatedBy'] != null ? new CreatedBy.fromJson(json['updatedBy']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['expensePurposeID'] = this.expensePurposeID;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['name'] = this.name;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.createdBy != null) {
      data['createdBy'] = this.createdBy!.toJson();
    }
    if (this.updatedBy != null) {
      data['updatedBy'] = this.updatedBy!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;

  CompanyMaster({this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    return data;
  }
}

class CreatedBy {
  String? displayName;

  CreatedBy({this.displayName});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    return data;
  }
}
