class CompanyMasterListModel {
  int? status;
  String? message;
  List<Data>? data;
  int? totalcount;

  CompanyMasterListModel({this.status, this.message, this.data, this.totalcount});

  CompanyMasterListModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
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
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;
  String? companyWebsite;
  String? companyEmail;
  String? companyLogo;
  String? cpName;
  String? cpMobileNo;
  String? cpEmail;
  String? parentCompanyMasterID;
  String? subCompanyRequired;
  String? status;
  String? employeeCodePattern;
  dynamic expenseDatePicker;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? panNumber;
  String? tanNumber;
  String? companyDescription;
  String? employeeCodeType;
  String? authorizedSignature;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyTypeid;
  CityMaster? cityMaster;

  Data(
      {this.companyMasterID,
      this.companyName,
      this.companyAddress,
      this.companyWebsite,
      this.companyEmail,
      this.companyLogo,
      this.cpName,
      this.cpMobileNo,
      this.cpEmail,
      this.parentCompanyMasterID,
      this.subCompanyRequired,
      this.status,
      this.employeeCodePattern,
      this.expenseDatePicker,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.panNumber,
      this.tanNumber,
      this.companyDescription,
      this.employeeCodeType,
      this.authorizedSignature,
      this.createdAt,
      this.updatedAt,
      this.cityMasterID,
      this.companyTypeid,
      this.cityMaster});

  Data.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    companyWebsite = json['companyWebsite'];
    companyEmail = json['companyEmail'];
    companyLogo = json['companyLogo'];
    cpName = json['cpName'];
    cpMobileNo = json['cpMobileNo'];
    cpEmail = json['cpEmail'];
    parentCompanyMasterID = json['parentCompanyMasterID'];
    subCompanyRequired = json['subCompanyRequired'];
    status = json['status'];
    employeeCodePattern = json['employeeCodePattern'];
    expenseDatePicker = json['expenseDatePicker'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    panNumber = json['panNumber'];
    tanNumber = json['tanNumber'];
    companyDescription = json['companyDescription'];
    employeeCodeType = json['employeeCodeType'];
    authorizedSignature = json['authorizedSignature'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
    cityMaster = json['cityMaster'] != null ? new CityMaster.fromJson(json['cityMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    data['companyAddress'] = this.companyAddress;
    data['companyWebsite'] = this.companyWebsite;
    data['companyEmail'] = this.companyEmail;
    data['companyLogo'] = this.companyLogo;
    data['cpName'] = this.cpName;
    data['cpMobileNo'] = this.cpMobileNo;
    data['cpEmail'] = this.cpEmail;
    data['parentCompanyMasterID'] = this.parentCompanyMasterID;
    data['subCompanyRequired'] = this.subCompanyRequired;
    data['status'] = this.status;
    data['employeeCodePattern'] = this.employeeCodePattern;
    data['expenseDatePicker'] = this.expenseDatePicker;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['panNumber'] = this.panNumber;
    data['tanNumber'] = this.tanNumber;
    data['companyDescription'] = this.companyDescription;
    data['employeeCodeType'] = this.employeeCodeType;
    data['authorizedSignature'] = this.authorizedSignature;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['cityMasterID'] = this.cityMasterID;
    data['companyTypeid'] = this.companyTypeid;
    if (this.cityMaster != null) {
      data['cityMaster'] = this.cityMaster!.toJson();
    }
    return data;
  }
}

class CityMaster {
  int? cityMasterID;
  String? cityName;

  CityMaster({this.cityMasterID, this.cityName});

  CityMaster.fromJson(Map<String, dynamic> json) {
    cityMasterID = json['cityMasterID'];
    cityName = json['cityName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['cityMasterID'] = this.cityMasterID;
    data['cityName'] = this.cityName;
    return data;
  }
}
