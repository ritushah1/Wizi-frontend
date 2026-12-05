class EmployeeJoiningDocumentModel {
  int? status;
  List<Data>? data;

  EmployeeJoiningDocumentModel({this.status, this.data});

  EmployeeJoiningDocumentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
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
  bool? showDocumentToEmp;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  int? joiningDocumentMasterID;
  String? designationWiseDocumentID;
  JoiningDocumentType? joiningDocumentType;

  Data(
      {this.joiningDocumentID,
      this.attachment,
      this.fromDate,
      this.issueDate,
      this.expiryDate,
      this.identificationNumber,
      this.status,
      this.showDocumentToEmp,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
      this.joiningDocumentMasterID,
      this.designationWiseDocumentID,
      this.joiningDocumentType});

  Data.fromJson(Map<String, dynamic> json) {
    joiningDocumentID = json['joiningDocumentID'];
    attachment = json['attachment']?.cast<String>();
    fromDate = json['fromDate'];
    issueDate = json['issueDate'];
    expiryDate = json['expiryDate'];
    identificationNumber = json['identificationNumber'];
    status = json['status'];
    showDocumentToEmp = json['showDocumentToEmp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    designationWiseDocumentID = json['designationWiseDocumentID'];
    joiningDocumentType = json['joiningDocumentType'] != null
        ? JoiningDocumentType.fromJson(json['joiningDocumentType'])
        : null;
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
}
