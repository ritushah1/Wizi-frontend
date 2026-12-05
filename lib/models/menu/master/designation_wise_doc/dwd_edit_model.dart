class DesignationWiseDocEditModel {
  int? status;
  Data? data;

  DesignationWiseDocEditModel({this.status, this.data});

  DesignationWiseDocEditModel.fromJson(Map<String, dynamic> json) {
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
  List<DocumentType>? documentType;
  String? designationId;
  String? designationName;

  Data({this.documentType, this.designationId, this.designationName});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['documentType'] != null) {
      documentType = <DocumentType>[];
      json['documentType'].forEach((v) {
        documentType!.add(new DocumentType.fromJson(v));
      });
    }
    designationId = json['designationId'];
    designationName = json['designationName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.documentType != null) {
      data['documentType'] = this.documentType!.map((v) => v.toJson()).toList();
    }
    data['designationId'] = this.designationId;
    data['designationName'] = this.designationName;
    return data;
  }
}

class DocumentType {
  String? designationWiseDocumentID;
  int? joiningDocumentMasterID;
  String? documentName;
  bool? add;
  bool? isRequired;
  String? requiredUserType;

  DocumentType(
      {this.designationWiseDocumentID,
        this.joiningDocumentMasterID,
        this.documentName,
        this.add,
        this.isRequired,
        this.requiredUserType});

  DocumentType.fromJson(Map<String, dynamic> json) {
    designationWiseDocumentID = json['designationWiseDocumentID'];
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    documentName = json['documentName'];
    add = json['add'];
    isRequired = json['isRequired'];
    requiredUserType = json['requiredUserType'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['designationWiseDocumentID'] = this.designationWiseDocumentID;
    data['joiningDocumentMasterID'] = this.joiningDocumentMasterID;
    data['documentName'] = this.documentName;
    data['add'] = this.add;
    data['isRequired'] = this.isRequired;
    data['requiredUserType'] = this.requiredUserType;
    return data;
  }
}
