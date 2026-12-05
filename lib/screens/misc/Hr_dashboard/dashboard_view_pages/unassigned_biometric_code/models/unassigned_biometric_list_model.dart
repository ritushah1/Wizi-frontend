class UnAssignedBiometricListModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  UnAssignedBiometricListModel(
      {this.status, this.message, this.data, this.totalcount});

  UnAssignedBiometricListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
  String? serialnumber;
  String? employeeCode;

  Data({this.serialnumber, this.employeeCode});

  Data.fromJson(Map<String, dynamic> json) {
    serialnumber = json['Serialnumber'];
    employeeCode = json['EmployeeCode'];
  }
}
