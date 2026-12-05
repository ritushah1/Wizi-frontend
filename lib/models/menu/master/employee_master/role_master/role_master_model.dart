class RoleMasterModel {
  String? message;
  int? status;
  List<RoleMaster>? data;
  int? totalcount;

  RoleMasterModel({this.message, this.status, this.data, this.totalcount});

  RoleMasterModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    status = json['status'];
    if (json['data'] != null) {
      data = <RoleMaster>[];
      json['data'].forEach((v) {
        data!.add(new RoleMaster.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class RoleMaster {
  int? roleMasterID;
  String? roleName;
  int? status;
  int? companyMasterID;

  RoleMaster({
    this.roleMasterID,
    this.roleName,
    this.status,
    this.companyMasterID,
  });

  RoleMaster.fromJson(Map<String, dynamic> json) {
    roleMasterID = json['roleMasterID'];
    roleName = json['roleName'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['roleMasterID'] = this.roleMasterID;
    data['roleName'] = this.roleName;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
