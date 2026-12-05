class DesignationWiseDocEditDataModel {
  int? status;
  List<DocumentType>? data;

  DesignationWiseDocEditDataModel({this.status, this.data});

  DesignationWiseDocEditDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DocumentType>[];
      json['data'].forEach((v) {
        data!.add(new DocumentType.fromJson(v));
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

class DocumentType {
  String? designationWiseDocumentID;
  int? joiningDocumentMasterID;
  String? documentName;
  bool? add;
  bool? isRequired;
  String? requiredUserType;

  DocumentType(
      {this.joiningDocumentMasterID,
      this.documentName,
      this.add,
      this.isRequired,
      this.requiredUserType,
      this.designationWiseDocumentID});

  DocumentType.fromJson(Map<String, dynamic> json) {
    joiningDocumentMasterID = json['joiningDocumentMasterID'];
    designationWiseDocumentID = json['designationWiseDocumentID'];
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
