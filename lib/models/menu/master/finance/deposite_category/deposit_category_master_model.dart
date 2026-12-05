class DepositCategoryMasterModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  DepositCategoryMasterModel({this.status, this.data, this.totalcount});

  DepositCategoryMasterModel.fromJson(Map<String, dynamic> json) {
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
  int? depositcategoryid;
  String? depositcategoryname;
  int? companyMasterID;
  int? status;
  CompanyMaster? companyMaster;

  Data(
      {this.depositcategoryid,
        this.depositcategoryname,
        this.companyMasterID,
        this.status,
        this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    depositcategoryid = json['depositcategoryid'];
    depositcategoryname = json['depositcategoryname'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['depositcategoryid'] = this.depositcategoryid;
    data['depositcategoryname'] = this.depositcategoryname;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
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
