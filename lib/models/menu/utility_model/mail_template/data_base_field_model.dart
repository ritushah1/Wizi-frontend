class DataBaseFieldModel {
  int? status;
  List<DataBaseFields>? data;
  int? totalcount;

  DataBaseFieldModel({this.status, this.data, this.totalcount});

  DataBaseFieldModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <DataBaseFields>[];
      json['data'].forEach((v) {
        data!.add(new DataBaseFields.fromJson(v));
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

class DataBaseFields {
  int? mailfieldsid;
  String? mailfieldsName;
  int? mailTypeID;
  int? status;
  MailTemplateType? mailTemplateType;

  DataBaseFields(
      {this.mailfieldsid,
      this.mailfieldsName,
      this.mailTypeID,
      this.status,
      this.mailTemplateType});

  DataBaseFields.fromJson(Map<String, dynamic> json) {
    mailfieldsid = json['mailfieldsid'];
    mailfieldsName = json['mailfields_name'];
    mailTypeID = json['mailTypeID'];
    status = json['status'];
    mailTemplateType = json['mailTemplateType'] != null
        ? new MailTemplateType.fromJson(json['mailTemplateType'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mailfieldsid'] = this.mailfieldsid;
    data['mailfields_name'] = this.mailfieldsName;
    data['mailTypeID'] = this.mailTypeID;
    data['status'] = this.status;
    if (this.mailTemplateType != null) {
      data['mailTemplateType'] = this.mailTemplateType!.toJson();
    }
    return data;
  }
}

class MailTemplateType {
  int? mailTypeID;
  String? mailTypename;
  String? status;

  MailTemplateType({
    this.mailTypeID,
    this.mailTypename,
    this.status,
  });

  MailTemplateType.fromJson(Map<String, dynamic> json) {
    mailTypeID = json['mailTypeID'];
    mailTypename = json['mailTypename'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mailTypeID'] = this.mailTypeID;
    data['mailTypename'] = this.mailTypename;
    data['status'] = this.status;
    return data;
  }
}
