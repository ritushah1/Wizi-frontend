class UserRegimeModel {
  int? status;
  List<Data>? data;

  UserRegimeModel({this.status, this.data});

  UserRegimeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    return data;
  }
}

class Data {
  int? employeeJoiningDetailId;
  int? userMasterID;
  String? employeeCode;
  String? accountMasterId;
  String? dob;
  bool isSelected = false;
  String? userMasterDisplayName;

  Data(
      {this.employeeJoiningDetailId,
      this.userMasterID,
      this.employeeCode,
      this.accountMasterId,
      this.userMasterDisplayName,
      this.dob});

  Data.fromJson(Map<String, dynamic> json) {
    employeeJoiningDetailId = json['employeeJoiningDetailId'];
    userMasterID = json['userMasterID'];
    employeeCode = json['employeeCode'];
    accountMasterId = json['AccountMasterId'];
    userMasterDisplayName = json['userMaster.displayName'];
    dob = json['dob'];
  }
}
