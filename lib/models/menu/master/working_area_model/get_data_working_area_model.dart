class GetWorkingAreaDataModel {
  int? status;
  Data? data;

  GetWorkingAreaDataModel({this.status, this.data});

  GetWorkingAreaDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? workingAreaName;
  int? companyMasterID;
  int? status;
  CompanyMaster? companyMaster;

  Data({this.id, this.workingAreaName, this.companyMasterID, this.status, this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    workingAreaName = json['workingAreaName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['workingAreaName'] = this.workingAreaName;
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
