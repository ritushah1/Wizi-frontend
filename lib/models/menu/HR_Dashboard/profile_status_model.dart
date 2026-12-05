class ProfileStatusModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  ProfileStatusModel({this.status, this.message, this.data, this.totalcount});

  ProfileStatusModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  String? employeeName;
  int? userMasterID;
  String? employeeCode;
  String? companyName;
  String? branchName;
  String? departmentName;
  String? designationName;
  int? profilePercentage;

  Data(
      {this.employeeName,
        this.userMasterID,
        this.employeeCode,
        this.companyName,
        this.branchName,
        this.departmentName,
        this.designationName,
        this.profilePercentage});

  Data.fromJson(Map<String, dynamic> json) {
    employeeName = json['Employee Name'];
    userMasterID = json['userMasterID'];
    employeeCode = json['Employee Code'];
    companyName = json['Company Name'];
    branchName = json['Branch Name'];
    departmentName = json['Department Name'];
    designationName = json['Designation Name'];
    profilePercentage = json['profilePercentage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Employee Name'] = this.employeeName;
    data['userMasterID'] = this.userMasterID;
    data['Employee Code'] = this.employeeCode;
    data['Company Name'] = this.companyName;
    data['Branch Name'] = this.branchName;
    data['Department Name'] = this.departmentName;
    data['Designation Name'] = this.designationName;
    data['profilePercentage'] = this.profilePercentage;
    return data;
  }
}
