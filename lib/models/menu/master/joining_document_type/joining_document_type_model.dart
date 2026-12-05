class JoiningDocumentTypeModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  JoiningDocumentTypeModel({this.status, this.data, this.totalcount});

  JoiningDocumentTypeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    totalcount = json['totalcount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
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
  bool? setReminderForExpiry;
  String? reminderBeforeDays;
  String? reminderFrequency;
  int? status;
  String? createBy;
  String? updateBy;
  String? createdAt;
  String? updatedAt;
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
      this.setReminderForExpiry,
      this.reminderBeforeDays,
      this.reminderFrequency,
      this.status,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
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
    setReminderForExpiry = json['setReminderForExpiry'];
    reminderBeforeDays = json['reminderBeforeDays'];
    reminderFrequency = json['reminderFrequency'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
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
    data['setReminderForExpiry'] = this.setReminderForExpiry;
    data['reminderBeforeDays'] = this.reminderBeforeDays;
    data['reminderFrequency'] = this.reminderFrequency;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterID'] = this.companyMasterID;
    return data;
  }
}
