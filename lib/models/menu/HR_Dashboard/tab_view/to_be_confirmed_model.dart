class ToBeConfirmedModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ToBeConfirmedModel({this.status, this.data, this.totalcount});

  ToBeConfirmedModel.fromJson(Map<String, dynamic> json) {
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
  String? displayName;
  int? userMasterID;
  String? employeeCode;
  String? companyName;
  String? branchName;
  String? departmentName;
  String? designationName;
  String? userNumber;
  String? employeement;
  String? probationEndingDate;
  String? probationEndingstatus;
  String? status;

  Data(
      {this.displayName,
        this.userMasterID,
        this.employeeCode,
        this.companyName,
        this.branchName,
        this.departmentName,
        this.designationName,
        this.userNumber,
        this.employeement,
        this.probationEndingDate,
        this.probationEndingstatus,
        this.status});

  Data.fromJson(Map<String, dynamic> json) {
    displayName = json['displayName'];
    userMasterID = json['userMasterID'];
    employeeCode = json['employeeCode'];
    companyName = json['companyName'];
    branchName = json['branchName'];
    departmentName = json['departmentName'];
    designationName = json['designationName'];
    userNumber = json['userNumber'];
    employeement = json['employeement'];
    probationEndingDate = json['probationEndingDate'];
    probationEndingstatus = json['probationEndingstatus'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['displayName'] = this.displayName;
    data['userMasterID'] = this.userMasterID;
    data['employeeCode'] = this.employeeCode;
    data['companyName'] = this.companyName;
    data['branchName'] = this.branchName;
    data['departmentName'] = this.departmentName;
    data['designationName'] = this.designationName;
    data['userNumber'] = this.userNumber;
    data['employeement'] = this.employeement;
    data['probationEndingDate'] = this.probationEndingDate;
    data['probationEndingstatus'] = this.probationEndingstatus;
    data['status'] = this.status;
    return data;
  }
}
