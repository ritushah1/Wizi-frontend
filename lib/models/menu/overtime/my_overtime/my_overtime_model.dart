class MyOverTimeModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  MyOverTimeModel({this.status, this.message, this.data, this.totalcount});

  MyOverTimeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = totalcount;
    return data;
  }
}

class Data {
  String? overTimeID;
  String? companyMasterID;
  String? attendancePolicyID;
  String? attendanceTransID;
  String? userMasterID;
  String? overTimeDate;
  String? overTimeIn;
  String? overTimeOut;
  String? overTimeHourAndMin;
  String? updateTimeIn;
  String? updateTimeOut;
  String? updateOverTimeHourAndMin;
  int? authorizationRequired;
  String? createBy;
  String? createByIp;
  String? updateBy;
  String? updateByIp;
  String? overTimeInDateTime;
  String? overTimeOutDateTime;
  String? updateTimeInDateTime;
  String? updateTimeOutDateTime;
  bool? autoApprove;
  String? createdAt;
  String? updatedAt;
  String? attendanceTransactionInDatetime;
  String? attendanceTransactionOutDateTime;
  String? authCriteria;

  Data({
    this.overTimeID,
    this.companyMasterID,
    this.attendancePolicyID,
    this.attendanceTransID,
    this.userMasterID,
    this.overTimeDate,
    this.overTimeIn,
    this.overTimeOut,
    this.overTimeHourAndMin,
    this.updateTimeIn,
    this.updateTimeOut,
    this.updateOverTimeHourAndMin,
    this.authorizationRequired,
    this.createBy,
    this.createByIp,
    this.updateBy,
    this.updateByIp,
    this.overTimeInDateTime,
    this.overTimeOutDateTime,
    this.updateTimeInDateTime,
    this.updateTimeOutDateTime,
    this.autoApprove,
    this.createdAt,
    this.updatedAt,
    this.attendanceTransactionInDatetime,
    this.attendanceTransactionOutDateTime,
    this.authCriteria,
  });

  Data.fromJson(Map<String, dynamic> json) {
    overTimeID = json['OverTimeID'];
    companyMasterID = json['CompanyMasterID'];
    attendancePolicyID = json['AttendancePolicyID'];
    attendanceTransID = json['AttendanceTransID'];
    userMasterID = json['UserMasterID'];
    overTimeDate = json['OverTimeDate'];
    overTimeIn = json['OverTimeIn'];
    overTimeOut = json['OverTimeOut'];
    overTimeHourAndMin = json['OverTimeHourAndMin'];
    updateTimeIn = json['UpdateTimeIn'];
    updateTimeOut = json['UpdateTimeOut'];
    updateOverTimeHourAndMin = json['UpdateOverTimeHourAndMin'];
    authorizationRequired = json['AuthorizationRequired'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    updateBy = json['updateBy'];
    updateByIp = json['updateByIp'];
    overTimeInDateTime = json['OverTimeInDateTime'];
    overTimeOutDateTime = json['OverTimeOutDateTime'];
    updateTimeInDateTime = json['UpdateTimeInDateTime'];
    updateTimeOutDateTime = json['UpdateTimeOutDateTime'];
    autoApprove = json['autoApprove'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    attendanceTransactionInDatetime = json['attendanceTransaction.InDatetime'];
    attendanceTransactionOutDateTime = json['attendanceTransaction.OutDateTime'];
    authCriteria = json['auth_Criteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['OverTimeID'] = overTimeID;
    data['CompanyMasterID'] = companyMasterID;
    data['AttendancePolicyID'] = attendancePolicyID;
    data['AttendanceTransID'] = attendanceTransID;
    data['UserMasterID'] = userMasterID;
    data['OverTimeDate'] = overTimeDate;
    data['OverTimeIn'] = overTimeIn;
    data['OverTimeOut'] = overTimeOut;
    data['OverTimeHourAndMin'] = overTimeHourAndMin;
    data['UpdateTimeIn'] = updateTimeIn;
    data['UpdateTimeOut'] = updateTimeOut;
    data['UpdateOverTimeHourAndMin'] = updateOverTimeHourAndMin;
    data['AuthorizationRequired'] = authorizationRequired;
    data['createBy'] = createBy;
    data['createByIp'] = createByIp;
    data['updateBy'] = updateBy;
    data['updateByIp'] = updateByIp;
    data['OverTimeInDateTime'] = overTimeInDateTime;
    data['OverTimeOutDateTime'] = overTimeOutDateTime;
    data['UpdateTimeInDateTime'] = updateTimeInDateTime;
    data['UpdateTimeOutDateTime'] = updateTimeOutDateTime;
    data['autoApprove'] = autoApprove;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['attendanceTransaction.InDatetime'] = attendanceTransactionInDatetime;
    data['attendanceTransaction.OutDateTime'] = attendanceTransactionOutDateTime;
    data['auth_Criteria'] = authCriteria;
    return data;
  }
}
