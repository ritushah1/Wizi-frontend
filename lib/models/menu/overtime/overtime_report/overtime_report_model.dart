class OverTimeReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  OverTimeReportModel({this.status, this.data, this.totalcount});

  OverTimeReportModel.fromJson(Map<String, dynamic> json) {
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
  String? overTimeCalculationMainID;
  String? userMasterID;
  String? yyyymm;
  int? overtimehrs;
  int? ratio;
  String? grossamount;
  String? dailyrate;
  String? totalAmount;
  String? createBy;
  String? createByIp;
  String? rateBy;
  String? createdAt;
  String? updatedAt;
  String? userMasterDisplayName;
  String? userMasterUserNumber;
  int? userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId;
  String? userMasterEmployeeJoiningDetailsEmployeeCode;

  Data(
      {this.overTimeCalculationMainID,
      this.userMasterID,
      this.yyyymm,
      this.overtimehrs,
      this.ratio,
      this.grossamount,
      this.dailyrate,
      this.totalAmount,
      this.createBy,
      this.createByIp,
      this.rateBy,
      this.createdAt,
      this.updatedAt,
      this.userMasterDisplayName,
      this.userMasterUserNumber,
      this.userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId,
      this.userMasterEmployeeJoiningDetailsEmployeeCode});

  Data.fromJson(Map<String, dynamic> json) {
    overTimeCalculationMainID = json['overTimeCalculationMainID'];
    userMasterID = json['userMasterID'];
    yyyymm = json['yyyymm'];
    overtimehrs = json['overtimehrs'];
    ratio = json['ratio'];
    grossamount = json['grossamount'];
    dailyrate = json['dailyrate'];
    totalAmount = json['TotalAmount'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    rateBy = json['rateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterDisplayName = json['userMaster.displayName'];
    userMasterUserNumber = json['userMaster.userNumber'];
    userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId =
        json['userMaster.employeeJoiningDetails.employeeJoiningDetailId'];
    userMasterEmployeeJoiningDetailsEmployeeCode =
        json['userMaster.employeeJoiningDetails.employeeCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['overTimeCalculationMainID'] = this.overTimeCalculationMainID;
    data['userMasterID'] = this.userMasterID;
    data['yyyymm'] = this.yyyymm;
    data['overtimehrs'] = this.overtimehrs;
    data['ratio'] = this.ratio;
    data['grossamount'] = this.grossamount;
    data['dailyrate'] = this.dailyrate;
    data['TotalAmount'] = this.totalAmount;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['rateBy'] = this.rateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMaster.displayName'] = this.userMasterDisplayName;
    data['userMaster.userNumber'] = this.userMasterUserNumber;
    data['userMaster.employeeJoiningDetails.employeeJoiningDetailId'] =
        this.userMasterEmployeeJoiningDetailsEmployeeJoiningDetailId;
    data['userMaster.employeeJoiningDetails.employeeCode'] =
        this.userMasterEmployeeJoiningDetailsEmployeeCode;
    return data;
  }
}
