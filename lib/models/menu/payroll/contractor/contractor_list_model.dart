class ContractorModel {
  int? status;
  List<Data>? data;
  int? totalcount;

  ContractorModel({this.status, this.data, this.totalcount});

  ContractorModel.fromJson(Map<String, dynamic> json) {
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
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['totalcount'] = this.totalcount;
    return data;
  }
}

class Data {
  int? contractorId;
  String? contractorName;
  String? shortName;
  String? contractorCode;
  String? website;
  String? contactPersonName;
  String? contactNo;
  String? dateofIncorporation;
  String? email;
  int? cityMasterID;
  int? companyMasterID;
  int? status;
  String? registrationNo;
  String? aboutContractor;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  String? companyMasterCompanyName;
  String? cityMasterCityName;
  bool isSelected = false;

  Data(
      {this.contractorId,
      this.contractorName,
      this.shortName,
      this.contractorCode,
      this.website,
      this.contactPersonName,
      this.contactNo,
      this.dateofIncorporation,
      this.email,
      this.cityMasterID,
      this.companyMasterID,
      this.status,
      this.registrationNo,
      this.aboutContractor,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterCompanyName,
      this.cityMasterCityName,
      this.isSelected = false});

  Data.fromJson(Map<String, dynamic> json) {
    contractorId = json['contractorId'];
    contractorName = json['contractorName'];
    shortName = json['shortName'];
    contractorCode = json['contractorCode'];
    website = json['website'];
    contactPersonName = json['contactPersonName'];
    contactNo = json['contactNo'];
    dateofIncorporation = json['dateofIncorporation'];
    email = json['email'];
    cityMasterID = json['cityMasterID'];
    companyMasterID = json['companyMasterID'];
    status = json['status'];
    registrationNo = json['registrationNo'];
    aboutContractor = json['aboutContractor'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    cityMasterCityName = json['cityMaster.cityName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['contractorId'] = this.contractorId;
    data['contractorName'] = this.contractorName;
    data['shortName'] = this.shortName;
    data['contractorCode'] = this.contractorCode;
    data['website'] = this.website;
    data['contactPersonName'] = this.contactPersonName;
    data['contactNo'] = this.contactNo;
    data['dateofIncorporation'] = this.dateofIncorporation;
    data['email'] = this.email;
    data['cityMasterID'] = this.cityMasterID;
    data['companyMasterID'] = this.companyMasterID;
    data['status'] = this.status;
    data['registrationNo'] = this.registrationNo;
    data['aboutContractor'] = this.aboutContractor;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    data['cityMaster.cityName'] = this.cityMasterCityName;
    return data;
  }
}
