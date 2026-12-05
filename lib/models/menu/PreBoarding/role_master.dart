class RoleModel {
  String? message;
  int? status;
  List<Data>? data;
  int? totalcount;

  RoleModel({this.message, this.status, this.data, this.totalcount});

  RoleModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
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
    data['message'] = this.message;
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? roleMasterID;
  String? roleName;

  Data({
    this.roleMasterID,
    this.roleName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    roleMasterID = json['roleMasterID'];
    roleName = json['roleName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['roleMasterID'] = this.roleMasterID;
    data['roleName'] = this.roleName;

    return data;
  }
}
