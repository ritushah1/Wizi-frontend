class AuthMasterListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AuthMasterListModel({this.status, this.data, this.totalcount});

  AuthMasterListModel.fromJson(Map<String, dynamic> json) {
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
  int? authorizationMasterID;
  String? authorizationMasterName;
  int? status;
  String? createBy;
  dynamic updateBy;
  String? createByIp;
  dynamic updateByIp;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.authorizationMasterID,
      this.authorizationMasterName,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    authorizationMasterID = json['authorizationMasterID'];
    authorizationMasterName = json['authorizationMasterName'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['authorizationMasterID'] = this.authorizationMasterID;
    data['authorizationMasterName'] = this.authorizationMasterName;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
