class VisitSummaryReportModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  VisitSummaryReportModel({this.status, this.data, this.totalcount});

  VisitSummaryReportModel.fromJson(Map<String, dynamic> json) {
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
  String? numberOfVisits;

  Data(
      {this.employeeCode,
      this.name,
      this.number,
      this.branch,
      this.department,
      this.designation,
      this.numberOfVisits});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['Employee Code'];
    name = json['Name'];
    number = json['Number'];
    branch = json['Branch'];
    department = json['Department'];
    designation = json['Designation'];
    numberOfVisits = json['Number Of Visits'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Code'] = this.employeeCode;
    data['Name'] = this.name;
    data['Number'] = this.number;
    data['Branch'] = this.branch;
    data['Department'] = this.department;
    data['Designation'] = this.designation;
    data['Number Of Visits'] = this.numberOfVisits;
    return data;
  }
}
