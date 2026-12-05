class AddPmsModel {
  String? message;
  AddPmsModel({this.message});

  AddPmsModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    return data;
  }
}

class Data {
  String? id;
  String? goalType;
  int? companyMasterId;
  String? updatedAt;
  String? createdAt;
  int? createBy;
  int? updateBy;

  Data({
    this.id,
    this.goalType,
    this.companyMasterId,
    this.updatedAt,
    this.createdAt,
    this.createBy,
    this.updateBy,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    goalType = json['goalType'];
    companyMasterId = json['companyMasterId'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['goalType'] = this.goalType;
    data['companyMasterId'] = this.companyMasterId;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    return data;
  }
}
