class AddCompanyDocumentModel {
  int? status;
  String? message;
  Data? data;

  AddCompanyDocumentModel({this.status, this.message, this.data});

  AddCompanyDocumentModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? status;
  int? companyDocumentID;
  int? userMasterID;
  int? companyDocumentTypeID;
  String? document;

  Data({
    this.status,
    this.companyDocumentID,
    this.userMasterID,
    this.companyDocumentTypeID,
    this.document,
  });

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    companyDocumentID = json['companyDocumentID'];
    userMasterID = json['userMasterID'];
    companyDocumentTypeID = json['companyDocumentTypeID'];
    document = json['document'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['companyDocumentID'] = this.companyDocumentID;
    data['userMasterID'] = this.userMasterID;
    data['companyDocumentTypeID'] = this.companyDocumentTypeID;
    data['document'] = this.document;

    return data;
  }
}
