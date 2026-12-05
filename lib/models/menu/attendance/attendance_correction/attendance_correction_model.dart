class AttendanceCorrectionModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AttendanceCorrectionModel({this.status, this.data, this.totalcount});

  AttendanceCorrectionModel.fromJson(Map<String, dynamic> json) {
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
  int? attendanceCorrectionRequestId;
  String? attendanceDate;
  int? authorizationStatus;
  int? status;
  int? correctionStatus;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  List<AttendanceCorrectionLogs>? attendanceCorrectionLogs;
  List<AttendanceCorrectionAuthorizations>? attendanceCorrectionAuthorizations;

  Data(
      {this.attendanceCorrectionRequestId,
        this.attendanceDate,
        this.authorizationStatus,
        this.status,
        this.correctionStatus,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.userMasterID,
        this.attendanceCorrectionLogs,
        this.attendanceCorrectionAuthorizations});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceCorrectionRequestId = json['attendanceCorrectionRequestId'];
    attendanceDate = json['AttendanceDate'];
    authorizationStatus = json['authorizationStatus'];
    status = json['status'];
    correctionStatus = json['correctionStatus'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    if (json['attendanceCorrectionLogs'] != null) {
      attendanceCorrectionLogs = <AttendanceCorrectionLogs>[];
      json['attendanceCorrectionLogs'].forEach((v) {
        attendanceCorrectionLogs!.add(new AttendanceCorrectionLogs.fromJson(v));
      });
    }
    if (json['attendanceCorrectionAuthorizations'] != null) {
      attendanceCorrectionAuthorizations =
      <AttendanceCorrectionAuthorizations>[];
      json['attendanceCorrectionAuthorizations'].forEach((v) {
        attendanceCorrectionAuthorizations!
            .add(new AttendanceCorrectionAuthorizations.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceCorrectionRequestId'] = this.attendanceCorrectionRequestId;
    data['AttendanceDate'] = this.attendanceDate;
    data['authorizationStatus'] = this.authorizationStatus;
    data['status'] = this.status;
    data['correctionStatus'] = this.correctionStatus;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    if (this.attendanceCorrectionLogs != null) {
      data['attendanceCorrectionLogs'] =
          this.attendanceCorrectionLogs!.map((v) => v.toJson()).toList();
    }
    if (this.attendanceCorrectionAuthorizations != null) {
      data['attendanceCorrectionAuthorizations'] = this
          .attendanceCorrectionAuthorizations!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class AttendanceCorrectionLogs {
  int? id;
  String? logDateTime;
  String? direction;
  String? attendanceStatus;
  bool? isChangeLog;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? attendanceCorrectionRequestId;
  dynamic shiftID;

  AttendanceCorrectionLogs(
      {this.id,
        this.logDateTime,
        this.direction,
        this.attendanceStatus,
        this.isChangeLog,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.attendanceCorrectionRequestId,
        this.shiftID});

  AttendanceCorrectionLogs.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
    attendanceStatus = json['attendanceStatus'];
    isChangeLog = json['isChangeLog'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    attendanceCorrectionRequestId = json['attendanceCorrectionRequestId'];
    shiftID = json['shiftID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;
    data['attendanceStatus'] = this.attendanceStatus;
    data['isChangeLog'] = this.isChangeLog;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['attendanceCorrectionRequestId'] = this.attendanceCorrectionRequestId;
    data['shiftID'] = this.shiftID;
    return data;
  }
}

class AttendanceCorrectionAuthorizations {
  int? id;
  int? status;
  int? authStatus;
  String? remarks;

  AttendanceCorrectionAuthorizations(
      {this.id, this.status, this.authStatus, this.remarks});

  AttendanceCorrectionAuthorizations.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    status = json['status'];
    authStatus = json['authStatus'];
    remarks = json['remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['status'] = this.status;
    data['authStatus'] = this.authStatus;
    data['remarks'] = this.remarks;
    return data;
  }
}
