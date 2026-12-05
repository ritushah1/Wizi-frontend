class AddDepartmentModel {
  int? status;
  List<Data>? data;

  AddDepartmentModel({this.status, this.data});

  AddDepartmentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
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

  Data({
    this.departmentId,
    this.departmentName,
    this.companyMasterID,
    this.status,
    this.authorizationStatus,
  });

  Data.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    authorizationStatus = json['authorizationStatus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['authorizationStatus'] = this.authorizationStatus;

    return data;
  }
}
