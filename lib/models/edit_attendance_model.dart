class EditAttendanceModel {
  int? status;
  List<Data>? data;

  EditAttendanceModel({this.status, this.data});

  EditAttendanceModel.fromJson(Map<String, dynamic> json) {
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
  String? remarks;
  String? attendanceTransid;
  String? name;
  String? employeeCode;
  String? number;
  int? userid;
  String? attendanceDate;
  String? punchInTime;
  String? punchOutTime;
  dynamic attendanceType;
  int? shift;
  bool? toShowSelectedShift;
  bool? iNChange;
  bool? oUTChange;
  String? department;
  String? branch;
  String? designation;
  bool? attendanceVerify;
  int? branchMasterID;
  int? departmentId;
  int? designationId;
  List<AttendanceLogs>? attendanceLogs;
  String? punchin;
  String? punchout;
  List<AttendanceLogData>? attendanceLogData;

  Data(
      {this.remarks,this.attendanceTransid,
      this.name,
      this.employeeCode,
      this.number,
      this.userid,
      this.attendanceDate,
      this.punchInTime,
      this.punchOutTime,
      this.attendanceType,
      this.shift,
      this.toShowSelectedShift,
      this.iNChange,
      this.oUTChange,
      this.department,
      this.branch,
      this.designation,
      this.attendanceVerify,
      this.branchMasterID,
      this.departmentId,
      this.designationId,
      this.attendanceLogs,
      this.punchin,
      this.punchout,
      this.attendanceLogData});

  Data.fromJson(Map<String, dynamic> json) {
    remarks = json['remarks'];
    attendanceTransid = json['attendanceTransid'];
    name = json['Name'];
    employeeCode = json['employeeCode'];
    number = json['number'];
    userid = json['Userid'];
    attendanceDate = json['attendance_date'];
    punchInTime = json['punchInTime'];
    punchOutTime = json['punchOutTime'];
    attendanceType = json['attendanceType'];
    shift = json['Shift'];
    toShowSelectedShift = json['toShowSelectedShift'];
    iNChange = json['IN_Change'];
    oUTChange = json['OUT_Change'];
    department = json['department'];
    branch = json['branch'];
    designation = json['designation'];
    attendanceVerify = json['Attendance_Verify'];
    branchMasterID = json['branchMasterID'];
    departmentId = json['departmentId'];
    designationId = json['designationId'];
    if (json['attendanceLogs'] != null) {
      attendanceLogs = <AttendanceLogs>[];
      json['attendanceLogs'].forEach((v) {
        attendanceLogs!.add(new AttendanceLogs.fromJson(v));
      });
    }
    punchin = json['punchin'] ?? '';
    punchout = json['punchout'] ?? '';
    if (json['attendanceLogData'] != null) {
      attendanceLogData = <AttendanceLogData>[];
      json['attendanceLogData'].forEach((v) {
        attendanceLogData!.add(new AttendanceLogData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['remarks'] = this.remarks;
    data['attendanceTransid'] = this.attendanceTransid;
    data['Name'] = this.name;
    data['employeeCode'] = this.employeeCode;
    data['number'] = this.number;
    data['Userid'] = this.userid;
    data['attendance_date'] = this.attendanceDate;
    data['punchInTime'] = this.punchInTime;
    data['punchOutTime'] = this.punchOutTime;
    data['attendanceType'] = this.attendanceType;
    data['Shift'] = this.shift;
    data['toShowSelectedShift'] = this.toShowSelectedShift;
    data['IN_Change'] = this.iNChange;
    data['OUT_Change'] = this.oUTChange;
    data['department'] = this.department;
    data['branch'] = this.branch;
    data['designation'] = this.designation;
    data['Attendance_Verify'] = this.attendanceVerify;
    data['branchMasterID'] = this.branchMasterID;
    data['departmentId'] = this.departmentId;
    data['designationId'] = this.designationId;
    if (this.attendanceLogs != null) {
      data['attendanceLogs'] = this.attendanceLogs!.map((v) => v.toJson()).toList();
    }
    data['punchin'] = this.punchin;
    data['punchout'] = this.punchout;
    if (this.attendanceLogData != null) {
      data['attendanceLogData'] = this.attendanceLogData!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  Data copyWith({
    String? remarks,
    String? attendanceTransid,
    String? name,
    String? employeeCode,
    String? number,
    int? userid,
    String? attendanceDate,
    String? punchInTime,
    String? punchOutTime,
    dynamic attendanceType,
    int? shift,
    bool? toShowSelectedShift,
    bool? iNChange,
    bool? oUTChange,
    String? department,
    String? branch,
    String? designation,
    bool? attendanceVerify,
    int? branchMasterID,
    int? departmentId,
    int? designationId,
    List<AttendanceLogs>? attendanceLogs,
    List<AttendanceLogData>? attendanceLogData,
    String? punchin,
    String? punchout,
  }) {
    return Data(
      remarks: remarks ??this.remarks,
      attendanceTransid: attendanceTransid ?? this.attendanceTransid,
      name: name ?? this.name,
      employeeCode: employeeCode ?? this.employeeCode,
      number: number ?? this.number,
      userid: userid ?? this.userid,
      attendanceDate: attendanceDate ?? this.attendanceDate,
      punchInTime: punchInTime ?? this.punchInTime,
      punchOutTime: punchOutTime ?? this.punchOutTime,
      attendanceType: attendanceType ?? this.attendanceType,
      shift: shift ?? this.shift,
      toShowSelectedShift: toShowSelectedShift ?? this.toShowSelectedShift,
      iNChange: iNChange ?? this.iNChange,
      oUTChange: oUTChange ?? this.oUTChange,
      department: department ?? this.department,
      branch: branch ?? this.branch,
      designation: designation ?? this.designation,
      attendanceVerify: attendanceVerify ?? this.attendanceVerify,
      branchMasterID: branchMasterID ?? this.branchMasterID,
      departmentId: departmentId ?? this.departmentId,
      designationId: designationId ?? this.designationId,
      attendanceLogs: attendanceLogs ?? this.attendanceLogs,
      attendanceLogData: attendanceLogData ?? this.attendanceLogData,
      punchin: punchin ?? this.punchin,
      punchout: punchout ?? this.punchout,
    );
  }
}

class ShiftList {
  int? shiftID;
  String? shiftName;
  String? shiftCode;
  String? shiftDesc;
  int? lateComing;
  dynamic goEarly;
  int? allowDays;
  String? paneltyDeduction;
  double? paneltyDays;
  dynamic paneltyMin;
  dynamic paneltyAmount;
  String? graceIntime;
  dynamic deductionOn;
  int? recuring;
  String? table;
  String? referenceId;
  String? branchID;
  int? shiftGrace;
  dynamic goEarlyallowdays;
  int? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  dynamic value;
  dynamic slot;
  dynamic goEarlyPaneltyDeduction;
  dynamic goEarlyslot;
  dynamic goEarlyvalue;
  String? createdAt;
  String? updatedAt;
  int? companyMasterID;
  List<ShiftTimes>? shiftTimes;

  ShiftList(
      {this.shiftID,
      this.shiftName,
      this.shiftCode,
      this.shiftDesc,
      this.lateComing,
      this.goEarly,
      this.allowDays,
      this.paneltyDeduction,
      this.paneltyDays,
      this.paneltyMin,
      this.paneltyAmount,
      this.graceIntime,
      this.deductionOn,
      this.recuring,
      this.table,
      this.referenceId,
      this.branchID,
      this.shiftGrace,
      this.goEarlyallowdays,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.value,
      this.slot,
      this.goEarlyPaneltyDeduction,
      this.goEarlyslot,
      this.goEarlyvalue,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.shiftTimes});

  ShiftList.fromJson(Map<String, dynamic> json) {
    shiftID = json['shiftID'];
    shiftName = json['shiftName'];
    shiftCode = json['shiftCode'];
    shiftDesc = json['shiftDesc'];
    lateComing = json['lateComing'];
    goEarly = json['goEarly'];
    allowDays = json['allowDays'];
    paneltyDeduction = json['paneltyDeduction'];
    paneltyDays = json['paneltyDays'];
    paneltyMin = json['paneltyMin'];
    paneltyAmount = json['paneltyAmount'];
    graceIntime = json['graceIntime'];
    deductionOn = json['deductionOn'];
    recuring = json['recuring'];
    table = json['table'];
    referenceId = json['referenceId'];
    branchID = json['branchID'];
    shiftGrace = json['shiftGrace'];
    goEarlyallowdays = json['goEarlyallowdays'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    value = json['value'];
    slot = json['slot'];
    goEarlyPaneltyDeduction = json['goEarlyPaneltyDeduction'];
    goEarlyslot = json['goEarlyslot'];
    goEarlyvalue = json['goEarlyvalue'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    if (json['shiftTimes'] != null) {
      shiftTimes = <ShiftTimes>[];
      json['shiftTimes'].forEach((v) {
        shiftTimes!.add(new ShiftTimes.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftID'] = this.shiftID;
    data['shiftName'] = this.shiftName;
    data['shiftCode'] = this.shiftCode;
    data['shiftDesc'] = this.shiftDesc;
    data['lateComing'] = this.lateComing;
    data['goEarly'] = this.goEarly;
    data['allowDays'] = this.allowDays;
    data['paneltyDeduction'] = this.paneltyDeduction;
    data['paneltyDays'] = this.paneltyDays;
    data['paneltyMin'] = this.paneltyMin;
    data['paneltyAmount'] = this.paneltyAmount;
    data['graceIntime'] = this.graceIntime;
    data['deductionOn'] = this.deductionOn;
    data['recuring'] = this.recuring;
    data['table'] = this.table;
    data['referenceId'] = this.referenceId;
    data['branchID'] = this.branchID;
    data['shiftGrace'] = this.shiftGrace;
    data['goEarlyallowdays'] = this.goEarlyallowdays;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['value'] = this.value;
    data['slot'] = this.slot;
    data['goEarlyPaneltyDeduction'] = this.goEarlyPaneltyDeduction;
    data['goEarlyslot'] = this.goEarlyslot;
    data['goEarlyvalue'] = this.goEarlyvalue;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    if (this.shiftTimes != null) {
      data['shiftTimes'] = this.shiftTimes!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ShiftTimes {
  int? shiftTimeID;
  int? shiftID;
  String? day;
  String? statTime;
  String? firsthalfendtime;
  String? secondhalfstarttime;
  String? endtime;
  dynamic totalhours;
  dynamic totalhourshalfday;
  String? createdAt;
  String? updatedAt;

  ShiftTimes(
      {this.shiftTimeID,
      this.shiftID,
      this.day,
      this.statTime,
      this.firsthalfendtime,
      this.secondhalfstarttime,
      this.endtime,
      this.totalhours,
      this.totalhourshalfday,
      this.createdAt,
      this.updatedAt});

  ShiftTimes.fromJson(Map<String, dynamic> json) {
    shiftTimeID = json['shiftTimeID'];
    shiftID = json['shiftID'];
    day = json['day'];
    statTime = json['statTime'];
    firsthalfendtime = json['firsthalfendtime'];
    secondhalfstarttime = json['secondhalfstarttime'];
    endtime = json['endtime'];
    totalhours = json['totalhours'];
    totalhourshalfday = json['totalhourshalfday'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['shiftTimeID'] = this.shiftTimeID;
    data['shiftID'] = this.shiftID;
    data['day'] = this.day;
    data['statTime'] = this.statTime;
    data['firsthalfendtime'] = this.firsthalfendtime;
    data['secondhalfstarttime'] = this.secondhalfstarttime;
    data['endtime'] = this.endtime;
    data['totalhours'] = this.totalhours;
    data['totalhourshalfday'] = this.totalhourshalfday;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class AttendanceLogs {
  String? attendanceLogID;
  String? userMasterID;
  String? logDateTime;
  String? direction;
  String? photo;
  String? attendnaceFrom;
  String? longitude;
  String? latitude;
  String? address;
  String? attendanceTransID;
  String? createBy;
  String? createdAt;
  String? updatedAt;

  AttendanceLogs(
      {this.attendanceLogID,
      this.userMasterID,
      this.logDateTime,
      this.direction,
      this.photo,
      this.attendnaceFrom,
      this.longitude,
      this.latitude,
      this.address,
      this.attendanceTransID,
      this.createBy,
      this.createdAt,
      this.updatedAt});

  AttendanceLogs.fromJson(Map<String, dynamic> json) {
    attendanceLogID = json['attendanceLogID'];
    userMasterID = json['userMasterID'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
    photo = json['photo'];
    attendnaceFrom = json['attendnaceFrom'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    address = json['address'];
    attendanceTransID = json['AttendanceTransID'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceLogID'] = this.attendanceLogID;
    data['userMasterID'] = this.userMasterID;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    data['photo'] = this.photo;
    data['attendnaceFrom'] = this.attendnaceFrom;
    data['longitude'] = this.longitude;
    data['latitude'] = this.latitude;
    data['address'] = this.address;
    data['AttendanceTransID'] = this.attendanceTransID;
    data['createBy'] = this.createBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class AttendanceLogData {
  String? logId;
  String? logDateTime;
  String? direction;
  bool? isEdited;

  AttendanceLogData({
    this.logId,
    this.logDateTime,
    this.direction,
    this.isEdited,
  });

  AttendanceLogData.fromJson(Map<String, dynamic> json) {
    logId = json['logId'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
    isEdited = json['isEdited'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['logId'] = this.logId;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    data['isEdited'] = this.isEdited;
    return data;
  }
}
