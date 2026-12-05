class JoiningDocumentHistoryModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  JoiningDocumentHistoryModel({this.status, this.data, this.totalcount});

  JoiningDocumentHistoryModel.fromJson(Map<String, dynamic> json) {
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
  int? joiningDocumentID;
  List<String>? attachment;
  String? expiryDate;
  String? identificationNumber;
  int? status;
  String? createBy;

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
      this.expiryDate,
      this.identificationNumber,
      this.status,
      this.createBy,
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
    expiryDate = json['expiryDate'];
    identificationNumber = json['identificationNumber'];
    status = json['status'];
    createBy = json['createBy'];

    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    designationWiseDocumentID = json['designationWiseDocumentID'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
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
    data['expiryDate'] = this.expiryDate;
    data['identificationNumber'] = this.identificationNumber;
    data['status'] = this.status;
    data['createBy'] = this.createBy;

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
