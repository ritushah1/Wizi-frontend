class EditDocumentListModel {
  int? status;
  Data? data;

  EditDocumentListModel({this.status, this.data});

  EditDocumentListModel.fromJson(Map<String, dynamic> json) {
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
  int? userDocumentID;
  String? document;
  String? documentNumber;
  String? nameOnDocument;
  String? expiryDate;
  bool? isMultiPageAadharCard;
  String? document1;

  Data({
    this.userDocumentID,
    this.document,
    this.documentNumber,
    this.nameOnDocument,
    this.expiryDate,
    this.isMultiPageAadharCard,
    this.document1,
  });

  Data.fromJson(Map<String, dynamic> json) {
    userDocumentID = json['userDocumentID'];
    document = json['document'];
    isMultiPageAadharCard = json['isMultiPageAadharCard'];
    document1 = json['document1'];
    documentNumber = json['documentNumber'];
    nameOnDocument = json['nameOnDocument'];
    expiryDate = json['expiryDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userDocumentID'] = this.userDocumentID;
    data['document'] = this.document;
    data['isMultiPageAadharCard'] = this.isMultiPageAadharCard;
    data['document1'] = this.document1;
    data['documentNumber'] = this.documentNumber;
    data['nameOnDocument'] = this.nameOnDocument;
    data['expiryDate'] = this.expiryDate;
    return data;
  }
}
