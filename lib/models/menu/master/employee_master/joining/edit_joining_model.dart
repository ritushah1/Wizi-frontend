class EditJoiningDocumentModel {
  int? status;
  Data? data;

  EditJoiningDocumentModel({this.status, this.data});

  EditJoiningDocumentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? joiningDocumentID;
  List<String>? attachment;
  String? fromDate;
  String? issueDate;
  String? expiryDate;
  String? identificationNumber;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  int? joiningDocumentMasterID;
  String? designationWiseDocumentID;
  UserMaster? userMaster;
  JoiningDocumentType? joiningDocumentType;
  DesignationWiseDocument? designationWiseDocument;

  Data(
      {this.joiningDocumentID,
        this.attachment,
        this.fromDate,
        this.issueDate,
        this.expiryDate,
        this.identificationNumber,
        this.status,
        this.createBy,
        this.updateBy,
        this.createdAt,
        this.updatedAt,
        this.userMasterID,
        this.joiningDocumentMasterID,
        this.designationWiseDocumentID,
        this.userMaster,
        this.joiningDocumentType,
        this.designationWiseDocument});

  Data.fromJson(Map<String, dynamic> json) {
    joiningDocumentID = json['joiningDocumentID'];
    attachment = json['attachment']?.cast<String>();
    fromDate = json['fromDate'];
    issueDate = json['issueDate'];
    expiryDate = json['expiryDate'];
    identificationNumber = json['identificationNumber'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    designationWiseDocumentID = json['designationWiseDocumentID'];
    userMaster = json['userMaster'] != null
        ? new UserMaster.fromJson(json['userMaster'])
        : null;
    joiningDocumentType = json['joiningDocumentType'] != null
        ? new JoiningDocumentType.fromJson(json['joiningDocumentType'])
        : null;
    designationWiseDocument = json['designationWiseDocument'] != null
        ? new DesignationWiseDocument.fromJson(json['designationWiseDocument'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['joiningDocumentID'] = this.joiningDocumentID;
    data['attachment'] = this.attachment;
    data['fromDate'] = this.fromDate;
    data['issueDate'] = this.issueDate;
    data['expiryDate'] = this.expiryDate;
    data['identificationNumber'] = this.identificationNumber;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    data['joiningDocumentMasterID'] = this.joiningDocumentMasterID;
    data['designationWiseDocumentID'] = this.designationWiseDocumentID;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.joiningDocumentType != null) {
      data['joiningDocumentType'] = this.joiningDocumentType!.toJson();
    }
    if (this.designationWiseDocument != null) {
      data['designationWiseDocument'] = this.designationWiseDocument!.toJson();
    }
    return data;
  }
}

class UserMaster {
  int? userMasterID;
  String? displayName;
  String? userNumber;

  UserMaster({this.userMasterID, this.displayName, this.userNumber});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class JoiningDocumentType {
  int? joiningDocumentMasterID;
  String? documentName;

  JoiningDocumentType({this.joiningDocumentMasterID, this.documentName});

  JoiningDocumentType.fromJson(Map<String, dynamic> json) {
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    documentName = json['documentName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['joiningDocumentMasterID'] = this.joiningDocumentMasterID;
    data['documentName'] = this.documentName;
    return data;
  }
}

class DesignationWiseDocument {
  String? designationWiseDocumentID;
  bool? isRequired;

  DesignationWiseDocument({this.designationWiseDocumentID, this.isRequired});

  DesignationWiseDocument.fromJson(Map<String, dynamic> json) {
    designationWiseDocumentID = json['designationWiseDocumentID'];
    isRequired = json['isRequired'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationWiseDocumentID'] = this.designationWiseDocumentID;
    data['isRequired'] = this.isRequired;
    return data;
  }
}
