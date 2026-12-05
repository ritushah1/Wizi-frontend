class AddEmployeeGatePassModel {
  Data? data;
  String? message;

  AddEmployeeGatePassModel({this.data, this.message});

  AddEmployeeGatePassModel.fromJson(Map<String, dynamic> json) {
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = this.message;
    return data;
  }
}

class Data {
  String? id;
  String? description;
  String? date;
  String? fromTime;
  String? toTime;
  String? purposeFor;
  String? status;
  int? userMasterId;
  int? companyMasterId;
  String? updatedAt;
  String? createdAt;
  int? createBy;
  int? updateBy;

  Data(
      {this.id,
      this.description,
      this.date,
      this.fromTime,
      this.toTime,
      this.purposeFor,
      this.status,
      this.userMasterId,
      this.companyMasterId,
      this.updatedAt,
      this.createdAt,
      this.createBy,
      this.updateBy});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    date = json['date'];
    fromTime = json['fromTime'];
    toTime = json['toTime'];
    purposeFor = json['purposeFor'];
    status = json['status'];
    userMasterId = json['userMasterId'];
    companyMasterId = json['companyMasterId'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['description'] = this.description;
    data['date'] = this.date;
    data['fromTime'] = this.fromTime;
    data['toTime'] = this.toTime;
    data['purposeFor'] = this.purposeFor;
    data['status'] = this.status;
    data['userMasterId'] = this.userMasterId;
    data['companyMasterId'] = this.companyMasterId;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    return data;
  }
}
