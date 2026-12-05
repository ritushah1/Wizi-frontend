class LogInModel {
  int? status;
  String? message;
  Data? data;
  List<Permission>? permission;

  LogInModel({this.status, this.message, this.data, this.permission});

  LogInModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
    if (json['Permission'] != null) {
      permission = <Permission>[];
      json['Permission'].forEach((v) {
        permission!.add(new Permission.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    if (this.permission != null) {
      data['Permission'] = this.permission!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? token;
  int? companyid;
  int? userid;
  String? firstname;
  String? middlename;
  String? lastname;
  String? userNumber;
  String? email;
  int? resetpassword;

  Data(
      {this.token,
      this.companyid,
      this.userid,
      this.firstname,
      this.middlename,
      this.lastname,
      this.userNumber,
      this.email,
      this.resetpassword});

  Data.fromJson(Map<String, dynamic> json) {
    token = json['token'];
    companyid = json['companyid'];
    userid = json['userid'];
    firstname = json['firstname'];
    middlename = json['middlename'] == null ? '' : json['middlename'];
    lastname = json['lastname'];
    userNumber = json['userNumber'];
    email = json['email'];
    resetpassword = json['resetpassword'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['token'] = this.token;
    data['companyid'] = this.companyid;
    data['userid'] = this.userid;
    data['firstname'] = this.firstname;
    data['middlename'] = this.middlename;
    data['lastname'] = this.lastname;
    data['userNumber'] = this.userNumber;
    data['email'] = this.email;
    data['resetpassword'] = this.resetpassword;
    return data;
  }
}

class Permission {
  FormMaster? formMaster;

  Permission({
    this.formMaster,
  });

  Permission.fromJson(Map<String, dynamic> json) {
    formMaster = json['formMaster'] != null ? new FormMaster.fromJson(json['formMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    if (this.formMaster != null) {
      data['formMaster'] = this.formMaster!.toJson();
    }
    return data;
  }
}

class FormMaster {
  String? formName;

  FormMaster({this.formName});

  FormMaster.fromJson(Map<String, dynamic> json) {
    formName = json['formName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['formName'] = this.formName;
    return data;
  }
}
