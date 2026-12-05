class attendancePolicyModel {
  int? status;
  List<Data>? data;

  attendancePolicyModel({this.status, this.data});

  attendancePolicyModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeAttendancePolicyID;
  int? userMasterID;
  int? attendancePolicyID;
  String? startDate;
  String? endDate;
  AttendancePolicy? attendancePolicy;
  String? attendancepolicystatus;
  int? deleteshow;

  Data(
      {this.employeeAttendancePolicyID,
      this.userMasterID,
      this.attendancePolicyID,
      this.startDate,
      this.endDate,
      this.attendancePolicy,
      this.attendancepolicystatus,
      this.deleteshow});

  Data.fromJson(Map<String, dynamic> json) {
    employeeAttendancePolicyID = json['employeeAttendancePolicyID'];
    userMasterID = json['userMasterID'];
    attendancePolicyID = json['attendancePolicyID'];
    startDate = json['startDate'];
    endDate = json['endDate'];
    attendancePolicy = json['attendancePolicy'] != null
        ? new AttendancePolicy.fromJson(json['attendancePolicy'])
        : null;
    attendancepolicystatus = json['attendancepolicystatus'];
    deleteshow = json['deleteshow'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeAttendancePolicyID'] = this.employeeAttendancePolicyID;
    data['userMasterID'] = this.userMasterID;
    data['attendancePolicyID'] = this.attendancePolicyID;
    data['startDate'] = this.startDate;
    data['endDate'] = this.endDate;
    if (this.attendancePolicy != null) {
      data['attendancePolicy'] = this.attendancePolicy!.toJson();
    }
    data['attendancepolicystatus'] = this.attendancepolicystatus;
    data['deleteshow'] = this.deleteshow;
    return data;
  }
}

class AttendancePolicy {
  int? attendancePolicyID;
  String? attendancePolicyName;

  AttendancePolicy({
    this.attendancePolicyID,
    this.attendancePolicyName,
  });

  AttendancePolicy.fromJson(Map<String, dynamic> json) {
    attendancePolicyID = json['attendancePolicyID'];
    attendancePolicyName = json['attendancePolicyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendancePolicyID'] = this.attendancePolicyID;
    data['attendancePolicyName'] = this.attendancePolicyName;
    return data;
  }
}
