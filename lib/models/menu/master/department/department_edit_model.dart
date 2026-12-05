class DepartmentEditModel {
  int? status;
  Data? data;

  DepartmentEditModel({this.status, this.data});

  DepartmentEditModel.fromJson(Map<String, dynamic> json) {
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
  int? departmentId;
  String? departmentName;
  int? companyMasterID;
  String? status;
  dynamic authorizationStatus;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.departmentId,
      this.departmentName,
      this.companyMasterID,
      this.status,
      this.authorizationStatus,
      this.createBy,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    authorizationStatus = json['authorizationStatus'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['authorizationStatus'] = this.authorizationStatus;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
