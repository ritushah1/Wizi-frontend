class MailTemplateTypeModel {
  int? status;
  List<MailTemplateTypeData>? data;
  int? totalcount;

  MailTemplateTypeModel({this.status, this.data, this.totalcount});

  MailTemplateTypeModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <MailTemplateTypeData>[];
      json['data'].forEach((v) {
        data!.add(new MailTemplateTypeData.fromJson(v));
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

class MailTemplateTypeData {
  int? mailTypeID;
  String? mailTypename;

  MailTemplateTypeData({
    this.mailTypeID,
    this.mailTypename,
  });

  MailTemplateTypeData.fromJson(Map<String, dynamic> json) {
    mailTypeID = json['mailTypeID'];
    mailTypename = json['mailTypename'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['mailTypeID'] = this.mailTypeID;
    data['mailTypename'] = this.mailTypename;
    return data;
  }
}
