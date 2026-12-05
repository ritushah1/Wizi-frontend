class RolePermissionModel {
  int? status;
  List<Data>? data;
  RoleMaster? roleMaster;
  List<int>? allBranch;

  RolePermissionModel({this.status, this.data, this.roleMaster, this.allBranch});

  RolePermissionModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    roleMaster = json['roleMaster'] != null ? RoleMaster.fromJson(json['roleMaster']) : null;
    allBranch = json['allBranch']?.cast<int>();
  }
}

class Data {
  int? rolePermissionID;
  int? status;
  bool? hasWorkerTypes;
  List<String>? workerTypes;
  String? createdAt;
  String? updatedAt;
  int? formMasterID;
  int? roleMasterID;
  int? operationID;
  FormMaster? formMaster;
  int? parent;

  Data(
      {this.rolePermissionID,
      this.status,
      this.hasWorkerTypes,
      this.workerTypes,
      this.createdAt,
      this.updatedAt,
      this.formMasterID,
      this.roleMasterID,
      this.operationID,
      this.formMaster,
      this.parent});

  Data.fromJson(Map<String, dynamic> json) {
    rolePermissionID = json['rolePermissionID'];
    status = json['status'];
    hasWorkerTypes = json['hasWorkerTypes'];
    workerTypes = json['workerTypes']?.cast<String>();
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    formMasterID = json['formMasterID'];
    roleMasterID = json['roleMasterID'];
    operationID = json['operationID'];
    formMaster = json['formMaster'] != null ? FormMaster.fromJson(json['formMaster']) : null;
    parent = json['parent'];
  }
}

class FormMaster {
  int? formMasterID;
  String? formName;
  String? description;
  List<String>? operation;
  bool? defaultRight;
  String? icon;
  String? path;
  int? status;
  String? menuName;
  bool? isWorkerTypeBased;
  String? createdAt;
  String? updatedAt;
  int? parentFormMasterID;

  FormMaster(
      {this.formMasterID,
      this.formName,
      this.description,
      this.operation,
      this.defaultRight,
      this.icon,
      this.path,
      this.status,
      this.menuName,
      this.isWorkerTypeBased,
      this.createdAt,
      this.updatedAt,
      this.parentFormMasterID});

  FormMaster.fromJson(Map<String, dynamic> json) {
    formMasterID = json['formMasterID'];
    formName = json['formName'];
    description = json['description'];
    operation = json['operation']?.cast<String>();
    defaultRight = json['defaultRight'];
    icon = json['icon'];
    path = json['path'];
    status = json['status'];
    menuName = json['menuName'];
    isWorkerTypeBased = json['isWorkerTypeBased'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    parentFormMasterID = json['parentFormMasterID'];
  }
}

class RoleMaster {
  int? roleMasterID;
  String? roleName;
  String? roleType;
  String? companyAccessType;
  int? status;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  CompanyMaster? companyMaster;
  List<RoleMasterBranchWises>? roleMasterBranchWises;

  RoleMaster(
      {this.roleMasterID,
      this.roleName,
      this.roleType,
      this.companyAccessType,
      this.status,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMaster,
      this.roleMasterBranchWises});

  RoleMaster.fromJson(Map<String, dynamic> json) {
    roleMasterID = json['roleMasterID'];
    roleName = json['roleName'];
    roleType = json['roleType'];
    companyAccessType = json['companyAccessType'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMaster = json['companyMaster'] != null ? CompanyMaster.fromJson(json['companyMaster']) : null;
    if (json['roleMasterBranchWises'] != null) {
      roleMasterBranchWises = <RoleMasterBranchWises>[];
      json['roleMasterBranchWises'].forEach((v) {
        roleMasterBranchWises!.add(RoleMasterBranchWises.fromJson(v));
      });
    }
  }
}

class CompanyMaster {
  int? companyMasterID;

  CompanyMaster({this.companyMasterID});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
  }
}

class RoleMasterBranchWises {
  int? branchMasterID;

  RoleMasterBranchWises({this.branchMasterID});

  RoleMasterBranchWises.fromJson(Map<String, dynamic> json) {
    branchMasterID = json['branchMasterID'];
  }
}
