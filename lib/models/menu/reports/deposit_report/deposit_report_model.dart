class DepositReportModel {
  int? status;
  List<Data>? data;
  String? totalcount;

  DepositReportModel({this.status, this.data, this.totalcount});

  DepositReportModel.fromJson(Map<String, dynamic> json) {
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
  String? number;
  String? designation;
  String? department;
  String? branch;
  String? depositCategoryName;
  dynamic depositAmount;
  String? depositDate;
  String? depositReceivedAs;
  int? depositSalaryMonth;
  String? refundDate;
  dynamic refundRemarks;
  dynamic refundMode;

  Data(
      {this.employeeCode,
      this.employeeName,
      this.number,
      this.designation,
      this.department,
      this.branch,
      this.depositCategoryName,
      this.depositAmount,
      this.depositDate,
      this.depositReceivedAs,
      this.depositSalaryMonth,
      this.refundDate,
      this.refundRemarks,
      this.refundMode});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['EmployeeCode'];
    employeeName = json['EmployeeName'];
    number = json['Number'];
    designation = json['Designation'];
    department = json['Department'];
    branch = json['Branch'];
    depositCategoryName = json['Deposit Category Name'];
    depositAmount = json['Deposit Amount'];
    depositDate = json['Deposit Date'];
    depositReceivedAs = json['Deposit Received As'];
    depositSalaryMonth = json['Deposit Salary Month'];
    refundDate = json['Refund Date'];
    refundRemarks = json['Refund Remarks'];
    refundMode = json['Refund Mode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['EmployeeCode'] = this.employeeCode;
    data['EmployeeName'] = this.employeeName;
    data['Number'] = this.number;
    data['Designation'] = this.designation;
    data['Department'] = this.department;
    data['Branch'] = this.branch;
    data['Deposit Category Name'] = this.depositCategoryName;
    data['Deposit Amount'] = this.depositAmount;
    data['Deposit Date'] = this.depositDate;
    data['Deposit Received As'] = this.depositReceivedAs;
    data['Deposit Salary Month'] = this.depositSalaryMonth;
    data['Refund Date'] = this.refundDate;
    data['Refund Remarks'] = this.refundRemarks;
    data['Refund Mode'] = this.refundMode;
    return data;
  }
}
