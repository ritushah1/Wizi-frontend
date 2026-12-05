class AttendanceCorrectionModel {
  int? status;
  List<Data>? data;

  AttendanceCorrectionModel({this.status, this.data});

  AttendanceCorrectionModel.fromJson(Map<String, dynamic> json) {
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
  String? inDatetime;
  String? outDateTime;
  String? attendanceDate;
  String? shifthrs;
  String? shiftIntime;
  String? shiftoutTime;
  String? inHrs;
  String? outHrs;
  String? lateBy;
  String? earlyBy;
  String? panalty;
  String? panaltyDeduction;
  dynamic othrs;
  dynamic punchINbranch;
  dynamic punchOUTbranch;
  int? goEarlyUsed;
  String? createdAt;
  String? updatedAt;
  String? userName;
  String? designationName;
  String? departmentName;
  String? branchName;
  String? shiftName;
  String? createdByName;
  String? updateByName;

  Data({
    this.inDatetime,
    this.outDateTime,
    this.attendanceDate,
    this.shifthrs,
    this.shiftIntime,
    this.shiftoutTime,
    this.inHrs,
    this.outHrs,
    this.lateBy,
    this.earlyBy,
    this.panalty,
    this.panaltyDeduction,
    this.othrs,
    this.punchINbranch,
    this.punchOUTbranch,
    this.goEarlyUsed,
    this.createdAt,
    this.updatedAt,
    this.userName,
    this.designationName,
    this.departmentName,
    this.branchName,
    this.shiftName,
    this.createdByName,
    this.updateByName,
  });

  Data.fromJson(Map<String, dynamic> json) {
    inDatetime = json['InDatetime'];
    outDateTime = json['OutDateTime'];
    attendanceDate = json['AttendanceDate'];
    shifthrs = json['Shifthrs'] == "" || json['Shifthrs'] == null ? '-' : json['Shifthrs'];
    shiftIntime =
        json['ShiftIntime'] == "" || json['ShiftIntime'] == null ? '-' : json['ShiftIntime'];
    shiftoutTime =
        json['ShiftoutTime'] == "" || json['ShiftoutTime'] == null ? '-' : json['ShiftoutTime'];
    inHrs = json['InHrs'] == "" || json['InHrs'] == null ? '-' : json['InHrs'];
    outHrs = json['OutHrs'] == "" || json['OutHrs'] == null ? '-' : json['OutHrs'];
    lateBy = json['LateBy'] == "" || json['LateBy'] == null ? '-' : json['LateBy'];
    earlyBy = json['EarlyBy'] == "" || json['EarlyBy'] == null ? '-' : json['EarlyBy'];
    panalty = json['Panalty'] == "" || json['Panalty'] == null ? '-' : json['Panalty'];
    panaltyDeduction = json['PanaltyDeduction'] == "" || json['PanaltyDeduction'] == null
        ? '-'
        : json['PanaltyDeduction'];
    othrs = json['Othrs'] == "" || json['Othrs'] == null ? '-' : json['Othrs'];
    punchINbranch =
        json['punchINbranch'] == "" || json['punchINbranch'] == null ? '-' : json['punchINbranch'];
    punchOUTbranch = json['punchOUTbranch'] == "" || json['punchOUTbranch'] == null
        ? '-'
        : json['punchOUTbranch'];
    goEarlyUsed =
        json['goEarlyUsed'] == "" || json['goEarlyUsed'] == null ? 0 : json['goEarlyUsed'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userName = json['userName'] == "" || json['userName'] == null ? '-' : json['userName'];
    designationName = json['designationName'] == "" || json['designationName'] == null
        ? '-'
        : json['designationName'];
    departmentName = json['departmentName'] == "" || json['departmentName'] == null
        ? '-'
        : json['departmentName'];
    branchName = json['branchName'] == "" || json['branchName'] == null ? '-' : json['branchName'];
    shiftName = json['shiftName'] == "" || json['shiftName'] == null ? '-' : json['shiftName'];
    createdByName =
        json['createdByName'] == "" || json['createdByName'] == null ? '-' : json['createdByName'];
    updateByName =
        json['updateByName'] == "" || json['updateByName'] == null ? '-' : json['updateByName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['InDatetime'] = this.inDatetime;
    data['OutDateTime'] = this.outDateTime;
    data['AttendanceDate'] = this.attendanceDate;
    data['Shifthrs'] = this.shifthrs;
    data['ShiftIntime'] = this.shiftIntime;
    data['ShiftoutTime'] = this.shiftoutTime;
    data['InHrs'] = this.inHrs;
    data['OutHrs'] = this.outHrs;
    data['LateBy'] = this.lateBy;
    data['EarlyBy'] = this.earlyBy;
    data['Panalty'] = this.panalty;
    data['PanaltyDeduction'] = this.panaltyDeduction;
    data['Othrs'] = this.othrs;
    data['punchINbranch'] = this.punchINbranch;
    data['punchOUTbranch'] = this.punchOUTbranch;
    data['goEarlyUsed'] = this.goEarlyUsed;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userName'] = this.userName;
    data['designationName'] = this.designationName;
    data['departmentName'] = this.departmentName;
    data['branchName'] = this.branchName;
    data['shiftName'] = this.shiftName;
    data['createdByName'] = this.createdByName;
    data['updateByName'] = this.updateByName;
    return data;
  }
}
