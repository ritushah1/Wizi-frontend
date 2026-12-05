class AddShiftModel {
  int? status;
  String? message;
  Data? data;

  AddShiftModel({this.status, this.message, this.data});

  AddShiftModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeShiftID;
  int? userMasterID;
  List<String>? shiftsID;
  String? startDate;
  String? endDate;
  String? createBy;
  String? createdAt;

  Data({
    this.status,
    this.employeeShiftID,
    this.userMasterID,
    this.shiftsID,
    this.startDate,
    this.endDate,
    this.createBy,
    this.createdAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    employeeShiftID = json['employeeShiftID'];
    userMasterID = json['userMasterID'];
    shiftsID = json['shiftsID']?.cast<String>();
    startDate = json['startDate'];
    endDate = json['endDate'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['employeeShiftID'] = this.employeeShiftID;
    data['userMasterID'] = this.userMasterID;
    data['shiftsID'] = this.shiftsID;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    return data;
  }
}
