class EditContractorModel {
  int? status;
  Data? data;

  EditContractorModel({this.status, this.data});

  EditContractorModel.fromJson(Map<String, dynamic> json) {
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
  String? bankIFSC;
  int? bankMasterID;
  String? bankAccountNo;
  String? pancard;
  String? gstNumber;
  String? contractorAddress;
  int? createBy;
  int? updateBy;
  String? createdAt;
  String? updatedAt;
  int? cityMasterCityMasterID;
  String? cityMasterCityName;
  int? cityMasterStateMasterStateMasterID;
  String? cityMasterStateMasterStateName;
  String? cityMasterStateMasterStateCode;
  int? cityMasterStateMasterStatus;
  String? cityMasterStateMasterCreateBy;
  String? cityMasterStateMasterCreateByIp;
  String? cityMasterStateMasterCreatedAt;
  String? cityMasterStateMasterUpdatedAt;
  int? cityMasterStateMasterCountryMasterID;
  int? companyMasterCompanyMasterID;
  String? companyMasterCompanyName;
  int? bankMasterBankMasterID;
  String? bankMasterBankName;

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
      this.bankIFSC,
      this.bankAccountNo,
      this.pancard,
      this.gstNumber,
      this.contractorAddress,
      this.createBy,
      this.updateBy,
      this.createdAt,
      this.updatedAt,
      this.bankMasterID,
      this.cityMasterCityMasterID,
      this.cityMasterCityName,
      this.cityMasterStateMasterStateMasterID,
      this.cityMasterStateMasterStateName,
      this.cityMasterStateMasterStateCode,
      this.cityMasterStateMasterStatus,
      this.cityMasterStateMasterCreateBy,
      this.cityMasterStateMasterCreateByIp,
      this.cityMasterStateMasterCreatedAt,
      this.cityMasterStateMasterUpdatedAt,
      this.cityMasterStateMasterCountryMasterID,
      this.companyMasterCompanyMasterID,
      this.companyMasterCompanyName,
      this.bankMasterBankMasterID,
      this.bankMasterBankName});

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
    bankIFSC = json['bankIFSC'];
    bankAccountNo = json['bankAccountNo'];
    pancard = json['pancard'];
    gstNumber = json['gstNumber'];
    contractorAddress = json['contractorAddress'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    bankMasterID = json['bankMasterID'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterCityMasterID = json['cityMaster.cityMasterID'];
    cityMasterCityName = json['cityMaster.cityName'];
    cityMasterStateMasterStateMasterID = json['cityMaster.stateMaster.stateMasterID'];
    cityMasterStateMasterStateName = json['cityMaster.stateMaster.stateName'];
    cityMasterStateMasterStateCode = json['cityMaster.stateMaster.stateCode'];
    cityMasterStateMasterStatus = json['cityMaster.stateMaster.status'];
    cityMasterStateMasterCreateBy = json['cityMaster.stateMaster.createBy'];
    cityMasterStateMasterCreateByIp = json['cityMaster.stateMaster.createByIp'];
    cityMasterStateMasterCreatedAt = json['cityMaster.stateMaster.createdAt'];
    cityMasterStateMasterUpdatedAt = json['cityMaster.stateMaster.updatedAt'];
    cityMasterStateMasterCountryMasterID = json['cityMaster.stateMaster.countryMasterID'];
    companyMasterCompanyMasterID = json['companyMaster.companyMasterID'];
    companyMasterCompanyName = json['companyMaster.companyName'];
    bankMasterBankMasterID = json['bankMaster.bankMasterID'];
    bankMasterBankName = json['bankMaster.bankName'];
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
    data['bankIFSC'] = this.bankIFSC;
    data['bankAccountNo'] = this.bankAccountNo;
    data['pancard'] = this.pancard;
    data['gstNumber'] = this.gstNumber;
    data['contractorAddress'] = this.contractorAddress;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['bankMasterID'] = this.bankMasterID;
    data['cityMaster.cityMasterID'] = this.cityMasterCityMasterID;
    data['cityMaster.cityName'] = this.cityMasterCityName;
    data['cityMaster.stateMaster.stateMasterID'] = this.cityMasterStateMasterStateMasterID;
    data['cityMaster.stateMaster.stateName'] = this.cityMasterStateMasterStateName;
    data['cityMaster.stateMaster.stateCode'] = this.cityMasterStateMasterStateCode;
    data['cityMaster.stateMaster.status'] = this.cityMasterStateMasterStatus;
    data['cityMaster.stateMaster.createBy'] = this.cityMasterStateMasterCreateBy;
    data['cityMaster.stateMaster.createByIp'] = this.cityMasterStateMasterCreateByIp;
    data['cityMaster.stateMaster.createdAt'] = this.cityMasterStateMasterCreatedAt;
    data['cityMaster.stateMaster.updatedAt'] = this.cityMasterStateMasterUpdatedAt;
    data['cityMaster.stateMaster.countryMasterID'] = this.cityMasterStateMasterCountryMasterID;
    data['companyMaster.companyMasterID'] = this.companyMasterCompanyMasterID;
    data['companyMaster.companyName'] = this.companyMasterCompanyName;
    data['bankMaster.bankMasterID'] = this.bankMasterBankMasterID;
    data['bankMaster.bankName'] = this.bankMasterBankName;
    return data;
  }
}
