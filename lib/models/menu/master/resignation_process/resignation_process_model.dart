class ResignationProcessModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ResignationProcessModel({this.status, this.data, this.totalcount});

  ResignationProcessModel.fromJson(Map<String, dynamic> json) {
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
  int? resignProcessID;
  int? companyMasterID;
  int? departmentID;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  Company? company;
  Department? department;

  Data(
      {this.resignProcessID,
      this.companyMasterID,
      this.departmentID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.company,
      this.department});

  Data.fromJson(Map<String, dynamic> json) {
    resignProcessID = json['resignProcessID'];
    companyMasterID = json['companyMasterID'];
    departmentID = json['departmentID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    company =
        json['company'] != null ? new Company.fromJson(json['company']) : null;
    department = json['department'] != null
        ? new Department.fromJson(json['department'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignProcessID'] = this.resignProcessID;
    data['companyMasterID'] = this.companyMasterID;
    data['departmentID'] = this.departmentID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.company != null) {
      data['company'] = this.company!.toJson();
    }
    if (this.department != null) {
      data['department'] = this.department!.toJson();
    }
    return data;
  }
}

class Company {
  int? companyMasterID;
  String? companyName;

  Company({this.companyMasterID, this.companyName});

  Company.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class Department {
  int? departmentId;
  String? departmentName;
  String? status;

  Department({this.departmentId, this.departmentName, this.status});

  Department.fromJson(Map<String, dynamic> json) {
    departmentId = json['departmentId'];
    departmentName = json['departmentName'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['departmentId'] = this.departmentId;
    data['departmentName'] = this.departmentName;
    data['status'] = this.status;
    return data;
  }
}
