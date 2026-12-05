class JoiningDocumentTypeModel {
  int? status;
  Data? data;

  JoiningDocumentTypeModel({this.status, this.data});

  JoiningDocumentTypeModel.fromJson(Map<String, dynamic> json) {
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
  int? joiningDocumentMasterID;
  String? documentName;
  String? description;
  List<String>? documentFileType;
  bool? hasFromDate;
  bool? hasIssueDate;
  bool? hasExpiryDate;
  bool? hasIdentificationNumber;

  int? companyMasterID;

  Data(
      {this.joiningDocumentMasterID,
        this.documentName,
        this.description,
        this.documentFileType,
        this.hasFromDate,
        this.hasIssueDate,
        this.hasExpiryDate,
        this.hasIdentificationNumber,

        this.companyMasterID});

  Data.fromJson(Map<String, dynamic> json) {
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    documentName = json['documentName'];
    description = json['description'];
    documentFileType = json['documentFileType']?.cast<String>();
    hasFromDate = json['hasFromDate'];
    hasIssueDate = json['hasIssueDate'];
    hasExpiryDate = json['hasExpiryDate'];
    hasIdentificationNumber = json['hasIdentificationNumber'];

    companyMasterID = json['companyMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['joiningDocumentMasterID'] = this.joiningDocumentMasterID;
    data['documentName'] = this.documentName;
    data['description'] = this.description;
    data['documentFileType'] = this.documentFileType;
    data['hasFromDate'] = this.hasFromDate;
    data['hasIssueDate'] = this.hasIssueDate;
    data['hasExpiryDate'] = this.hasExpiryDate;
    data['hasIdentificationNumber'] = this.hasIdentificationNumber;

    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
