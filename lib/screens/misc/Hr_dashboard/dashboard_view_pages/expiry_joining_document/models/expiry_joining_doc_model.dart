class ExpiryJoiningDocModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ExpiryJoiningDocModel({this.status, this.data, this.totalcount});

  ExpiryJoiningDocModel.fromJson(Map<String, dynamic> json) {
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
  String? displayName;
  int? userMasterID;
  String? employeeCode;
  String? companyName;
  String? branchName;
  String? departmentName;
  String? designationName;
  String? userNumber;
  String? documentName;
  String? expiryDate;
  String? fromDate;
  String? issueDate;
  String? identificationNumber;
  String? expiringstatus;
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
        this.documentName,
        this.expiryDate,
        this.fromDate,
        this.issueDate,
        this.identificationNumber,
        this.expiringstatus,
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
    documentName = json['documentName'];
    expiryDate = json['expiryDate'];
    fromDate = json['fromDate'];
    issueDate = json['issueDate'];
    identificationNumber = json['identificationNumber'];
    expiringstatus = json['expiringstatus'];
    status = json['status'];
  }
}
