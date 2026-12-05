class HrExpiryOrgDocModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  HrExpiryOrgDocModel({this.status, this.data, this.totalcount});

  HrExpiryOrgDocModel.fromJson(Map<String, dynamic> json) {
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
  int? organizationDocumentID;
  int? companyMasterID;
  String? documentName;
  String? description;
  String? file;
  bool? isExpireDate;
  String? expireDate;
  int? oldOrgDocumentID;
  int? status;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  CompanyMaster? companyMaster;
  CreatedBy? createdBy;
  CreatedBy? updatedBy;

  Data(
      {this.organizationDocumentID,
        this.companyMasterID,
        this.documentName,
        this.description,
        this.file,
        this.isExpireDate,
        this.expireDate,
        this.oldOrgDocumentID,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.companyMaster,
        this.createdBy,
        this.updatedBy});

  Data.fromJson(Map<String, dynamic> json) {
    organizationDocumentID = json['organizationDocumentID'];
    companyMasterID = json['companyMasterID'];
    documentName = json['documentName'];
    description = json['description'];
    file = json['file'];
    isExpireDate = json['isExpireDate'];
    expireDate = json['expireDate'];
    oldOrgDocumentID = json['oldOrgDocumentID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    createdBy = json['createdBy'] != null
        ? new CreatedBy.fromJson(json['createdBy'])
        : null;
    updatedBy = json['updatedBy'] != null
        ? new CreatedBy.fromJson(json['updatedBy'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['organizationDocumentID'] = this.organizationDocumentID;
    data['companyMasterID'] = this.companyMasterID;
    data['documentName'] = this.documentName;
    data['description'] = this.description;
    data['file'] = this.file;
    data['isExpireDate'] = this.isExpireDate;
    data['expireDate'] = this.expireDate;
    data['oldOrgDocumentID'] = this.oldOrgDocumentID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.createdBy != null) {
      data['createdBy'] = this.createdBy!.toJson();
    }
    if (this.updatedBy != null) {
      data['updatedBy'] = this.updatedBy!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  String? companyName;
  int? companyMasterID;

  CompanyMaster({this.companyName, this.companyMasterID});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyName = json['companyName'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyName'] = this.companyName;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class CreatedBy {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? companyMasterId;
  String? email;
  String? userNumber;
  String? photo;
  String? firebaseToken;
  String? deviceType;

  CreatedBy(
      {this.userMasterID,
        this.firstName,
        this.middleName,
        this.lastName,
        this.displayName,
        this.companyMasterId,
        this.email,
        this.userNumber,
        this.photo,
        this.firebaseToken,
        this.deviceType});

  CreatedBy.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    companyMasterId = json['companyMasterId'];
    email = json['email'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    firebaseToken = json['firebaseToken'];
    deviceType = json['deviceType'];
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
    data['firebaseToken'] = this.firebaseToken;
    data['deviceType'] = this.deviceType;
    return data;
  }
}
