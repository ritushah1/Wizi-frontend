class AddCompanyContactModel {
  int? status;
  String? message;
  User? user;

  AddCompanyContactModel({this.status, this.message, this.user});

  AddCompanyContactModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    user = json['user'] != null ? new User.fromJson(json['user']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.user != null) {
      data['user'] = this.user!.toJson();
    }
    return data;
  }
}

class User {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? gender;
  String? companyMasterId;
  String? password;
  String? email;
  String? admin;
  int? status;
  int? resetpassword;

  User({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
    this.photo,
    this.gender,
    this.companyMasterId,
    this.password,
    this.email,
    this.admin,
    this.status,
    this.resetpassword,
  });

  User.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    gender = json['gender'];
    companyMasterId = json['companyMasterId'];
    password = json['password'];
    email = json['email'];
    admin = json['admin'];
    status = json['status'];
    resetpassword = json['resetpassword'];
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
    data['gender'] = this.gender;
    data['companyMasterId'] = this.companyMasterId;
    data['password'] = this.password;
    data['email'] = this.email;
    data['admin'] = this.admin;
    data['status'] = this.status;
    data['resetpassword'] = this.resetpassword;
    return data;
  }
}
