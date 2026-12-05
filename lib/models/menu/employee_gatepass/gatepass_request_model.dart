class GatePassRequestModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  GatePassRequestModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  GatePassRequestModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
    page = json['page'];
    pageSize = json['pageSize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    data['page'] = this.page;
    data['pageSize'] = this.pageSize;
    return data;
  }
}

class Data {
  String? id;
  String? description;
  String? date;
  String? fromTime;
  String? toTime;
  String? status;
  String? purposeFor;
  dynamic rejectionRemarks;
  String? createdAt;
  String? updatedAt;
  int? createBy;
  int? updateBy;
  int? userMasterId;
  int? companyMasterId;
  CompanyMaster? companyMaster;
  CreatedByUser? createdByUser;
  CreatedByUser? employee;
  String? designation;
  String? department;
  String? branch;

  Data(
      {this.id,
      this.description,
      this.date,
      this.fromTime,
      this.toTime,
      this.status,
      this.purposeFor,
      this.rejectionRemarks,
      this.createdAt,
      this.updatedAt,
      this.createBy,
      this.updateBy,
      this.userMasterId,
      this.companyMasterId,
      this.companyMaster,
      this.createdByUser,
      this.employee,
      this.designation,
      this.department,
      this.branch});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    description = json['description'];
    date = json['date'];
    fromTime = json['fromTime'];
    toTime = json['toTime'];
    status = json['status'];
    purposeFor = json['purposeFor'];

    rejectionRemarks = json['rejectionRemarks'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    userMasterId = json['userMasterId'];
    companyMasterId = json['companyMasterId'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    employee = json['employee'] != null ? new CreatedByUser.fromJson(json['employee']) : null;
    designation = json['designation'];
    department = json['department'];
    branch = json['branch'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['description'] = this.description;
    data['date'] = this.date;
    data['fromTime'] = this.fromTime;
    data['toTime'] = this.toTime;
    data['status'] = this.status;
    data['purposeFor'] = this.purposeFor;

    data['rejectionRemarks'] = this.rejectionRemarks;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['userMasterId'] = this.userMasterId;
    data['companyMasterId'] = this.companyMasterId;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }

    data['designation'] = this.designation;
    data['department'] = this.department;
    data['branch'] = this.branch;
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyLogo;
  String? companyWebsite;

  CompanyMaster({this.companyMasterID, this.companyName, this.companyLogo, this.companyWebsite});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyLogo = json['companyLogo'];
    companyWebsite = json['companyWebsite'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyLogo'] = this.companyLogo;
    data['companyWebsite'] = this.companyWebsite;
    return data;
  }
}

class CreatedByUser {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;

  CreatedByUser(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.companyMasterId,
      this.email,
      this.userNumber,
      this.photo});

  CreatedByUser.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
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
    data['companyMasterId'] = this.companyMasterId;
    data['email'] = this.email;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    return data;
  }
}
