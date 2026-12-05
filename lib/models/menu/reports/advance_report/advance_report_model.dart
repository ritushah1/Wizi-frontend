class AdvanceReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  AdvanceReportModel({this.status, this.data, this.totalcount});

  AdvanceReportModel.fromJson(Map<String, dynamic> json) {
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
  String? userName;
  String? number;
  String? designation;
  String? department;
  String? branch;
  String? companyName;
  String? date;
  String? description;
  dynamic amount;
  String? paymentmode;
  String? createdBy;

  Data(
      {this.employeeCode,
      this.userName,
      this.number,
      this.designation,
      this.department,
      this.branch,
      this.companyName,
      this.date,
      this.description,
      this.amount,
      this.paymentmode,
      this.createdBy});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['EmployeeCode'];
    userName = json['UserName'];
    number = json['Number'];
    designation = json['Designation'];
    department = json['Department'];
    branch = json['Branch'];
    companyName = json['companyName'];
    date = json['Date'];
    description = json['description'];
    amount = json['amount'];
    paymentmode = json['paymentmode'];
    createdBy = json['Created By'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['EmployeeCode'] = this.employeeCode;
    data['UserName'] = this.userName;
    data['Number'] = this.number;
    data['Designation'] = this.designation;
    data['Department'] = this.department;
    data['Branch'] = this.branch;
    data['companyName'] = this.companyName;
    data['Date'] = this.date;
    data['description'] = this.description;
    data['amount'] = this.amount;
    data['paymentmode'] = this.paymentmode;
    data['Created By'] = this.createdBy;
    return data;
  }
}
