class AttendanceLogsModel {
  int? status;
  List<Data>? data;

  AttendanceLogsModel({this.status, this.data});

  AttendanceLogsModel.fromJson(Map<String, dynamic> json) {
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
  String? attendanceLogID;
  String? userMasterID;
  String? logDateTime;
  String? direction;

  Data({
    this.attendanceLogID,
    this.userMasterID,
    this.logDateTime,
    this.direction,
  });

  Data.fromJson(Map<String, dynamic> json) {
    attendanceLogID = json['attendanceLogID'];
    userMasterID = json['userMasterID'];
    logDateTime = json['logDateTime'];
    direction = json['direction'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceLogID'] = this.attendanceLogID;
    data['userMasterID'] = this.userMasterID;
    data['logDateTime'] = this.logDateTime;
    data['direction'] = this.direction;

    return data;
  }
}
