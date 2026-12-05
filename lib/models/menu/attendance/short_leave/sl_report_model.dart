class ShortLeaveReportModel {
  int? status;
  int? totalcount;
  List<Data>? data;

  ShortLeaveReportModel({this.status, this.totalcount, this.data});

  ShortLeaveReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalcount = json['totalcount'];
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
    data['totalcount'] = this.totalcount;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? employeeCode;
  String? employeeName;
  String? employeeNumber;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  String? shortLeaveDate;
  String? authCriteria;
  List<String>? authorization;
  String? shortLeaveStatus;
  String? shortLeaveRemarks;
  String? shortLeaveCancelRemarks;

  Data(
      {this.employeeCode,
        this.employeeName,
        this.employeeNumber,
        this.branch,
        this.department,
        this.designation,
        this.division,
      this.workingArea,
        this.shortLeaveDate,
        this.authCriteria,
        this.authorization,
        this.shortLeaveStatus,
        this.shortLeaveRemarks,
        this.shortLeaveCancelRemarks});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['Employee Code'];
    employeeName = json['Employee Name'];
    employeeNumber = json['Employee Number'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
    division = json['Division'];
    workingArea = json['Working Area'];
    shortLeaveDate = json['Short Leave Date'];
    authCriteria = json['Auth Criteria'];
    authorization = json['Authorization']?.cast<String>();
    shortLeaveStatus = json['Short Leave Status'];
    shortLeaveRemarks = json['Short Leave Remarks'];
    shortLeaveCancelRemarks = json['Short Leave Cancel Remarks'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Code'] = this.employeeCode;
    data['Employee Name'] = this.employeeName;
    data['Employee Number'] = this.employeeNumber;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    data['Division'] = this.division;
    data['Working Area'] = this.workingArea;
    data['Short Leave Date'] = this.shortLeaveDate;
    data['Auth Criteria'] = this.authCriteria;
    data['Authorization'] = this.authorization;
    data['Short Leave Status'] = this.shortLeaveStatus;
    data['Short Leave Remarks'] = this.shortLeaveRemarks;
    data['Short Leave Cancel Remarks'] = this.shortLeaveCancelRemarks;
    return data;
  }
}
