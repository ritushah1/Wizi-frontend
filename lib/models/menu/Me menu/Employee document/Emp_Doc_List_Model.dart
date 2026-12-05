class EmployeeDocumentListModel {
  int? status;
  List<Data>? data;

  EmployeeDocumentListModel({this.status, this.data});

  EmployeeDocumentListModel.fromJson(Map<String, dynamic> json) {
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
  int? userDocumentID;
  String? document;
  int? status;
  String? createBy;
  int? verifyStatus;
  String? verifyBy;
  String? rejectionRemarks;
  String? documentNumber;
  String? nameOnDocument;
  String? expiryDate;
  bool? isMultiPageAadharCard;
  String? document1;
  String? createdAt;
  String? updatedAt;
  int? userMasterID;
  int? documentListID;
  DocumentList? documentList;

  Data(
      {this.userDocumentID,
      this.document,
      this.status,
      this.createBy,
      this.verifyStatus,
      this.verifyBy,
      this.rejectionRemarks,
      this.documentNumber,
      this.nameOnDocument,
      this.expiryDate,
      this.isMultiPageAadharCard,
      this.document1,
      this.createdAt,
      this.updatedAt,
      this.userMasterID,
      this.documentListID,
      this.documentList});

  Data.fromJson(Map<String, dynamic> json) {
    userDocumentID = json['userDocumentID'];
    document = json['document'] == null ? "" : json['document'];
    status = json['status'];
    createBy = json['createBy'];
    verifyStatus = json['verifyStatus'];
    verifyBy = json['verifyBy'];
    rejectionRemarks = json['rejectionRemarks'] == null ? "" : json['rejectionRemarks'];
    documentNumber = json['documentNumber'];
    nameOnDocument = json['nameOnDocument'];
    expiryDate = json['expiryDate'];
    isMultiPageAadharCard = json['isMultiPageAadharCard'];
    document1 = json['document1'];
    createdAt = json['createdAt'];

    updatedAt = json['updatedAt'];
    userMasterID = json['userMasterID'];
    documentListID = json['documentListID'];
    documentList =
        json['documentList'] != null ? new DocumentList.fromJson(json['documentList']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userDocumentID'] = this.userDocumentID;
    data['document'] = this.document;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['verifyStatus'] = this.verifyStatus;
    data['verifyBy'] = this.verifyBy;
    data['rejectionRemarks'] = this.rejectionRemarks;
    data['documentNumber'] = this.documentNumber;
    data['nameOnDocument'] = this.nameOnDocument;
    data['expiryDate'] = this.expiryDate;
    data['isMultiPageAadharCard'] = this.isMultiPageAadharCard;
    data['document1'] = this.document1;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['userMasterID'] = this.userMasterID;
    data['documentListID'] = this.documentListID;
    if (this.documentList != null) {
      data['documentList'] = this.documentList!.toJson();
    }
    return data;
  }
}

class DocumentList {
  int? documentListID;
  String? documentName;
  int? status;

  DocumentList({
    this.documentListID,
    this.documentName,
    this.status,
  });

  DocumentList.fromJson(Map<String, dynamic> json) {
    documentListID = json['documentListID'];
    documentName = json['documentName'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['documentListID'] = this.documentListID;
    data['documentName'] = this.documentName;
    data['status'] = this.status;
    return data;
  }
}
