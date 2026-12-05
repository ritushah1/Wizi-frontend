class OvertimeReqList_Model {
  int? status;
  List<Data>? data;
  int? totalcount;

  OvertimeReqList_Model({this.status, this.data, this.totalcount});

  OvertimeReqList_Model.fromJson(Map<String, dynamic> json) {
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
  String? authorizationRequestId;
  String? referenceID;
  int? authstatus;

  OverTimeCalculation? overTimeCalculation;
  String? authCriteria;
  String? user;
  String? userNumber;

  Data({
    this.authorizationRequestId,
    this.referenceID,
    this.authstatus,
    this.overTimeCalculation,
    this.authCriteria,
    this.user,
    this.userNumber,
  });

  Data.fromJson(Map<String, dynamic> json) {
    authorizationRequestId = json['AuthorizationRequestId'];
    referenceID = json['ReferenceID'];
    authstatus = json['authstatus'];
    overTimeCalculation = json['overTimeCalculation'] != null
        ? new OverTimeCalculation.fromJson(json['overTimeCalculation'])
        : null;
    authCriteria = json['Auth_Criteria'];
    user = json['user'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AuthorizationRequestId'] = this.authorizationRequestId;
    data['ReferenceID'] = this.referenceID;
    data['authstatus'] = this.authstatus;
    if (this.overTimeCalculation != null) {
      data['overTimeCalculation'] = this.overTimeCalculation!.toJson();
    }
    data['Auth_Criteria'] = this.authCriteria;
    data['user'] = this.user;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class OverTimeCalculation {
  String? companyMasterID;
  String? userMasterID;
  String? overTimeDate;
  String? overTimeIn;
  String? overTimeOut;
  String? overTimeHourAndMin;
  String? updateTimeInDateTime;
  String? updateTimeOutDateTime;
  String? updateOverTimeHourAndMin;
  String? overTimeInDateTime;
  String? overTimeOutDateTime;
  int? authorizationRequired;
  AttendanceTransaction? attendanceTransaction;

  OverTimeCalculation(
      {this.companyMasterID,
      this.overTimeInDateTime,
      this.overTimeOutDateTime,
      this.userMasterID,
      this.overTimeDate,
      this.overTimeIn,
      this.overTimeOut,
      this.overTimeHourAndMin,
      this.updateOverTimeHourAndMin,
      this.authorizationRequired,
      this.updateTimeInDateTime,
      this.updateTimeOutDateTime,
      this.attendanceTransaction});

  OverTimeCalculation.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['CompanyMasterID'];
    userMasterID = json['UserMasterID'];
    overTimeDate = json['OverTimeDate'];
    overTimeIn = json['OverTimeIn'];
    overTimeOut = json['OverTimeOut'];
    overTimeHourAndMin = json['OverTimeHourAndMin'];
    updateOverTimeHourAndMin = json['UpdateOverTimeHourAndMin'];
    authorizationRequired = json['AuthorizationRequired'];
    updateTimeInDateTime = json['UpdateTimeInDateTime'];
    updateTimeOutDateTime = json['UpdateTimeOutDateTime'];
    overTimeInDateTime = json['OverTimeInDateTime'];
    overTimeOutDateTime = json['OverTimeOutDateTime'];
    attendanceTransaction = json['attendanceTransaction'] != null
        ? new AttendanceTransaction.fromJson(json['attendanceTransaction'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['CompanyMasterID'] = this.companyMasterID;
    data['UserMasterID'] = this.userMasterID;
    data['OverTimeDate'] = this.overTimeDate;
    data['OverTimeIn'] = this.overTimeIn;
    data['OverTimeOut'] = this.overTimeOut;
    data['OverTimeHourAndMin'] = this.overTimeHourAndMin;
    data['OverTimeInDateTime'] = this.overTimeInDateTime;
    data['OverTimeOutDateTime'] = this.overTimeOutDateTime;
    data['UpdateOverTimeHourAndMin'] = this.updateOverTimeHourAndMin;
    data['AuthorizationRequired'] = this.authorizationRequired;
    data['UpdateTimeInDateTime'] = this.updateTimeInDateTime;
    data['UpdateTimeOutDateTime'] = this.updateTimeOutDateTime;
    if (this.attendanceTransaction != null) {
      data['attendanceTransaction'] = this.attendanceTransaction!.toJson();
    }
    return data;
  }
}

class AttendanceTransaction {
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  String? shifthrs;
  String? shiftIntime;
  String? shiftoutTime;

  AttendanceTransaction({
    this.inDatetime,
    this.outDateTime,
    this.attendanceDate,
    this.shifthrs,
    this.shiftIntime,
    this.shiftoutTime,
  });

  AttendanceTransaction.fromJson(Map<String, dynamic> json) {
    inDatetime = json['InDatetime'] == null ? "" : json['InDatetime'];
    outDateTime = json['OutDateTime'] == null ? "" : json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    shifthrs = json['Shifthrs'];
    shiftIntime = json['ShiftIntime'];
    shiftoutTime = json['ShiftoutTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['AttendanceDate'] = this.attendanceDate;
    data['Shifthrs'] = this.shifthrs;
    data['ShiftIntime'] = this.shiftIntime;
    data['ShiftoutTime'] = this.shiftoutTime;
    return data;
  }
}
