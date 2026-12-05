class CustomerComplainModel {
  int? status;
  String? message;
  Data? data;

  CustomerComplainModel({this.status, this.message, this.data});

  CustomerComplainModel.fromJson(Map<String, dynamic> json) {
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
  List<Rows>? rows;
  int? count;

  Data({this.rows, this.count});

  Data.fromJson(Map<String, dynamic> json) {
    if (json['rows'] != null) {
      rows = <Rows>[];
      json['rows'].forEach((v) {
        rows!.add(new Rows.fromJson(v));
      });
    }
    count = json['count'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.rows != null) {
      data['rows'] = this.rows!.map((v) => v.toJson()).toList();
    }
    data['count'] = this.count;
    return data;
  }
}

class Rows {
  String? customerComplainId;
  dynamic companyMasterId;
  String? complainTypeId;
  String? complainNo;
  String? complainDate;
  List<String>? fileName;
  dynamic status;
  String? complainSource;
  String? remark;
  dynamic createdBy;
  String? createdAt;
  String? updatedAt;
  String? customerMasterId;
  String? customerMachineId;
  String? complainStatus;
  List<String>? fileNameWithUrl;
  ComplainType? complainType;
  Created? created;
  CompanyMaster? companyMaster;
  CustomerMachine? customerMachine;
  ProductMaster? productMaster;
  CustomerMaster? customerMaster;
  ComplainMasters? complainMasters;

  Rows(
      {this.customerComplainId,
      this.companyMasterId,
      this.complainTypeId,
      this.complainNo,
      this.complainDate,
      this.fileName,
      this.status,
      this.complainSource,
      this.remark,
      this.createdBy,
      this.createdAt,
      this.updatedAt,
      this.customerMasterId,
      this.customerMachineId,
      this.complainStatus,
      this.fileNameWithUrl,
      this.complainType,
      this.created,
      this.companyMaster,
      this.customerMachine,
      this.productMaster,
      this.customerMaster,
      this.complainMasters});

  Rows.fromJson(Map<String, dynamic> json) {
    customerComplainId = json['customerComplainId'];
    companyMasterId = json['companyMasterId'];
    complainTypeId = json['complainTypeId'];
    complainNo = json['complainNo'];
    complainDate = json['complainDate'];
    fileName = json['FileName']?.cast<String>();
    status = json['status'];
    complainSource = json['complainSource'];
    remark = json['remark'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    customerMasterId = json['customerMasterId'];
    customerMachineId = json['customerMachineId'];
    complainStatus = json['complainStatus'];
    fileNameWithUrl = json['FileNameWithUrl']?.cast<String>();
    complainType = json['complainType'] != null
        ? new ComplainType.fromJson(json['complainType'])
        : null;
    created =
        json['created'] != null ? new Created.fromJson(json['created']) : null;
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    customerMachine = json['customerMachine'] != null
        ? new CustomerMachine.fromJson(json['customerMachine'])
        : null;
    productMaster = json['productMaster'] != null
        ? new ProductMaster.fromJson(json['productMaster'])
        : null;
    customerMaster = json['customerMaster'] != null
        ? new CustomerMaster.fromJson(json['customerMaster'])
        : null;
    complainMasters = json['complainMasters'] != null
        ? new ComplainMasters.fromJson(json['complainMasters'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerComplainId'] = this.customerComplainId;
    data['companyMasterId'] = this.companyMasterId;
    data['complainTypeId'] = this.complainTypeId;
    data['complainNo'] = this.complainNo;
    data['complainDate'] = this.complainDate;
    data['FileName'] = this.fileName;
    data['status'] = this.status;
    data['complainSource'] = this.complainSource;
    data['remark'] = this.remark;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['customerMasterId'] = this.customerMasterId;
    data['customerMachineId'] = this.customerMachineId;
    data['complainStatus'] = this.complainStatus;
    data['FileNameWithUrl'] = this.fileNameWithUrl;
    if (this.complainType != null) {
      data['complainType'] = this.complainType!.toJson();
    }
    if (this.created != null) {
      data['created'] = this.created!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.customerMachine != null) {
      data['customerMachine'] = this.customerMachine!.toJson();
    }
    if (this.productMaster != null) {
      data['productMaster'] = this.productMaster!.toJson();
    }
    if (this.customerMaster != null) {
      data['customerMaster'] = this.customerMaster!.toJson();
    }
    if (this.complainMasters != null) {
      data['complainMasters'] = this.complainMasters!.toJson();
    }
    return data;
  }
}

class ComplainType {
  String? complainTypeId;
  String? categoryId;
  String? complainType;
  dynamic status;
  dynamic updatedBy;
  String? createdAt;
  String? updatedAt;
  dynamic companyMasterId;

  ComplainType(
      {this.complainTypeId,
      this.categoryId,
      this.complainType,
      this.status,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterId});

  ComplainType.fromJson(Map<String, dynamic> json) {
    complainTypeId = json['complainTypeId'];
    categoryId = json['categoryId'];
    complainType = json['complainType'];
    status = json['status'];
    updatedBy = json['updatedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainTypeId'] = this.complainTypeId;
    data['categoryId'] = this.categoryId;
    data['complainType'] = this.complainType;
    data['status'] = this.status;
    data['updatedBy'] = this.updatedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterId'] = this.companyMasterId;
    return data;
  }
}

class Created {
  dynamic userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;
  String? photo;
  dynamic companyMasterId;
  String? gender;
  String? dob;
  String? maratialStatus;
  String? physicalDisability;
  dynamic admin;
  String? email;
  String? firebaseToken;
  String? uniqueID;
  dynamic status;
  dynamic createBy;
  dynamic updateBy;
  String? createByIp;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  dynamic resetpassword;
  String? deviceType;
  String? otherContactNumber;

  Created(
      {this.userMasterID,
      this.firstName,
      this.middleName,
      this.lastName,
      this.displayName,
      this.userNumber,
      this.photo,
      this.companyMasterId,
      this.gender,
      this.dob,
      this.maratialStatus,
      this.physicalDisability,
      this.admin,
      this.email,
      this.firebaseToken,
      this.uniqueID,
      this.status,
      this.createBy,
      this.updateBy,
      this.createByIp,
      this.updateByIp,
      this.createdAt,
      this.updatedAt,
      this.resetpassword,
      this.deviceType,
      this.otherContactNumber});

  Created.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
    photo = json['photo'];
    companyMasterId = json['companyMasterId'];
    gender = json['gender'];
    dob = json['dob'];
    maratialStatus = json['maratialStatus'];
    physicalDisability = json['physicalDisability'];
    admin = json['admin'];
    email = json['email'];
    firebaseToken = json['firebaseToken'];
    uniqueID = json['uniqueID'];
    status = json['status'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    createByIp = json['createByIp'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    resetpassword = json['resetpassword'];
    deviceType = json['deviceType'];
    otherContactNumber = json['otherContactNumber'];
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
    data['gender'] = this.gender;
    data['dob'] = this.dob;
    data['maratialStatus'] = this.maratialStatus;
    data['physicalDisability'] = this.physicalDisability;
    data['admin'] = this.admin;
    data['email'] = this.email;
    data['firebaseToken'] = this.firebaseToken;
    data['uniqueID'] = this.uniqueID;
    data['status'] = this.status;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['createByIp'] = this.createByIp;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['resetpassword'] = this.resetpassword;
    data['deviceType'] = this.deviceType;
    data['otherContactNumber'] = this.otherContactNumber;
    return data;
  }
}

class CompanyMaster {
  dynamic companyMasterID;
  String? companyName;
  String? companyAddress;
  String? companyWebsite;
  String? companyEmail;
  String? companyLogo;
  String? cpName;
  String? cpMobileNo;
  String? cpEmail;
  dynamic parentCompanyMasterID;
  dynamic subCompanyRequired;
  dynamic status;
  String? panNumber;
  String? tanNumber;
  dynamic createBy;
  dynamic updateBy;
  String? updateByIp;
  String? createdAt;
  String? updatedAt;
  dynamic cityMasterID;
  dynamic companyTypeid;
  String? otp;
  String? companyDescription;
  String? employeeCodeType;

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
    this.panNumber,
    this.tanNumber,
    this.createBy,
    this.updateBy,
    this.updateByIp,
    this.createdAt,
    this.updatedAt,
    this.cityMasterID,
    this.companyTypeid,
    this.otp,
    this.companyDescription,
    this.employeeCodeType,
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
    panNumber = json['panNumber'];
    tanNumber = json['tanNumber'];
    createBy = json['createBy'];
    updateBy = json['updateBy'];
    updateByIp = json['updateByIp'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    cityMasterID = json['cityMasterID'];
    companyTypeid = json['companyTypeid'];
    otp = json['otp'];
    companyDescription = json['companyDescription'];
    employeeCodeType = json['employeeCodeType'];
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
    data['panNumber'] = this.panNumber;
    data['tanNumber'] = this.tanNumber;
    data['createBy'] = this.createBy;
    data['updateBy'] = this.updateBy;
    data['updateByIp'] = this.updateByIp;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['cityMasterID'] = this.cityMasterID;
    data['companyTypeid'] = this.companyTypeid;
    data['otp'] = this.otp;
    data['companyDescription'] = this.companyDescription;
    data['employeeCodeType'] = this.employeeCodeType;
    return data;
  }
}

class CustomerMachine {
  String? customerMachineId;
  String? productMasterId;
  dynamic companyMasterId;
  String? customerMasterId;
  String? serialNo;
  dynamic quantity;
  String? uOM;
  dynamic rate;
  String? manufacturingDate;
  dynamic status;
  dynamic createdBy;
  String? createdAt;
  String? updatedAt;

  CustomerMachine({
    this.customerMachineId,
    this.productMasterId,
    this.companyMasterId,
    this.customerMasterId,
    this.serialNo,
    this.quantity,
    this.uOM,
    this.rate,
    this.manufacturingDate,
    this.status,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  CustomerMachine.fromJson(Map<String, dynamic> json) {
    customerMachineId = json['customerMachineId'];
    productMasterId = json['productMasterId'];
    companyMasterId = json['companyMasterId'];
    customerMasterId = json['customerMasterId'];
    serialNo = json['serialNo'];
    quantity = json['quantity'];
    uOM = json['UOM'];
    rate = json['rate'];
    manufacturingDate = json['manufacturingDate'];
    status = json['status'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerMachineId'] = this.customerMachineId;
    data['productMasterId'] = this.productMasterId;
    data['companyMasterId'] = this.companyMasterId;
    data['customerMasterId'] = this.customerMasterId;
    data['serialNo'] = this.serialNo;
    data['quantity'] = this.quantity;
    data['UOM'] = this.uOM;
    data['rate'] = this.rate;
    data['manufacturingDate'] = this.manufacturingDate;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ProductMaster {
  String? productMasterId;
  String? productName;
  String? categoryId;
  dynamic companyMasterId;
  dynamic status;
  String? createdAt;
  String? updatedAt;

  ProductMaster({
    this.productMasterId,
    this.productName,
    this.categoryId,
    this.companyMasterId,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  ProductMaster.fromJson(Map<String, dynamic> json) {
    productMasterId = json['productMasterId'];
    productName = json['productName'];
    categoryId = json['categoryId'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productMasterId'] = this.productMasterId;
    data['productName'] = this.productName;
    data['categoryId'] = this.categoryId;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class CustomerMaster {
  String? customerMasterId;
  String? customerName;
  String? address1;
  String? address2;
  dynamic cityId;
  dynamic stateId;
  dynamic countryId;
  String? pinCode;
  String? phone1;
  String? phone2;
  String? email;
  String? whatsAppNumber;
  dynamic referenceTableMasterId;
  dynamic companyMasterId;
  String? customerLoginId;
  String? password;
  dynamic status;
  dynamic createdBy;
  String? createdAt;
  String? updatedAt;

  CustomerMaster({
    this.customerMasterId,
    this.customerName,
    this.address1,
    this.address2,
    this.cityId,
    this.stateId,
    this.countryId,
    this.pinCode,
    this.phone1,
    this.phone2,
    this.email,
    this.whatsAppNumber,
    this.referenceTableMasterId,
    this.companyMasterId,
    this.customerLoginId,
    this.password,
    this.status,
    this.createdBy,
    this.createdAt,
    this.updatedAt,
  });

  CustomerMaster.fromJson(Map<String, dynamic> json) {
    customerMasterId = json['customerMasterId'];
    customerName = json['customerName'];
    address1 = json['address1'];
    address2 = json['address2'];
    cityId = json['cityId'];
    stateId = json['stateId'];
    countryId = json['countryId'];
    pinCode = json['pinCode'];
    phone1 = json['phone1'];
    phone2 = json['phone2'];
    email = json['email'];
    whatsAppNumber = json['whatsAppNumber'];
    referenceTableMasterId = json['referenceTableMasterId'];
    companyMasterId = json['companyMasterId'];
    customerLoginId = json['customerLoginId'];
    password = json['password'];
    status = json['status'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['customerMasterId'] = this.customerMasterId;
    data['customerName'] = this.customerName;
    data['address1'] = this.address1;
    data['address2'] = this.address2;
    data['cityId'] = this.cityId;
    data['stateId'] = this.stateId;
    data['countryId'] = this.countryId;
    data['pinCode'] = this.pinCode;
    data['phone1'] = this.phone1;
    data['phone2'] = this.phone2;
    data['email'] = this.email;
    data['whatsAppNumber'] = this.whatsAppNumber;
    data['referenceTableMasterId'] = this.referenceTableMasterId;
    data['companyMasterId'] = this.companyMasterId;
    data['customerLoginId'] = this.customerLoginId;
    data['password'] = this.password;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}

class ComplainMasters {
  String? complainMasterId;
  String? customerComplainId;
  dynamic priority;
  String? scheduleVisit;
  String? compRemark;
  String? expectedResolveDate;
  bool? billingRequired;
  String? amcId;
  dynamic status;
  dynamic createdBy;
  String? createdAt;
  String? updatedAt;
  dynamic companyMasterId;
  dynamic assignId;
  String? complainVisitId;

  ComplainMasters(
      {this.complainMasterId,
      this.customerComplainId,
      this.priority,
      this.scheduleVisit,
      this.compRemark,
      this.expectedResolveDate,
      this.billingRequired,
      this.amcId,
      this.status,
      this.createdBy,
      this.createdAt,
      this.updatedAt,
      this.companyMasterId,
      this.assignId,
      this.complainVisitId});

  ComplainMasters.fromJson(Map<String, dynamic> json) {
    complainMasterId = json['complainMasterId'];
    customerComplainId = json['customerComplainId'];
    priority = json['priority'];
    scheduleVisit = json['scheduleVisit'];
    compRemark = json['compRemark'];
    expectedResolveDate = json['expectedResolveDate'];
    billingRequired = json['billingRequired'];
    amcId = json['amcId'];
    status = json['status'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
    assignId = json['assignId'];
    complainVisitId = json['complainVisitId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainMasterId'] = this.complainMasterId;
    data['customerComplainId'] = this.customerComplainId;
    data['priority'] = this.priority;
    data['scheduleVisit'] = this.scheduleVisit;
    data['compRemark'] = this.compRemark;
    data['expectedResolveDate'] = this.expectedResolveDate;
    data['billingRequired'] = this.billingRequired;
    data['amcId'] = this.amcId;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterId'] = this.companyMasterId;
    data['assignId'] = this.assignId;
    data['complainVisitId'] = this.complainVisitId;
    return data;
  }
}
