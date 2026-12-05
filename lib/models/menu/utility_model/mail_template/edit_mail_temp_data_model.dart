class GetMailTemplateDataModel {
  int? status;
  Data? data;

  GetMailTemplateDataModel({this.status, this.data});

  GetMailTemplateDataModel.fromJson(Map<String, dynamic> json) {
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
  int? mailTemplateID;
  int? companyMasterID;
  int? mailTypeID;
  String? subject;
  String? body;
  String? status;
  String? createBy;

  Data(
      {this.mailTemplateID,
      this.companyMasterID,
      this.mailTypeID,
      this.subject,
      this.body,
      this.status,
      this.createBy});

  Data.fromJson(Map<String, dynamic> json) {
    mailTemplateID = json['mailTemplateID'];
    companyMasterID = json['companyMasterID'];
    mailTypeID = json['mailTypeID'];
    subject = json['subject'];
    body = json['body'];
    status = json['status'];
    createBy = json['createBy'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mailTemplateID'] = this.mailTemplateID;
    data['companyMasterID'] = this.companyMasterID;
    data['mailTypeID'] = this.mailTypeID;
    data['subject'] = this.subject;
    data['body'] = this.body;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    return data;
  }
}
