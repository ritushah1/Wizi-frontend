class CTCMasterReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  CTCMasterReportModel({this.status, this.data, this.totalcount});

  CTCMasterReportModel.fromJson(Map<String, dynamic> json) {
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
  String? employeeJoiningDate;
  String? dateOfBirth;
  String? name;
  String? mobileNo;
  String? branch;
  String? department;
  String? designation;

  Data(
      {this.employeeCode,
      this.employeeJoiningDate,
      this.dateOfBirth,
      this.name,
      this.mobileNo,
      this.branch,
      this.department,
      this.designation});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['EmployeeCode'];
    employeeJoiningDate = json['Employee Joining Date'];
    dateOfBirth = json['Date Of Birth'];
    name = json['Name'];
    mobileNo = json['Mobile No'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['EmployeeCode'] = this.employeeCode;
    data['Employee Joining Date'] = this.employeeJoiningDate;
    data['Date Of Birth'] = this.dateOfBirth;
    data['Name'] = this.name;
    data['Mobile No'] = this.mobileNo;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    return data;
  }
}
