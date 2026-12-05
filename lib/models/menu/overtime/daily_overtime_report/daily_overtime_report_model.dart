class DailyOvertimeReport {
  int? status;
  List<Data>? data;
  int? totalcount;

  DailyOvertimeReport({this.status, this.data, this.totalcount});

  DailyOvertimeReport.fromJson(Map<String, dynamic> json) {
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
  String? employeeCode;
  String? employeeName;
  String? mobileNo;
  String? branch;
  String? department;
  String? designation;
  String? overtimeDate;
  String? punchInTime;
  String? punchOutTime;
  String? overtimeStartDateTime;
  String? overtimeEndDateTime;
  String? overtimeMinutes;
  String? status;
  String? authorization;
  String? authorizationCriteria;

  Data(
      {this.employeeCode,
        this.employeeName,
        this.mobileNo,
        this.branch,
        this.department,
        this.designation,
        this.overtimeDate,
        this.punchInTime,
        this.punchOutTime,
        this.overtimeStartDateTime,
        this.overtimeEndDateTime,
        this.overtimeMinutes,
        this.status,
        this.authorization,
        this.authorizationCriteria});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['Employee Code'];
    employeeName = json['Employee Name'];
    mobileNo = json['Mobile No.'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
    overtimeDate = json['Overtime Date'];
    punchInTime = json['PunchIn Time'];
    punchOutTime = json['PunchOut Time'];
    overtimeStartDateTime = json['Overtime Start DateTime'];
    overtimeEndDateTime = json['Overtime End DateTime'];
    overtimeMinutes = json['Overtime Minutes'];
    status = json['Status'];
    authorization = json['Authorization'];
    authorizationCriteria = json['Authorization Criteria'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Code'] = this.employeeCode;
    data['Employee Name'] = this.employeeName;
    data['Mobile No.'] = this.mobileNo;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    data['Overtime Date'] = this.overtimeDate;
    data['PunchIn Time'] = this.punchInTime;
    data['PunchOut Time'] = this.punchOutTime;
    data['Overtime Start DateTime'] = this.overtimeStartDateTime;
    data['Overtime End DateTime'] = this.overtimeEndDateTime;
    data['Overtime Minutes'] = this.overtimeMinutes;
    data['Status'] = this.status;
    data['Authorization'] = this.authorization;
    data['Authorization Criteria'] = this.authorizationCriteria;
    return data;
  }
}
