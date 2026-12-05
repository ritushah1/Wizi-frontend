class EmployeeNdaListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  EmployeeNdaListModel({this.status, this.data, this.totalcount});

  EmployeeNdaListModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeNdaid;
  int? ndacategoryid;
  String? ndaname;
  int? userMasterID;
  int? companyMasterID;
  String? description;
  String? givendate;
  String? pdf;
  String? showtoemployee;
  int? status;
  String? createBy;
  String? updateBy;
  CompanyMaster? companyMaster;
  Ndacategory? ndacategory;
  UserMaster? userMaster;

  Data(
      {this.employeeNdaid,
      this.ndacategoryid,
      this.ndaname,
      this.userMasterID,
      this.companyMasterID,
      this.description,
      this.givendate,
      this.pdf,
      this.showtoemployee,
      this.status,
      this.createBy,
      this.updateBy,
      this.companyMaster,
      this.userMaster,
      this.ndacategory});

  Data.fromJson(Map<String, dynamic> json) {
    employeeNdaid = json['employeeNdaid'];
    ndacategoryid = json['Ndacategoryid'];
    ndaname = json['Ndaname'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    description = json['description'];
    givendate = json['givendate'];
    pdf = json['pdf'];
    showtoemployee = json['showtoemployee'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    ndacategory =
        json['Ndacategory'] != null ? new Ndacategory.fromJson(json['Ndacategory']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeNdaid'] = this.employeeNdaid;
    data['Ndacategoryid'] = this.ndacategoryid;
    data['Ndaname'] = this.ndaname;
    data['userMasterID'] = this.userMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['description'] = this.description;
    data['givendate'] = this.givendate;
    data['pdf'] = this.pdf;
    data['showtoemployee'] = this.showtoemployee;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.ndacategory != null) {
      data['Ndacategory'] = this.ndacategory!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster({this.companyMasterID, this.companyName});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class Ndacategory {
  int? ndacategoryid;
  String? ndaCategory;
  int? companyMasterID;
  int? status;

  Ndacategory({this.ndacategoryid, this.ndaCategory, this.companyMasterID, this.status});

  Ndacategory.fromJson(Map<String, dynamic> json) {
    ndacategoryid = json['Ndacategoryid'];
    ndaCategory = json['nda_category'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Ndacategoryid'] = this.ndacategoryid;
    data['nda_category'] = this.ndaCategory;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;

  UserMaster({
    this.userMasterID,
    this.firstName,
    this.middleName,
    this.lastName,
    this.displayName,
    this.userNumber,
    this.photo,
  });

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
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
    return data;
  }
}
