import 'package:flutter/cupertino.dart';

class getCustomFieldsModel {
  int? status;
  List<Data>? data;

  getCustomFieldsModel({this.status, this.data});

  getCustomFieldsModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  String? designationWiseDocumentID;
  bool? isRequired;
  String? requiredUserType;
  int? status;
  int? joiningDocumentMasterID;
  int? designationId;
  Designation? designation;
  JoiningDocumentType? joiningDocumentType;

  Data(
      {this.designationWiseDocumentID,
      this.isRequired,
      this.requiredUserType,
      this.status,
      this.joiningDocumentMasterID,
      this.designationId,
      this.designation,
      this.joiningDocumentType});

  Data.fromJson(Map<String, dynamic> json) {
    designationWiseDocumentID = json['designationWiseDocumentID'];
    isRequired = json['isRequired'];
    requiredUserType = json['requiredUserType'];
    status = json['status'];
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    designationId = json['designationId'];
    designation = json['designation'] != null ? new Designation.fromJson(json['designation']) : null;
    joiningDocumentType =
        json['joiningDocumentType'] != null ? new JoiningDocumentType.fromJson(json['joiningDocumentType']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationWiseDocumentID'] = this.designationWiseDocumentID;
    data['isRequired'] = this.isRequired;
    data['requiredUserType'] = this.requiredUserType;
    data['status'] = this.status;
    data['joiningDocumentMasterID'] = this.joiningDocumentMasterID;
    data['designationId'] = this.designationId;
    if (this.designation != null) {
      data['designation'] = this.designation!.toJson();
    }
    if (this.joiningDocumentType != null) {
      data['joiningDocumentType'] = this.joiningDocumentType!.toJson();
    }
    return data;
  }
}

class Designation {
  int? designationId;
  int? companyMasterID;

  Designation({this.designationId, this.companyMasterID});

  Designation.fromJson(Map<String, dynamic> json) {
    designationId = json['designationId'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationId'] = this.designationId;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}

class JoiningDocumentType {
  int? joiningDocumentMasterID;
  String? documentName;
  List<String>? documentFileType;
  bool? hasFromDate;
  bool? hasIssueDate;
  bool? hasExpiryDate;
  bool? hasIdentificationNumber;
  int? status;
  int? companyMasterID;
  final TextEditingController fromDate = TextEditingController();
  final TextEditingController issueDate = TextEditingController();
  final TextEditingController expiryDate = TextEditingController();
  final TextEditingController identificationNumber = TextEditingController();
  final TextEditingController attachmentName = TextEditingController();
  bool isPdf = false;
  var attachment;
  bool fromCamera = false;
  JoiningDocumentType(
      {this.joiningDocumentMasterID,
      this.documentName,
      this.documentFileType,
      this.hasFromDate,
      this.hasIssueDate,
      this.hasExpiryDate,
      this.hasIdentificationNumber,
      this.status,
      this.companyMasterID});

  JoiningDocumentType.fromJson(Map<String, dynamic> json) {
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    documentName = json['documentName'];
    documentFileType = json['documentFileType'] == null ? [] : json['documentFileType']?.cast<String>();
    hasFromDate = json['hasFromDate'];
    hasIssueDate = json['hasIssueDate'];
    hasExpiryDate = json['hasExpiryDate'];
    hasIdentificationNumber = json['hasIdentificationNumber'];
    status = json['status'];
    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['joiningDocumentMasterID'] = this.joiningDocumentMasterID;
    data['documentName'] = this.documentName;
    data['documentFileType'] = this.documentFileType;
    data['hasFromDate'] = this.hasFromDate;
    data['hasIssueDate'] = this.hasIssueDate;
    data['hasExpiryDate'] = this.hasExpiryDate;
    data['hasIdentificationNumber'] = this.hasIdentificationNumber;
    data['status'] = this.status;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
