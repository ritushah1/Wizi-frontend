import 'city_model.dart';

class CompanyMaster {
  int? companyMasterID;
  String? companyName;
  String? companyAddress;
  String? companyWebsite;
  String? companyEmail;
  String? companyLogo;
  String? parentCompanyMasterID;
  String? subCompanyRequired;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyTypeid;
  CityMaster? cityMaster;
  CompanyType? companyType;

  CompanyMaster(
      {this.companyMasterID,
      this.companyName,
      this.companyAddress,
      this.companyWebsite,
      this.companyEmail,
      this.companyLogo,
      this.parentCompanyMasterID,
      this.subCompanyRequired,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.cityMasterID,
      this.companyTypeid,
      this.cityMaster,
      this.companyType});

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
    companyAddress = json['companyAddress'];
    companyWebsite = json['companyWebsite'];
    companyEmail = json['companyEmail'];
    companyLogo = json['companyLogo'];
    parentCompanyMasterID = json['parentCompanyMasterID'];
    subCompanyRequired = json['subCompanyRequired'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
    cityMaster = json['cityMaster'] != null ? CityMaster.fromJson(json['cityMaster']) : null;
    companyType = json['companyType'] != null ? CompanyType.fromJson(json['companyType']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['companyMasterID'] = companyMasterID;
    data['companyName'] = companyName;
    data['companyAddress'] = companyAddress;
    data['companyWebsite'] = companyWebsite;
    data['companyEmail'] = companyEmail;
    data['companyLogo'] = companyLogo;
    data['parentCompanyMasterID'] = parentCompanyMasterID;
    data['subCompanyRequired'] = subCompanyRequired;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    data['cityMasterID'] = cityMasterID;
    data['companyTypeid'] = companyTypeid;
    if (cityMaster != null) {
      data['cityMaster'] = cityMaster!.toJson();
    }
    if (companyType != null) {
      data['companyType'] = companyType!.toJson();
    }
    return data;
  }
}

class CompanyType {
  int? companyTypeID;
  String? companyTypename;
  String? status;
  String? createBy;
  String? updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;

  CompanyType(
      {this.companyTypeID,
      this.companyTypename,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt});

  CompanyType.fromJson(Map<String, dynamic> json) {
    companyTypeID = json['companyTypeID'];
    companyTypename = json['companyTypename'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['companyTypeID'] = companyTypeID;
    data['companyTypename'] = companyTypename;
    data['status'] = status;
    data['createBy'] = createBy;
    data['updateBy'] = updateBy;
    data['createByIp'] = createByIp;
    data['updateByIp'] = updateByIp;
    data['createdAt'] = createdAt;
    data['updatedAt'] = updatedAt;
    return data;
  }
}
