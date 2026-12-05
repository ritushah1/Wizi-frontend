class LoanReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  LoanReportModel({this.status, this.data, this.totalcount});

  LoanReportModel.fromJson(Map<String, dynamic> json) {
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
  String? name;
  String? number;
  String? branch;
  String? department;
  String? designation;
  String? division;
  String? workingArea;
  dynamic loanAmount;
  dynamic loanAdvance;
  dynamic remainingAmount;
  dynamic paidAmount;
  dynamic paidEMI;
  String? loanRemarks;
  dynamic emiMonths;
  String? startMonth;

  Data(
      {this.employeeCode,
      this.name,
      this.number,
      this.branch,
      this.department,
      this.designation,
      this.division,
      this.workingArea,
      this.loanAmount,
      this.loanAdvance,
      this.remainingAmount,
      this.paidAmount,
      this.paidEMI,
      this.loanRemarks,
      this.emiMonths,
      this.startMonth});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['Employee Code'];
    name = json['Name'];
    number = json['Number'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
    division = json['Division'];
    workingArea = json['Working Area'];
    loanAmount = json['Loan Amount'];
    loanAdvance = json['Loan Advance'];
    remainingAmount = json['Remaining Amount'];
    paidAmount = json['Paid Amount'];
    paidEMI = json['Paid EMI'];
    loanRemarks = json['Loan Remarks'];
    emiMonths = json['Emi Months'];
    startMonth = json['Start Month'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Code'] = this.employeeCode;
    data['Name'] = this.name;
    data['Number'] = this.number;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    data['Division'] = this.division;
    data['Working Area'] = this.workingArea;
    data['Loan Amount'] = this.loanAmount;
    data['Loan Advance'] = this.loanAdvance;
    data['Remaining Amount'] = this.remainingAmount;
    data['Paid Amount'] = this.paidAmount;
    data['Paid EMI'] = this.paidEMI;
    data['Loan Remarks'] = this.loanRemarks;
    data['Emi Months'] = this.emiMonths;
    data['Start Month'] = this.startMonth;
    return data;
  }
}
