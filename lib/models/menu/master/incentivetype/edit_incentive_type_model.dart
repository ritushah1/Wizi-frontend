class EditIncentiveTypeModel {
  int? status;
  Data? data;

  EditIncentiveTypeModel({this.status, this.data});

  EditIncentiveTypeModel.fromJson(Map<String, dynamic> json) {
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
  String? incentivetypeID;
  String? companyMasterID;
  String? incentivetypename;
  String? showinsalaryslip;
  String? consider;
  int? status;
  String? createBy;
  String? createByIp;
  String? pfApplicable;
  String? esicApplicable;
  dynamic employeeESICPer;
  dynamic employerESICPer;
  String? incTypeDisplayName;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.incentivetypeID,
      this.companyMasterID,
      this.incentivetypename,
      this.showinsalaryslip,
      this.consider,
      this.status,
      this.createBy,
      this.createByIp,
      this.pfApplicable,
      this.esicApplicable,
      this.employeeESICPer,
      this.employerESICPer,
      this.incTypeDisplayName,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    incentivetypeID = json['IncentivetypeID'];
    companyMasterID = json['companyMasterID'];
    incentivetypename = json['incentivetypename'];
    showinsalaryslip = json['showinsalaryslip'];
    consider = json['consider'];
    status = json['status'];
    createBy = json['createBy'];
    createByIp = json['createByIp'];
    pfApplicable = json['pfApplicable'];
    esicApplicable = json['esicApplicable'];
    employeeESICPer = json['employeeESICPer'];
    employerESICPer = json['employerESICPer'];
    incTypeDisplayName = json['inc_type_displayName'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IncentivetypeID'] = this.incentivetypeID;
    data['companyMasterID'] = this.companyMasterID;
    data['incentivetypename'] = this.incentivetypename;
    data['showinsalaryslip'] = this.showinsalaryslip;
    data['consider'] = this.consider;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['createByIp'] = this.createByIp;
    data['pfApplicable'] = this.pfApplicable;
    data['esicApplicable'] = this.esicApplicable;
    data['employeeESICPer'] = this.employeeESICPer;
    data['employerESICPer'] = this.employerESICPer;
    data['inc_type_displayName'] = this.incTypeDisplayName;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
