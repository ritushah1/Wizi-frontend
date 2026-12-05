class SalaryRegisterWithDateOfPayListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  SalaryRegisterWithDateOfPayListModel({this.status, this.data, this.totalcount});

  SalaryRegisterWithDateOfPayListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }
}

class Data {
  String? employeeName;
  String? employeeCode;

  Data({this.employeeName, this.employeeCode});

  Data.fromJson(Map<String, dynamic> json) {
    employeeName = json['Employee Name'];
    employeeCode = json['Employee Code'];
  }
}
