class GatePassCompanyModel {
  int? status;
  String? message;
  List<CompanyData>? data;

  GatePassCompanyModel({this.status, this.message, this.data});

  GatePassCompanyModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    if (json['data'] != null) {
      data = <CompanyData>[];
      json['data'].forEach((v) {
        data!.add(new CompanyData.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class CompanyData {
  bool isSelected = false;
  int? companyMasterID;
  String? companyName;
  String? customerListPreference;
  bool? visitGeoCheck;
  bool? showVisitCheckInAttachment;
  bool? requiredVisitCheckInAttachment;
  bool? showVisitCheckOutAttachment;
  bool? requiredVisitCheckOutAttachment;
  int? cityMasterStateMasterCountryMasterID;

  CompanyData({
    this.companyMasterID,
    this.companyName,
    this.customerListPreference,
    this.visitGeoCheck,
    this.showVisitCheckInAttachment,
    this.requiredVisitCheckInAttachment,
    this.showVisitCheckOutAttachment,
    this.requiredVisitCheckOutAttachment,
    this.cityMasterStateMasterCountryMasterID,
  });

  CompanyData.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    customerListPreference = json['customerListPreference'];
    visitGeoCheck = json['visit_geo_check'];
    showVisitCheckInAttachment = json['showVisitCheckInAttachment'];
    requiredVisitCheckInAttachment = json['requiredVisitCheckInAttachment'];
    showVisitCheckOutAttachment = json['showVisitCheckOutAttachment'];
    requiredVisitCheckOutAttachment = json['requiredVisitCheckOutAttachment'];
    cityMasterStateMasterCountryMasterID = json['cityMaster.stateMaster.countryMasterID'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['customerListPreference'] = this.customerListPreference;
    data['visit_geo_check'] = this.visitGeoCheck;
    data['showVisitCheckInAttachment'] = this.showVisitCheckInAttachment;
    data['requiredVisitCheckInAttachment'] = this.requiredVisitCheckInAttachment;
    data['showVisitCheckOutAttachment'] = this.showVisitCheckOutAttachment;
    data['requiredVisitCheckOutAttachment'] = this.requiredVisitCheckOutAttachment;
    data['cityMaster.stateMaster.countryMasterID'] = this.cityMasterStateMasterCountryMasterID;
    return data;
  }
}
