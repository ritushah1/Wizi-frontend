class UniformMasterModel {
  int? status;
  List<Data>? data;

  UniformMasterModel({this.status, this.data});

  UniformMasterModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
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

class Data {
  String? uniformDetailID;
  String? shirtSize;
  String? pantSize;
  String? shoeSize;
  int? status;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  UserMaster? userMaster;

  Data({
    this.uniformDetailID,
    this.shirtSize,
    this.pantSize,
    this.shoeSize,
    this.status,
    this.createBy,
    this.updateBy,
    this.createdAt,
    this.updatedAt,
    this.userMasterID,
    this.userMaster,
  });

  Data.fromJson(Map<String, dynamic> json) {
    uniformDetailID = json['uniformDetailID'];
    shirtSize = json['shirtSize'];
    pantSize = json['pantSize'];
    shoeSize = json['shoeSize'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['uniformDetailID'] = this.uniformDetailID;
    data['shirtSize'] = this.shirtSize;
    data['pantSize'] = this.pantSize;
    data['shoeSize'] = this.shoeSize;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    return data;
  }
}

class UserMaster {
  String? firstName;
  String? lastName;
  String? displayName;

  UserMaster({this.firstName, this.lastName, this.displayName});

  UserMaster.fromJson(Map<String, dynamic> json) {
    firstName = json['firstName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['firstName'] = this.firstName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    return data;
  }
}
