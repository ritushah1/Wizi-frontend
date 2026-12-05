class MailTemplateListModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  MailTemplateListModel({this.status, this.data, this.totalcount});

  MailTemplateListModel.fromJson(Map<String, dynamic> json) {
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
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? mailTemplateID;
  int? companyMasterID;
  int? mailTypeID;
  String? subject;
  String? body;
  String? status;
  String? createBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;
  int? mailTemplateTypeMailTypeID;
  String? mailTemplateTypeMailTypename;
  String? mailTemplateTypeStatus;

  Data({
    this.mailTemplateID,
    this.companyMasterID,
    this.mailTypeID,
    this.subject,
    this.body,
    this.status,
    this.createBy,
    this.createdAt,
    this.updatedAt,
    this.companyMasterCompanyMasterID,
    this.companyMasterCompanyName,
    this.mailTemplateTypeMailTypeID,
    this.mailTemplateTypeMailTypename,
    this.mailTemplateTypeStatus,
  });

  Data.fromJson(Map<String, dynamic> json) {
    mailTemplateID = json['mailTemplateID'];
    companyMasterID = json['companyMasterID'];
    mailTypeID = json['mailTypeID'];
    subject = json['subject'];
    body = json['body'];
    status = json['status'];
    createBy = json['createBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    mailTemplateTypeMailTypeID = json['mailTemplateType.mailTypeID'];
    mailTemplateTypeMailTypename = json['mailTemplateType.mailTypename'];
    mailTemplateTypeStatus = json['mailTemplateType.status'];
  }
}
