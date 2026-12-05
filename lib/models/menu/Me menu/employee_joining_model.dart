class EmployeeJoiningModel {
  int? status;
  Data? data;

  EmployeeJoiningModel({this.status, this.data});

  EmployeeJoiningModel.fromJson(Map<String, dynamic> json) {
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
  int? employeeJoiningDetailId;
  int? userMasterID;
  String? employeeCode;
  String? accountMasterId;
  String? dob;
  String? joiningDate;
  String? leavingDate;
  String? adharCard;
  String? esicNumber;
  String? pfNumber;
  String? uanNumber;
  String? pancard;
  int? bankMasterID;
  String? bankIFSC;
  String? bankAccountNo;
  String? retirementAge;
  String? retirementDate;
  String? biometricCode;
  String? biometricSerialNo;
  String? salaryCalculationAct;
  String? employment;
  int? overtime;
  int? status;
  UserMaster? userMaster;
  BankMaster? bankMaster;

  Data(
      {this.employeeJoiningDetailId,
      this.userMasterID,
      this.employeeCode,
      this.accountMasterId,
      this.dob,
      this.joiningDate,
      this.leavingDate,
      this.adharCard,
      this.esicNumber,
      this.pfNumber,
      this.uanNumber,
      this.pancard,
      this.bankMasterID,
      this.bankIFSC,
      this.bankAccountNo,
      this.retirementAge,
      this.retirementDate,
      this.biometricCode,
      this.biometricSerialNo,
      this.salaryCalculationAct,
      this.employment,
      this.overtime,
      this.status,
      this.userMaster,
      this.bankMaster});

  Data.fromJson(Map<String, dynamic> json) {
    employeeJoiningDetailId = json['employeeJoiningDetailId'];
    userMasterID = json['userMasterID'];
    employeeCode = json['employeeCode'];
    accountMasterId = json['AccountMasterId'];
    dob = json['dob'] == null ? '' : json['dob'];
    joiningDate = json['joiningDate'];
    leavingDate = json['leavingDate'];
    adharCard = json['adharCard'];
    esicNumber = json['esicNumber'];
    pfNumber = json['pfNumber'];
    uanNumber = json['uanNumber'];
    pancard = json['pancard'];
    bankMasterID = json['bankMasterID'];
    bankIFSC = json['bankIFSC'];
    bankAccountNo = json['bankAccountNo'];
    retirementAge = json['retirementAge'];
    retirementDate = json['retirementDate'];
    biometricCode = json['biometricCode'];
    biometricSerialNo = json['biometricSerialNo'];
    salaryCalculationAct = json['salaryCalculationAct'];
    employment = json['employment'];
    overtime = json['overtime'];
    status = json['status'];
    userMaster = json['userMaster'] != null ? new UserMaster.fromJson(json['userMaster']) : null;
    bankMaster = json['bankMaster'] != null ? new BankMaster.fromJson(json['bankMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['employeeJoiningDetailId'] = this.employeeJoiningDetailId;
    data['userMasterID'] = this.userMasterID;
    data['employeeCode'] = this.employeeCode;
    data['AccountMasterId'] = this.accountMasterId;
    data['dob'] = this.dob;
    data['joiningDate'] = this.joiningDate;
    data['leavingDate'] = this.leavingDate;
    data['adharCard'] = this.adharCard;
    data['esicNumber'] = this.esicNumber;
    data['pfNumber'] = this.pfNumber;
    data['uanNumber'] = this.uanNumber;
    data['pancard'] = this.pancard;
    data['bankMasterID'] = this.bankMasterID;
    data['bankIFSC'] = this.bankIFSC;
    data['bankAccountNo'] = this.bankAccountNo;
    data['retirementAge'] = this.retirementAge;
    data['retirementDate'] = this.retirementDate;
    data['biometricCode'] = this.biometricCode;
    data['biometricSerialNo'] = this.biometricSerialNo;
    data['salaryCalculationAct'] = this.salaryCalculationAct;
    data['employment'] = this.employment;
    data['overtime'] = this.overtime;
    data['status'] = this.status;
    if (this.userMaster != null) {
      data['userMaster'] = this.userMaster!.toJson();
    }
    if (this.bankMaster != null) {
      data['bankMaster'] = this.bankMaster!.toJson();
    }
    return data;
  }

  void clear() {}

  void forEach(Null Function(dynamic element) param0) {}

  void add(element) {}
}

class UserMaster {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  String? companyMasterId;
  int? status;
  CompanyMaster? companyMaster;

  UserMaster(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.userNumber,
      this.photo,
      this.companyMasterId,
      this.status,
      this.companyMaster});

  UserMaster.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
    companyMaster =
        json['companyMaster'] != null ? new CompanyMaster.fromJson(json['companyMaster']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    data['photo'] = this.photo;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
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
  int? cityMasterID;
  int? companyTypeid;
  // CityMaster? cityMaster;
  // CompanyType? companyType;

  CompanyMaster({
    this.companyMasterID,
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
    this.cityMasterID,
    this.companyTypeid,
    // this.cityMaster,
    // this.companyType,
  });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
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
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
    // cityMaster = json['cityMaster'] != null
    //     ? new CityMaster.fromJson(json['cityMaster'])
    //     : null;
    // companyType = json['companyType'] != null
    //     ? new CompanyType.fromJson(json['companyType'])
    //     : null;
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
    data['cityMasterID'] = this.cityMasterID;
    data['companyTypeid'] = this.companyTypeid;
    // if (this.cityMaster != null) {
    //   data['cityMaster'] = this.cityMaster!.toJson();
    // }
    // if (this.companyType != null) {
    //   data['companyType'] = this.companyType!.toJson();
    // }
    return data;
  }
}

// class CityMaster {
//   int? cityMasterID;
//   String? cityName;
//   int? status;
//   String? createBy;
//   dynamic updateBy;
//   String? createByIp;
//   dynamic updateByIp;
//   String? createdAt;
//   String? updatedAt;
//   int? stateMasterID;
//   StateMaster? stateMaster;

//   CityMaster(
//       {this.cityMasterID,
//       this.cityName,
//       this.status,
//       this.createBy,
//       this.updateBy,
//       this.createByIp,
//       this.updateByIp,
//       this.createdAt,
//       this.updatedAt,
//       this.stateMasterID,
//       this.stateMaster});

//   CityMaster.fromJson(Map<String, dynamic> json) {
//     cityMasterID = json['cityMasterID'];
//     cityName = json['cityName'];
//     status = json['status'];
//     createBy = json['createBy'];
//     updateBy = json['updateBy'];
//     createByIp = json['createByIp'];
//     updateByIp = json['updateByIp'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     stateMasterID = json['stateMasterID'];
//     stateMaster = json['stateMaster'] != null
//         ? new StateMaster.fromJson(json['stateMaster'])
//         : null;
//   }
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['cityMasterID'] = this.cityMasterID;
//     data['cityName'] = this.cityName;
//     data['status'] = this.status;
//     data['createBy'] = this.createBy;
//     data['updateBy'] = this.updateBy;
//     data['createByIp'] = this.createByIp;
//     data['updateByIp'] = this.updateByIp;
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     data['stateMasterID'] = this.stateMasterID;
//     if (this.stateMaster != null) {
//       data['stateMaster'] = this.stateMaster!.toJson();
//     }
//     return data;
//   }
// }

// class StateMaster {
//   int? stateMasterID;
//   String? stateName;
//   String? stateCode;
//   int? status;
//   String? createBy;
//   dynamic updateBy;
//   String? createByIp;
//   dynamic updateByIp;
//   String? createdAt;
//   String? updatedAt;
//   int? countryMasterID;
//   CountryMaster? countryMaster;

//   StateMaster(
//       {this.stateMasterID,
//       this.stateName,
//       this.stateCode,
//       this.status,
//       this.createBy,
//       this.updateBy,
//       this.createByIp,
//       this.updateByIp,
//       this.createdAt,
//       this.updatedAt,
//       this.countryMasterID,
//       this.countryMaster});

//   StateMaster.fromJson(Map<String, dynamic> json) {
//     stateMasterID = json['stateMasterID'];
//     stateName = json['stateName'];
//     stateCode = json['stateCode'];
//     status = json['status'];
//     createBy = json['createBy'];
//     updateBy = json['updateBy'];
//     createByIp = json['createByIp'];
//     updateByIp = json['updateByIp'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//     countryMasterID = json['countryMasterID'];
//     countryMaster = json['countryMaster'] != null
//         ? new CountryMaster.fromJson(json['countryMaster'])
//         : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['stateMasterID'] = this.stateMasterID;
//     data['stateName'] = this.stateName;
//     data['stateCode'] = this.stateCode;
//     data['status'] = this.status;
//     data['createBy'] = this.createBy;
//     data['updateBy'] = this.updateBy;
//     data['createByIp'] = this.createByIp;
//     data['updateByIp'] = this.updateByIp;
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     data['countryMasterID'] = this.countryMasterID;
//     if (this.countryMaster != null) {
//       data['countryMaster'] = this.countryMaster!.toJson();
//     }
//     return data;
//   }
// }

// class CountryMaster {
//   String? c;
//   int? s;
//   String? u;
//   CountryMaster({this.c, this.s, this.u});
//   CountryMaster.fromJson(Map<String, dynamic> json) {
//     c = json['c'];
//     s = json['s'];
//     u = json['u'];
//   }
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['c'] = this.c;
//     data['s'] = this.s;
//     data['u'] = this.u;
//     return data;
//   }
// }

// class CompanyType {
//   int? companyTypeID;
//   String? companyTypename;
//   String? status;
//   String? createBy;
//   dynamic updateBy;
//   dynamic createByIp;
//   dynamic updateByIp;
//   String? createdAt;
//   String? updatedAt;
//   CompanyType(
//       {this.companyTypeID,
//       this.companyTypename,
//       this.status,
//       this.createBy,
//       this.updateBy,
//       this.createByIp,
//       this.updateByIp,
//       this.createdAt,
//       this.updatedAt});
//   CompanyType.fromJson(Map<String, dynamic> json) {
//     companyTypeID = json['companyTypeID'];
//     companyTypename = json['companyTypename'];
//     status = json['status'];
//     createBy = json['createBy'];
//     updateBy = json['updateBy'];
//     createByIp = json['createByIp'];
//     updateByIp = json['updateByIp'];
//     createdAt = json['createdAt'];
//     updatedAt = json['updatedAt'];
//   }
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['companyTypeID'] = this.companyTypeID;
//     data['companyTypename'] = this.companyTypename;
//     data['status'] = this.status;
//     data['createBy'] = this.createBy;
//     data['updateBy'] = this.updateBy;
//     data['createByIp'] = this.createByIp;
//     data['updateByIp'] = this.updateByIp;
//     data['createdAt'] = this.createdAt;
//     data['updatedAt'] = this.updatedAt;
//     return data;
//   }
// }

class BankMaster {
  int? bankMasterID;
  String? bankName;
  int? status;

  BankMaster({
    this.bankMasterID,
    this.bankName,
    this.status,
  });

  BankMaster.fromJson(Map<String, dynamic> json) {
    bankMasterID = json['bankMasterID'];
    bankName = json['bankName'];
    status = json['status'];
    ;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bankMasterID'] = this.bankMasterID;
    data['bankName'] = this.bankName;
    data['status'] = this.status;
    return data;
  }
}
