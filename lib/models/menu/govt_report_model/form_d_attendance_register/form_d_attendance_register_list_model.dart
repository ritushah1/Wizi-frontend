class FormDAttendanceRegisterModel {
  int? status;
  List<Data>? data;

  FormDAttendanceRegisterModel({this.status, this.data});

  FormDAttendanceRegisterModel.fromJson(Map<String, dynamic> json) {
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
  String? employeeCode;
  String? employeeName;
  String? designation;
  String? branch;
  List<Attendance>? attendance;
  dynamic weekOff;
  dynamic holiday;
  dynamic present;
  dynamic absent;
  String? month;
  String? startDate;
  String? endDate;

  Data(
      {this.employeeCode,
      this.employeeName,
      this.designation,
      this.branch,
      this.attendance,
      this.weekOff,
      this.holiday,
      this.present,
      this.absent,
      this.month,
      this.startDate,
      this.endDate});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
    employeeName = json['employeeName'];
    designation = json['designation'];
    branch = json['branch'];
    if (json['attendance'] != null) {
      attendance = <Attendance>[];
      json['attendance'].forEach((v) {
        attendance!.add(new Attendance.fromJson(v));
      });
    }
    weekOff = json['week_Off'];
    holiday = json['holiday'];
    present = json['present'];
    absent = json['absent'];
    month = json['month'];
    startDate = json['start_date'];
    endDate = json['end_date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    data['employeeName'] = this.employeeName;
    data['designation'] = this.designation;
    data['branch'] = this.branch;
    if (this.attendance != null) {
      data['attendance'] = this.attendance!.map((v) => v.toJson()).toList();
    }
    data['week_Off'] = this.weekOff;
    data['holiday'] = this.holiday;
    data['present'] = this.present;
    data['absent'] = this.absent;
    data['month'] = this.month;
    data['start_date'] = this.startDate;
    data['end_date'] = this.endDate;
    return data;
  }
}

class Attendance {
  dynamic date;
  String? intime;
  String? outtime;

  Attendance({this.date, this.intime, this.outtime});

  Attendance.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    intime = json['intime'];
    outtime = json['outtime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['intime'] = this.intime;
    data['outtime'] = this.outtime;
    return data;
  }
}
