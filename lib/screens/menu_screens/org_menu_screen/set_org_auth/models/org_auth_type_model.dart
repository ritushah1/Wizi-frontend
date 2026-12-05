class OrgAuthTypeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  OrgAuthTypeModel({this.status, this.data, this.totalcount});

  OrgAuthTypeModel.fromJson(Map<String, dynamic> json) {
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
  int? orgAuthorizationTypeID;
  String? orgAuthorizationType;
  int? status;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.orgAuthorizationTypeID,
        this.orgAuthorizationType,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    orgAuthorizationTypeID = json['orgAuthorizationTypeID'];
    orgAuthorizationType = json['orgAuthorizationType'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['orgAuthorizationTypeID'] = this.orgAuthorizationTypeID;
    data['orgAuthorizationType'] = this.orgAuthorizationType;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
