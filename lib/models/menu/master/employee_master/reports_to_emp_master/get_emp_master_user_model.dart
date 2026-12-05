class GetEmpReportToUsersModel {
  int? status;
  List<Data>? data;

  GetEmpReportToUsersModel({this.status, this.data});

  GetEmpReportToUsersModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }
}

class Data {
  int? employeeReportToID;
  int? userMasterID;
  int? companyMasterID;
  String? companyName;
  String? name;
  String? mobile;
  String? photo;

  Data(
      {this.employeeReportToID,
      this.userMasterID,
      this.companyMasterID,
      this.companyName,
      this.name,
      this.mobile,
      this.photo});

  Data.fromJson(Map<String, dynamic> json) {
    employeeReportToID = json['employeeReportToID'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    name = json['name'];
    mobile = json['mobile'];
    photo = json['photo'];
  }
}
