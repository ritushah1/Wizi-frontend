class OdApplicationReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  OdApplicationReportModel({this.status, this.data, this.totalcount});

  OdApplicationReportModel.fromJson(Map<String, dynamic> json) {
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
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? appliedOn;
  String? fromDate;
  String? toDate;
  String? totalDays;
  dynamic approvedDays;
  dynamic cancelledDays;
  String? applied;
  String? authCriteria;
  String? authorization;
  String? status;
  String? reason;
  List<Approved>? approved;

  Data(
      {this.employeeCode,
      this.employeeName,
      this.branch,
      this.department,
      this.designation,
      this.division,
      this.workingArea,
      this.appliedOn,
      this.fromDate,
      this.toDate,
      this.totalDays,
      this.approvedDays,
      this.cancelledDays,
      this.applied,
      this.authCriteria,
      this.authorization,
      this.status,
      this.reason,
      this.approved});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['Employee Code'];
    employeeName = json['Employee Name'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
    division = json['Division'];
    workingArea = json['WorkingArea'];
    appliedOn = json['Applied On'];
    fromDate = json['From Date'];
    toDate = json['To Date'];
    totalDays = json['Total Days'];
    approvedDays = json['Approved Days'];
    cancelledDays = json['Cancelled Days'];
    applied = json['Applied'];
    authCriteria = json['Auth Criteria'];
    authorization = json['Authorization'];
    status = json['Status'];
    reason = json['Reason'];
    if (json['Approved'] != null) {
      approved = <Approved>[];
      json['Approved'].forEach((v) {
        approved!.add(new Approved.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Code'] = this.employeeCode;
    data['Employee Name'] = this.employeeName;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    data['Division'] = this.division;
    data['WorkingArea'] = this.workingArea;
    data['Applied On'] = this.appliedOn;
    data['From Date'] = this.fromDate;
    data['To Date'] = this.toDate;
    data['Total Days'] = this.totalDays;
    data['Approved Days'] = this.approvedDays;
    data['Cancelled Days'] = this.cancelledDays;
    data['Applied'] = this.applied;
    data['Auth Criteria'] = this.authCriteria;
    data['Authorization'] = this.authorization;
    data['Status'] = this.status;
    data['Reason'] = this.reason;
    if (this.approved != null) {
      data['Approved'] = this.approved!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Approved {
  String? leaveDate;
  String? leaveName;

  Approved({this.leaveDate, this.leaveName});

  Approved.fromJson(Map<String, dynamic> json) {
    leaveDate = json['Leave Date'];
    leaveName = json['Leave Name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Leave Date'] = this.leaveDate;
    data['Leave Name'] = this.leaveName;
    return data;
  }
}
