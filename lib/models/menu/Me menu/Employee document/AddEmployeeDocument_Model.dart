class AddEmployeeDocumentModel {
  int? status;
  String? message;
  Data? data;

  AddEmployeeDocumentModel({this.status, this.message, this.data});

  AddEmployeeDocumentModel.fromJson(Map<String, dynamic> json) {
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
  int? userDocumentID;
  int? userMasterID;
  int? documentListID;
  String? document;
  String? createBy;
  int? verifyStatus;
  String? updatedAt;
  String? createdAt;
  int? verifyBy;

  Data(
      {this.status,
      this.userDocumentID,
      this.userMasterID,
      this.documentListID,
      this.document,
      this.createBy,
      this.verifyStatus,
      this.updatedAt,
      this.createdAt,
      this.verifyBy});

  Data.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    userDocumentID = json['userDocumentID'];
    userMasterID = json['userMasterID'];
    documentListID = json['documentListID'];
    document = json['document'];
    createBy = json['createBy'];
    verifyStatus = json['verifyStatus'];
    updatedAt = json['updatedAt'];
    createdAt = json['createdAt'];
    verifyBy = json['verifyBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['userDocumentID'] = this.userDocumentID;
    data['userMasterID'] = this.userMasterID;
    data['documentListID'] = this.documentListID;
    data['document'] = this.document;
    data['createBy'] = this.createBy;
    data['verifyStatus'] = this.verifyStatus;
    data['updatedAt'] = this.updatedAt;
    data['createdAt'] = this.createdAt;
    data['verifyBy'] = this.verifyBy;
    return data;
  }
}
