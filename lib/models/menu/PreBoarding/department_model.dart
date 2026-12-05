class DepartmentModel {
  int? status;
  List<DepartmentList>? data;

  DepartmentModel({this.status, this.data});

  DepartmentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DepartmentList>[];
      json['data'].forEach((v) {
        data!.add(new DepartmentList.fromJson(v));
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

class DepartmentList {
  bool isSelected = false;
  int? departmentId;
  String? departmentName;
  int? companyMasterID;
  String? status;

  DepartmentList({
    this.departmentId,
    this.departmentName,
    this.companyMasterID,
    this.status,
  });

  DepartmentList.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}
