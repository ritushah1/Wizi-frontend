class LeaveApplicationModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LeaveApplicationModel({this.status, this.data, this.totalcount});

  LeaveApplicationModel.fromJson(Map<String, dynamic> json) {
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
  dynamic attachment;
  String? appliedOn;
  String? fromDate;
  String? toDate;
  String? totalLeaves;
  dynamic approvedLeaves;
  int? cancelledLeaves;
  String? appliedLeave;
  String? authCriteria;
  String? authorization;
  String? leaveStatus;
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
      this.attachment,
      this.appliedOn,
      this.fromDate,
      this.toDate,
      this.totalLeaves,
      this.approvedLeaves,
      this.cancelledLeaves,
      this.appliedLeave,
      this.authCriteria,
      this.authorization,
      this.leaveStatus,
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
    attachment = json['attachment'];
    appliedOn = json['Applied On'];
    fromDate = json['From Date'];
    toDate = json['To Date'];
    totalLeaves = json['Total Leaves'];
    approvedLeaves = json['Approved Leaves'];
    cancelledLeaves = json['Cancelled Leaves'];
    appliedLeave = json['Applied Leave'];
    authCriteria = json['Auth Criteria'];
    authorization = json['Authorization'];
    leaveStatus = json['Leave Status'];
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
    data['attachment'] = this.attachment;
    data['Applied On'] = this.appliedOn;
    data['From Date'] = this.fromDate;
    data['To Date'] = this.toDate;
    data['Total Leaves'] = this.totalLeaves;
    data['Approved Leaves'] = this.approvedLeaves;
    data['Cancelled Leaves'] = this.cancelledLeaves;
    data['Applied Leave'] = this.appliedLeave;
    data['Auth Criteria'] = this.authCriteria;
    data['Authorization'] = this.authorization;
    data['Leave Status'] = this.leaveStatus;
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
