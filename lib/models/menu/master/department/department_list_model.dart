class DepartmentListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  DepartmentListModel({this.status, this.data, this.totalcount});

  DepartmentListModel.fromJson(Map<String, dynamic> json) {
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
  int? departmentId;
  String? departmentName;
  int? companyMasterID;
  String? status;
  dynamic authorizationStatus;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;

  Data({
    this.departmentId,
    this.departmentName,
    this.companyMasterID,
    this.status,
    this.authorizationStatus,
    this.companyMasterCompanyMasterID,
    this.companyMasterCompanyName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    authorizationStatus = json['authorizationStatus'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['authorizationStatus'] = this.authorizationStatus;
    data['companyMaster.companyMasterID'] = this.companyMasterCompanyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    return data;
  }
}
