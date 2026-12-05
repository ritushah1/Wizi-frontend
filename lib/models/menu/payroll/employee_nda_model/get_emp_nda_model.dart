class GetEmpNdaModel {
  int? status;
  Data? data;

  GetEmpNdaModel({this.status, this.data});

  GetEmpNdaModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeNdaid;
  int? ndacategoryid;
  String? ndaname;
  int? userMasterID;
  int? companyMasterID;
  String? description;
  String? givendate;
  String? pdf;
  String? showtoemployee;
  int? status;

  Data({
    this.employeeNdaid,
    this.ndacategoryid,
    this.ndaname,
    this.userMasterID,
    this.companyMasterID,
    this.description,
    this.givendate,
    this.pdf,
    this.showtoemployee,
    this.status,
  });

  Data.fromJson(Map<String, dynamic> json) {
    employeeNdaid = json['employeeNdaid'];
    ndacategoryid = json['Ndacategoryid'];
    ndaname = json['Ndaname'];
    userMasterID = json['userMasterID'];
    companyMasterID = json['companyMasterID'];
    description = json['description'];
    givendate = json['givendate'];
    pdf = json['pdf'];
    showtoemployee = json['showtoemployee'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeNdaid'] = this.employeeNdaid;
    data['Ndacategoryid'] = this.ndacategoryid;
    data['Ndaname'] = this.ndaname;
    data['userMasterID'] = this.userMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['description'] = this.description;
    data['givendate'] = this.givendate;
    data['pdf'] = this.pdf;
    data['showtoemployee'] = this.showtoemployee;
    data['status'] = this.status;
    return data;
  }
}
