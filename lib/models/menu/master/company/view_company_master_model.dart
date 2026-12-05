class ViewCompanyMasterModel {
  int? status;
  String? message;
  Data? data;

  ViewCompanyMasterModel({this.status, this.message, this.data});

  ViewCompanyMasterModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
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
  String? panNumber;
  String? tanNumber;
  dynamic companyDescription;
  String? employeeCodeType;
  String? authorizedSignature;
  String? customerListPreference;
  String? ownerName;
  String? ownerFatherName;
  bool? tdsdeduction;
  bool? uniqueEmpCode;
  String? cinNumber;
  String? fileUploadType;
  bool? isAttnStatusChangeable;
  String? letterHead;
  String? weekOffSalaryType;
  List<int>? payheadMasterId;
  String? ptDeduction;
  bool? addUserStepper;
  bool? showVisitCheckInAttachment;
  bool? requiredVisitCheckInAttachment;
  bool? showVisitCheckOutAttachment;
  bool? requiredVisitCheckOutAttachment;
  String? otBasedOn;
  String? createdAt;
  String? updatedAt;
  int? cityMasterID;
  int? companyTypeid;
  int? cityMasterCityMasterID;
  String? cityMasterCityName;
  int? cityMasterStatus;
  String? cityMasterCreateBy;
  String? cityMasterCreateByIp;
  String? cityMasterCreatedAt;
  String? cityMasterUpdatedAt;
  int? cityMasterStateMasterID;
  int? cityMasterStateMasterStateMasterID;
  String? cityMasterStateMasterStateName;
  String? cityMasterStateMasterStateCode;
  int? cityMasterStateMasterStatus;
  String? cityMasterStateMasterCreateBy;
  String? cityMasterStateMasterCreateByIp;
  String? cityMasterStateMasterCreatedAt;
  String? cityMasterStateMasterUpdatedAt;
  int? cityMasterStateMasterCountryMasterID;
  int? cityMasterStateMasterCountryMasterCountryMasterID;
  String? cityMasterStateMasterCountryMasterCountryName;
  String? cityMasterStateMasterCountryMasterCountryCode;
  int? cityMasterStateMasterCountryMasterStatus;
  String? cityMasterStateMasterCountryMasterCreateBy;
  String? cityMasterStateMasterCountryMasterCreateByIp;
  String? cityMasterStateMasterCountryMasterCreatedAt;
  String? cityMasterStateMasterCountryMasterUpdatedAt;
  int? companyTypeCompanyTypeID;
  String? companyTypeCompanyTypename;
  String? companyTypeStatus;
  String? companyTypeCreateBy;
  String? companyTypeCreatedAt;
  String? companyTypeUpdatedAt;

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
      this.panNumber,
      this.tanNumber,
      this.companyDescription,
      this.employeeCodeType,
      this.authorizedSignature,
      this.customerListPreference,
      this.ownerName,
      this.ownerFatherName,
      this.tdsdeduction,
      this.uniqueEmpCode,
      this.cinNumber,
      this.fileUploadType,
      this.isAttnStatusChangeable,
      this.letterHead,
      this.weekOffSalaryType,
      this.payheadMasterId,
      this.ptDeduction,
      this.addUserStepper,
      this.showVisitCheckInAttachment,
      this.requiredVisitCheckInAttachment,
      this.showVisitCheckOutAttachment,
      this.requiredVisitCheckOutAttachment,
      this.otBasedOn,
      this.createdAt,
      this.updatedAt,
      this.cityMasterID,
      this.companyTypeid,
      this.companyTypeCompanyTypeID,
      this.companyTypeCompanyTypename,
      this.companyTypeStatus,
      this.companyTypeCreateBy,
      this.companyTypeCreatedAt,
      this.companyTypeUpdatedAt,
      this.cityMasterCityName,
      this.cityMasterCityMasterID,
      this.cityMasterStateMasterID,
      this.cityMasterStateMasterStateName,
      this.cityMasterStateMasterStateMasterID,
      this.cityMasterStateMasterCountryMasterID,
      this.cityMasterStateMasterCountryMasterCountryName,
      this.cityMasterStateMasterCountryMasterCountryMasterID});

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
    panNumber = json['panNumber'];
    tanNumber = json['tanNumber'];
    companyDescription = json['companyDescription'];
    employeeCodeType = json['employeeCodeType'];
    authorizedSignature = json['authorizedSignature'];
    customerListPreference = json['customerListPreference'];
    ownerName = json['ownerName'];
    ownerFatherName = json['ownerFatherName'];
    tdsdeduction = json['tdsdeduction'];
    uniqueEmpCode = json['uniqueEmpCode'];
    cinNumber = json['cinNumber'];
    fileUploadType = json['fileUploadType'];
    isAttnStatusChangeable = json['isAttnStatusChangeable'];
    letterHead = json['letterHead'];
    weekOffSalaryType = json['weekOffSalaryType'];
    payheadMasterId = json['payheadMasterId'] == null ? [] : json['payheadMasterId']?.cast<int>();
    ptDeduction = json['ptDeduction'];
    addUserStepper = json['addUserStepper'];
    showVisitCheckInAttachment = json['showVisitCheckInAttachment'];
    requiredVisitCheckInAttachment = json['requiredVisitCheckInAttachment'];
    showVisitCheckOutAttachment = json['showVisitCheckOutAttachment'];
    requiredVisitCheckOutAttachment = json['requiredVisitCheckOutAttachment'];
    otBasedOn = json['otBasedOn'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
    companyTypeCompanyTypeID = json['companyType.companyTypeID'];
    companyTypeCompanyTypename = json['companyType.companyTypename'];
    companyTypeStatus = json['companyType.status'];
    companyTypeCreateBy = json['companyType.createBy'];
    companyTypeCreatedAt = json['companyType.createdAt'];
    companyTypeUpdatedAt = json['companyType.updatedAt'];
    cityMasterCityName = json['cityMaster.cityName'];
    cityMasterCityMasterID = json['cityMaster.cityMasterID'];
    cityMasterStateMasterID = json['cityMaster.stateMasterID'];
    cityMasterStateMasterStateName = json['cityMaster.stateMaster.stateName'];
    cityMasterStateMasterStateMasterID = json['cityMaster.stateMaster.stateMasterID'];
    cityMasterStateMasterCountryMasterID = json['cityMaster.stateMaster.countryMasterID'];
    cityMasterStateMasterCountryMasterCountryName = json['cityMaster.stateMaster.countryMaster.countryName'];
    cityMasterStateMasterCountryMasterCountryMasterID = json['cityMaster.stateMaster.countryMaster.countryMasterID'];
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
    data['panNumber'] = this.panNumber;
    data['tanNumber'] = this.tanNumber;
    data['companyDescription'] = this.companyDescription;
    data['employeeCodeType'] = this.employeeCodeType;
    data['authorizedSignature'] = this.authorizedSignature;
    data['customerListPreference'] = this.customerListPreference;
    data['ownerName'] = this.ownerName;
    data['ownerFatherName'] = this.ownerFatherName;
    data['tdsdeduction'] = this.tdsdeduction;
    data['uniqueEmpCode'] = this.uniqueEmpCode;
    data['cinNumber'] = this.cinNumber;
    data['fileUploadType'] = this.fileUploadType;
    data['letterHead'] = this.letterHead;
    data['weekOffSalaryType'] = this.weekOffSalaryType;
    data['payheadMasterId'] = this.payheadMasterId;
    data['ptDeduction'] = this.ptDeduction;
    data['addUserStepper'] = this.addUserStepper;
    data['showVisitCheckInAttachment'] = this.showVisitCheckInAttachment;
    data['requiredVisitCheckInAttachment'] = this.requiredVisitCheckInAttachment;
    data['showVisitCheckOutAttachment'] = this.showVisitCheckOutAttachment;
    data['requiredVisitCheckOutAttachment'] = this.requiredVisitCheckOutAttachment;
    data['otBasedOn'] = this.otBasedOn;
    data['isAttnStatusChangeable'] = this.isAttnStatusChangeable;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['cityMasterID'] = this.cityMasterID;
    data['companyTypeid'] = this.companyTypeid;
    data['companyType.companyTypeID'] = this.companyTypeCompanyTypeID;
    data['companyType.companyTypename'] = this.companyTypeCompanyTypename;
    data['companyType.status'] = this.companyTypeStatus;
    data['companyType.createBy'] = this.companyTypeCreateBy;
    data['companyType.createdAt'] = this.companyTypeCreatedAt;
    data['companyType.updatedAt'] = this.companyTypeUpdatedAt;
    data['cityMaster.cityName'] = this.cityMasterCityName;
    data['cityMaster.cityMasterID'] = this.cityMasterCityMasterID;
    data['cityMaster.stateMasterID'] = this.cityMasterStateMasterID;
    data['cityMaster.stateMaster.stateName'] = this.cityMasterStateMasterStateName;
    data['cityMaster.stateMaster.stateMasterID'] = this.cityMasterStateMasterStateMasterID;
    data['cityMaster.stateMaster.countryMasterID'] = this.cityMasterStateMasterCountryMasterID;
    data['cityMaster.stateMaster.countryMaster.countryName'] = this.cityMasterStateMasterCountryMasterCountryName;
    data['cityMaster.stateMaster.countryMaster.countryMasterID'] =
        this.cityMasterStateMasterCountryMasterCountryMasterID;
    return data;
  }
}
