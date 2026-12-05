class MasterManualAttendanceModel {
  int? status;
  List<Data>? data;

  MasterManualAttendanceModel({this.status, this.data});

  MasterManualAttendanceModel.fromJson(Map<String, dynamic> json) {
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
  bool isEdited = false;
  bool isEditedInTime = false;
  bool isEditedOutTime = false;
  String selectedStatus = 'Absent';
  String editedPunchInTime = '';
  String editedPunchOutTime = '';
  String? attendanceTransid;
  String? name;
  int? userid;
  String? attendanceDate;
  String? punchInTime;
  String? punchOutTime;
  String? present;
  dynamic shift;
  dynamic shifthrs;
  dynamic shiftHalfdayHrs;
  String? shiftIntime;
  String? shiftoutTime;
  String? halfday;
  int? department;
  int? branch;
  int? designation;
  bool? attendanceVerify;

  Data(
      {this.attendanceTransid,
      this.name,
      this.userid,
      this.attendanceDate,
      this.punchInTime,
      this.punchOutTime,
      this.present,
      this.shift,
      this.shifthrs,
      this.shiftHalfdayHrs,
      this.shiftIntime,
      this.shiftoutTime,
      this.halfday,
      this.department,
      this.branch,
      this.designation,
      this.attendanceVerify});

  Data.fromJson(Map<String, dynamic> json) {
    attendanceTransid = json['attendanceTransid'];
    name = json['Name'];
    userid = json['Userid'];
    attendanceDate = json['attendance_date'];
    punchInTime = json['punchInTime'];
    punchOutTime = json['punchOutTime'];
    present = json['present'];
    shift = json['Shift'];
    shifthrs = json['Shifthrs'];
    shiftHalfdayHrs = json['ShiftHalfdayHrs'];
    shiftIntime = json['ShiftIntime'];
    shiftoutTime = json['ShiftoutTime'];
    halfday = json['halfday'];
    department = json['department'];
    branch = json['branch'];
    designation = json['designation'];
    attendanceVerify = json['Attendance_Verify'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['attendanceTransid'] = this.attendanceTransid;
    data['Name'] = this.name;
    data['Userid'] = this.userid;
    data['attendance_date'] = this.attendanceDate;
    data['punchInTime'] = this.punchInTime;
    data['punchOutTime'] = this.punchOutTime;
    data['present'] = this.present;
    data['Shift'] = this.shift;
    data['Shifthrs'] = this.shifthrs;
    data['ShiftHalfdayHrs'] = this.shiftHalfdayHrs;
    data['ShiftIntime'] = this.shiftIntime;
    data['ShiftoutTime'] = this.shiftoutTime;
    data['halfday'] = this.halfday;
    data['department'] = this.department;
    data['branch'] = this.branch;
    data['designation'] = this.designation;
    data['Attendance_Verify'] = this.attendanceVerify;
    return data;
  }
}
