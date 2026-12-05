class FormXVIMusterRollModel {
  int? status;
  List<Data>? data;
  List<DateWiseSum>? dateWiseSum;

  FormXVIMusterRollModel({this.status, this.data, this.dateWiseSum});

  FormXVIMusterRollModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    if (json['dateWiseSum'] != null) {
      dateWiseSum = <DateWiseSum>[];
      json['dateWiseSum'].forEach((v) {
        dateWiseSum!.add(new DateWiseSum.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.dateWiseSum != null) {
      data['dateWiseSum'] = this.dateWiseSum!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? employeeCode;
  String? employeeName;
  String? branch;
  String? designation;
  List<Attendance>? attendance;
  dynamic workingday;
  dynamic weekOff;
  dynamic holiday;
  List<Leave>? leave;
  dynamic absent;
  dynamic total;
  String? month;

  Data(
      {this.employeeCode,
      this.employeeName,
      this.branch,
      this.designation,
      this.attendance,
      this.workingday,
      this.weekOff,
      this.holiday,
      this.leave,
      this.absent,
      this.total,
      this.month});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
    employeeName = json['employeeName'];
    branch = json['branch'];
    designation = json['designation'];
    if (json['attendance'] != null) {
      attendance = <Attendance>[];
      json['attendance'].forEach((v) {
        attendance!.add(new Attendance.fromJson(v));
      });
    }
    workingday = json['workingday'];
    weekOff = json['week_Off'];
    holiday = json['holiday'];
    if (json['leave'] != null) {
      leave = <Leave>[];
      json['leave'].forEach((v) {
        leave!.add(new Leave.fromJson(v));
      });
    }
    absent = json['absent'];
    total = json['total'];
    month = json['month'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    data['employeeName'] = this.employeeName;
    data['branch'] = this.branch;
    data['designation'] = this.designation;
    if (this.attendance != null) {
      data['attendance'] = this.attendance!.map((v) => v.toJson()).toList();
    }
    data['workingday'] = this.workingday;
    data['week_Off'] = this.weekOff;
    data['holiday'] = this.holiday;
    if (this.leave != null) {
      data['leave'] = this.leave!.map((v) => v.toJson()).toList();
    }
    data['absent'] = this.absent;
    data['total'] = this.total;
    data['month'] = this.month;
    return data;
  }
}

class Attendance {
  dynamic date;
  String? value;

  Attendance({this.date, this.value});

  Attendance.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['value'] = this.value;
    return data;
  }
}

class Leave {
  String? leaveName;
  dynamic value;

  Leave({this.leaveName, this.value});

  Leave.fromJson(Map<String, dynamic> json) {
    leaveName = json['leaveName'];
    value = json['value'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['leaveName'] = this.leaveName;
    data['value'] = this.value;
    return data;
  }
}

class DateWiseSum {
  dynamic date;
  dynamic totalValue;

  DateWiseSum({this.date, this.totalValue});

  DateWiseSum.fromJson(Map<String, dynamic> json) {
    date = json['date'];
    totalValue = json['totalValue'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['date'] = this.date;
    data['totalValue'] = this.totalValue;
    return data;
  }
}
