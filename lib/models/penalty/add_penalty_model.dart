class AddPenaltyModel {
  int? status;
  String? message;
  Data? data;

  AddPenaltyModel({this.status, this.message, this.data});

  AddPenaltyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  int? employeePenaltyID;
  int? userMasterID;
  int? penaltyID;
  String? penaltyAmount;
  String? penaltyDate;
  String? description;
  String? createBy;
  String? createByIp;
  String? updatedAt;
  String? createdAt;

  Data({
    this.status,
    this.employeePenaltyID,
    this.userMasterID,
    this.penaltyID,
    this.penaltyAmount,
    this.penaltyDate,
    this.description,
    this.createBy,
    this.createByIp,
    this.updatedAt,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    employeePenaltyID = json['employeePenaltyID'];
    userMasterID = json['userMasterID'];
    penaltyID = json['penaltyID'];
    penaltyAmount = json['penaltyAmount'];
    penaltyDate = json['penaltyDate'];
    description = json['description'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['employeePenaltyID'] = this.employeePenaltyID;
    data['userMasterID'] = this.userMasterID;
    data['penaltyID'] = this.penaltyID;
    data['penaltyAmount'] = this.penaltyAmount;
    data['penaltyDate'] = this.penaltyDate;
    data['description'] = this.description;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
