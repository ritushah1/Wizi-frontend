class Company_Document_Model {
  int? status;
  List<Data>? data;
  int? totalcount;

  Company_Document_Model({this.status, this.data, this.totalcount});

  Company_Document_Model.fromJson(Map<String, dynamic> json) {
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
  int? companyDocumentID;
  String? document;
  int? status;
  int? userMasterID;
  int? companyDocumentTypeID;
  UserMaster? userMaster;
  DocumentType? documentType;

  Data(
      {this.companyDocumentID,
      this.document,
      this.status,
      this.userMasterID,
      this.companyDocumentTypeID,
      this.userMaster,
      this.documentType});

  Data.fromJson(Map<String, dynamic> json) {
    companyDocumentID = json['companyDocumentID'];
    document = json['document'];
    status = json['status'];
    userMasterID = json['userMasterID'];
    companyDocumentTypeID = json['companyDocumentTypeID'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    documentType =
        json['documentType'] != null ? new DocumentType.fromJson(json['documentType']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyDocumentID'] = this.companyDocumentID;
    data['document'] = this.document;
    data['status'] = this.status;
    data['userMasterID'] = this.userMasterID;
    data['companyDocumentTypeID'] = this.companyDocumentTypeID;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.documentType != null) {
      data['documentType'] = this.documentType!.toJson();
    }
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
  int? status;
  String? createBy;
  CompanyMaster? companyMaster;

  UserMaster(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.userNumber,
      this.status,
      this.createBy,
      this.companyMaster});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    status = json['status'];
    createBy = json['createBy'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;
  String? parentCompanyMasterID;
  String? subCompanyRequired;
  String? status;
  String? createBy;
  int? cityMasterID;
  int? companyTypeid;

  CompanyMaster({
    this.companyMasterID,
    this.companyName,
    this.companyAddress,
    this.parentCompanyMasterID,
    this.subCompanyRequired,
    this.status,
    this.createBy,
    this.cityMasterID,
    this.companyTypeid,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    parentCompanyMasterID = json['parentCompanyMasterID'];
    subCompanyRequired = json['subCompanyRequired'];
    status = json['status'];
    createBy = json['createBy'];
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    data['parentCompanyMasterID'] = this.parentCompanyMasterID;
    data['subCompanyRequired'] = this.subCompanyRequired;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['cityMasterID'] = this.cityMasterID;
    data['companyTypeid'] = this.companyTypeid;

    return data;
  }
}

class DocumentType {
  int? companyDocumentTypeID;
  String? documentName;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  String? companyMasterID;
  String? companyMaster;

  DocumentType(
      {this.companyDocumentTypeID,
      this.documentName,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterID,
      this.companyMaster});

  DocumentType.fromJson(Map<String, dynamic> json) {
    companyDocumentTypeID = json['companyDocumentTypeID'];
    documentName = json['documentName'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterID = json['companyMasterID'];
    companyMaster = json['companyMaster'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyDocumentTypeID'] = this.companyDocumentTypeID;
    data['documentName'] = this.documentName;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    data['companyMaster'] = this.companyMaster;
    return data;
  }
}
