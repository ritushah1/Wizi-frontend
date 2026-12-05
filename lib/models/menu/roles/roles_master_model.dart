class RolesMasterModel {
  String? message;
  int? status;
  List<Data>? data;
  int? totalcount;

  RolesMasterModel({this.message, this.status, this.data, this.totalcount});

  RolesMasterModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  int? roleMasterID;
  String? roleName;
  String? roleType;
  String? companyAccessType;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  String? companyMasterCompanyName;
  String? createdByDisplayName;
  String? updatedByDisplayName;

  Data(
      {this.roleMasterID,
        this.roleName,
        this.roleType,
        this.companyAccessType,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.companyMasterID,
        this.companyMasterCompanyName,
        this.createdByDisplayName,
        this.updatedByDisplayName});

  Data.fromJson(Map<String, dynamic> json) {
    roleMasterID = json['roleMasterID'];
    roleName = json['roleName'];
    roleType = json['roleType'];
    companyAccessType = json['companyAccessType'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    createdByDisplayName = json['createdBy.displayName'];
    updatedByDisplayName = json['updatedBy.displayName'];
  }
}
