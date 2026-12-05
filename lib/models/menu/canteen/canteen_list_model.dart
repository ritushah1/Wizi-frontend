class CanteenListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  CanteenListModel({this.status, this.data, this.totalcount});

  CanteenListModel.fromJson(Map<String, dynamic> json) {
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
  String? id;
  String? canteenName;
  String? companyMasterID;
  String? branchMasterID;
  String? createBy;
  CompanyMaster? companyMaster;
  BranchMaster? branchMaster;

  Data(
      {this.id,
        this.canteenName,
        this.companyMasterID,
        this.branchMasterID,
        this.createBy,
        this.companyMaster,
        this.branchMaster});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    canteenName = json['canteenName'];
    companyMasterID = json['companyMasterID'];
    branchMasterID = json['branchMasterID'];
    createBy = json['createBy'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    branchMaster = json['branchMaster'] != null
        ? new BranchMaster.fromJson(json['branchMaster'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['canteenName'] = this.canteenName;
    data['companyMasterID'] = this.companyMasterID;
    data['branchMasterID'] = this.branchMasterID;
    data['createBy'] = this.createBy;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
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

class BranchMaster {
  String? branchName;

  BranchMaster({this.branchName});

  BranchMaster.fromJson(Map<String, dynamic> json) {
    branchName = json['branchName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchName'] = this.branchName;
    return data;
  }
}
