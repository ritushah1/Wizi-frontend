// ignore_for_file: unnecessary_question_mark

class GatePassVisitorModel {
  int? status;
  List<VisitorData>? data;

  GatePassVisitorModel({this.status, this.data});

  GatePassVisitorModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    if (json['data'] != null) {
      data = <VisitorData>[];
      json['data'].forEach((v) {
        data!.add(new VisitorData.fromJson(v));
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

class VisitorData {
  bool? isSelected;
  int? visitorsid;
  String? visitorsFirstName;
  String? visitorsLastName;
  String? visitorsPhone;
  String? visitorsComapny;
  int? companyMasterID;
  int? status;
  String? createBy;
  String? updateBy;
  String? updatedAt;

  VisitorData(
      {this.visitorsid,
      this.visitorsFirstName,
      this.visitorsLastName,
      this.visitorsPhone,
      this.visitorsComapny,
      this.companyMasterID,
      this.status,
      this.createBy,
      this.updateBy,
      this.updatedAt});

  VisitorData.fromJson(Map<String, dynamic> json) {
    visitorsid = json['visitorsid'];
    visitorsFirstName = json['visitorsFirstName'];
    visitorsLastName = json['visitorsLastName'];
    visitorsPhone = json['visitorsPhone'];
    visitorsComapny = json['visitorsComapny'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['visitorsid'] = this.visitorsid;
    data['visitorsFirstName'] = this.visitorsFirstName;
    data['visitorsLastName'] = this.visitorsLastName;
    data['visitorsPhone'] = this.visitorsPhone;
    data['visitorsComapny'] = this.visitorsComapny;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
