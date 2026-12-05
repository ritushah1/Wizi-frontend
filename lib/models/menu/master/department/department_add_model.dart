class DepartmentAddModel {
  int? status;
  String? message;
  Data? data;

  DepartmentAddModel({this.status, this.message, this.data});

  DepartmentAddModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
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
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.departmentId,
    this.departmentName,
    this.companyMasterID,
    this.status,
    this.authorizationStatus,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    authorizationStatus = json['authorizationStatus'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['authorizationStatus'] = this.authorizationStatus;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
