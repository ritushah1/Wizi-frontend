class ResignationProcessEditModel {
  int? status;
  Data? data;

  ResignationProcessEditModel({this.status, this.data});

  ResignationProcessEditModel.fromJson(Map<String, dynamic> json) {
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
  int? resignProcessID;
  int? companyMasterID;
  int? departmentID;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  List<ResignTasks>? resignTasks;

  Data(
      {this.resignProcessID,
      this.companyMasterID,
      this.departmentID,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.resignTasks});

  Data.fromJson(Map<String, dynamic> json) {
    resignProcessID = json['resignProcessID'];
    companyMasterID = json['companyMasterID'];
    departmentID = json['departmentID'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['resignTasks'] != null) {
      resignTasks = <ResignTasks>[];
      json['resignTasks'].forEach((v) {
        resignTasks!.add(new ResignTasks.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignProcessID'] = this.resignProcessID;
    data['companyMasterID'] = this.companyMasterID;
    data['departmentID'] = this.departmentID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.resignTasks != null) {
      data['resignTasks'] = this.resignTasks!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ResignTasks {
  String? resignTaskID;
  String? resignProcessID;
  String? userMasterID;
  String? description;
  int? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  UserMaster? userMaster;

  ResignTasks(
      {this.resignTaskID,
      this.resignProcessID,
      this.userMasterID,
      this.description,
      this.status,
      this.createBy,
      this.createdAt,
      this.updatedAt,
      this.userMaster});

  ResignTasks.fromJson(Map<String, dynamic> json) {
    resignTaskID = json['resignTaskID'];
    resignProcessID = json['resignProcessID'];
    userMasterID = json['userMasterID'];
    description = json['description'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['resignTaskID'] = this.resignTaskID;
    data['resignProcessID'] = this.resignProcessID;
    data['userMasterID'] = this.userMasterID;
    data['description'] = this.description;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  List<EmployeeBranches>? employeeBranches;

  UserMaster({this.userMasterID, this.displayName, this.employeeBranches});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    if (json['employeeBranches'] != null) {
      employeeBranches = <EmployeeBranches>[];
      json['employeeBranches'].forEach((v) {
        employeeBranches!.add(new EmployeeBranches.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    if (this.employeeBranches != null) {
      data['employeeBranches'] = this.employeeBranches!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class EmployeeBranches {
  int? branchID;
  String? applicableDate;
  BranchMaster? branchMaster;

  EmployeeBranches({this.branchID, this.applicableDate, this.branchMaster});

  EmployeeBranches.fromJson(Map<String, dynamic> json) {
    branchID = json['branchID'];
    applicableDate = json['applicableDate'];
    branchMaster =
        json['branchMaster'] != null ? new BranchMaster.fromJson(json['branchMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['branchID'] = this.branchID;
    data['applicableDate'] = this.applicableDate;
    if (this.branchMaster != null) {
      data['branchMaster'] = this.branchMaster!.toJson();
    }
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
