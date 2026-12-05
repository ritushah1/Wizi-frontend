class JoiningDocumentModel {
  int? status;
  List<Data>? data;

  JoiningDocumentModel({this.status, this.data});

  JoiningDocumentModel.fromJson(Map<String, dynamic> json) {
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
  int? joiningDocumentMasterID;
  String? designationWiseDocumentID;
  int? joiningDocumentID;
  String? documentName;
  List<String>? attachment;
  String? issueDate;
  String? fromDate;
  String? expiryDate;
  String? identificationNumber;
  bool? isDocument;
  bool? hasExpired;
  bool? showDocumentToEmp;

  Data(
      {this.joiningDocumentMasterID,
      this.designationWiseDocumentID,
      this.joiningDocumentID,
      this.documentName,
      this.attachment,
      this.issueDate,
      this.fromDate,
      this.expiryDate,
      this.identificationNumber,
      this.isDocument,
      this.hasExpired,
      this.showDocumentToEmp});

  Data.fromJson(Map<String, dynamic> json) {
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    designationWiseDocumentID = json['designationWiseDocumentID'];
    joiningDocumentID = json['joiningDocumentID'];
    documentName = json['documentName'];
    attachment = json['attachment'] == null ? [] : json['attachment']?.cast<String>();
    issueDate = json['issueDate'];
    fromDate = json['fromDate'];
    expiryDate = json['expiryDate'];
    identificationNumber = json['identificationNumber'];
    isDocument = json['isDocument'];
    hasExpired = json['hasExpired'];
    showDocumentToEmp = json['showDocumentToEmp'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['joiningDocumentMasterID'] = this.joiningDocumentMasterID;
    data['designationWiseDocumentID'] = this.designationWiseDocumentID;
    data['joiningDocumentID'] = this.joiningDocumentID;
    data['documentName'] = this.documentName;
    data['attachment'] = this.attachment;
    data['issueDate'] = this.issueDate;
    data['fromDate'] = this.fromDate;
    data['expiryDate'] = this.expiryDate;
    data['identificationNumber'] = this.identificationNumber;
    data['isDocument'] = this.isDocument;
    data['hasExpired'] = this.hasExpired;
    data['showDocumentToEmp'] = this.showDocumentToEmp;
    return data;
  }
}
