class PMSPolicyModel {
  String? message;
  List<Data>? data;
  int? totalcount;
  int? page;
  int? pageSize;

  PMSPolicyModel({this.message, this.data, this.totalcount, this.page, this.pageSize});

  PMSPolicyModel.fromJson(Map<String, dynamic> json) {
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
}

class Data {
  String? id;
  String? goalType;
  String? createdAt;
  String? updatedAt;
  int? companyMasterId;
  int? createBy;
  int? updateBy;
  CreatedByUser? createdByUser;
  CompanyMaster? companyMaster;

  Data(
      {this.id,
      this.goalType,
      this.createdAt,
      this.updatedAt,
      this.companyMasterId,
      this.createBy,
      this.updateBy,
      this.createdByUser,
      this.companyMaster});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    goalType = json['goalType'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdByUser =
        json['createdByUser'] != null ? new CreatedByUser.fromJson(json['createdByUser']) : null;
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['goalType'] = this.goalType;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterId'] = this.companyMasterId;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    if (this.createdByUser != null) {
      data['createdByUser'] = this.createdByUser!.toJson();
    }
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

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;
  String? companyWebsite;
  String? companyEmail;
  String? companyLogo;
  String? cpName;
  String? cpMobileNo;
  String? cpEmail;
  String? parentCompanyMasterID;
  String? subCompanyRequired;
  String? status;
  dynamic employeeCodePattern;
  dynamic expenseDatePicker;
  dynamic otp;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? panNumber;
  String? tanNumber;
  String? companyDescription;
  String? employeeCodeType;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyTypeid;

  CompanyMaster(
      {this.companyMasterID,
      this.companyName,
      this.companyAddress,
      this.companyWebsite,
      this.companyEmail,
      this.companyLogo,
      this.cpName,
      this.cpMobileNo,
      this.cpEmail,
      this.parentCompanyMasterID,
      this.subCompanyRequired,
      this.status,
      this.employeeCodePattern,
      this.expenseDatePicker,
      this.otp,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.panNumber,
      this.tanNumber,
      this.companyDescription,
      this.employeeCodeType,
      this.createdAt,
      this.updatedAt,
      this.cityMasterID,
      this.companyTypeid});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    companyWebsite = json['companyWebsite'];
    companyEmail = json['companyEmail'];
    companyLogo = json['companyLogo'];
    cpName = json['cpName'];
    cpMobileNo = json['cpMobileNo'];
    cpEmail = json['cpEmail'];
    parentCompanyMasterID = json['parentCompanyMasterID'];
    subCompanyRequired = json['subCompanyRequired'];
    status = json['status'];
    employeeCodePattern = json['employeeCodePattern'];
    expenseDatePicker = json['expenseDatePicker'];
    otp = json['otp'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    panNumber = json['panNumber'];
    tanNumber = json['tanNumber'];
    companyDescription = json['companyDescription'];
    employeeCodeType = json['employeeCodeType'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
  }
}
