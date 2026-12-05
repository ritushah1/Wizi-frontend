class OperationPermissionModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  OperationPermissionModel({this.status, this.data, this.totalcount});

  OperationPermissionModel.fromJson(Map<String, dynamic> json) {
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
  int? operationID;
  String? operationName;
  int? status;
  String? createBy;
  bool? isShowInRole;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.operationID,
        this.operationName,
        this.status,
        this.createBy,
        this.isShowInRole,
        this.createdAt,
        this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    operationID = json['operationID'];
    operationName = json['operationName'];
    status = json['status'];
    createBy = json['createBy'];
    isShowInRole = json['isShowInRole'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['operationID'] = this.operationID;
    data['operationName'] = this.operationName;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['isShowInRole'] = this.isShowInRole;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
