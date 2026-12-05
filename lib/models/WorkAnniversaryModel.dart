class WorkAnniversaryModel {
  int? status;
  String? message;
  List<Data>? data;

  WorkAnniversaryModel({this.status, this.message, this.data});

  WorkAnniversaryModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? email;
  String? employeeJoiningDetailsJoiningDate;
  String? day;

  Data(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.userNumber,
      this.photo,
      this.email,
      this.employeeJoiningDetailsJoiningDate,
      this.day});

  Data.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    email = json['email'];
    employeeJoiningDetailsJoiningDate = json['employeeJoiningDetails.joiningDate'];
    day = json['day'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['email'] = this.email;
    data['employeeJoiningDetails.joiningDate'] = this.employeeJoiningDetailsJoiningDate;
    data['day'] = this.day;
    return data;
  }
}
