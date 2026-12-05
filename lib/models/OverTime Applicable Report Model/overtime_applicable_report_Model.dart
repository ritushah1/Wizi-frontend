class OverTimeApplicableReportModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  OverTimeApplicableReportModel({this.status, this.message, this.data, this.totalcount});

  OverTimeApplicableReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = int.tryParse(json['totalcount']);
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? employeeCode;
  String? userNumber;
  String? userName;
  String? branch;
  String? depart;
  String? desig;
  String? joiningDate;
  String? overtime;

  Data(
      {this.employeeCode,
      this.userNumber,
      this.userName,
      this.branch,
      this.depart,
      this.desig,
      this.joiningDate,
      this.overtime});

  Data.fromJson(Map<String, dynamic> json) {
    employeeCode = json['employeeCode'];
    userNumber = json['userNumber'];
    userName = json['userName'];
    branch = json['branch'];
    depart = json['depart'];
    desig = json['desig'];
    joiningDate = json['joiningDate'];
    overtime = json['overtime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeCode'] = this.employeeCode;
    data['userNumber'] = this.userNumber;
    data['userName'] = this.userName;
    data['branch'] = this.branch;
    data['depart'] = this.depart;
    data['desig'] = this.desig;
    data['joiningDate'] = this.joiningDate;
    data['overtime'] = this.overtime;
    return data;
  }
}
