class AmcsModel {
  int? status;
  String? message;
  Data? data;

  AmcsModel({this.status, this.message, this.data});

  AmcsModel.fromJson(Map<String, dynamic> json) {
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
  String? amcId;
  int? companyMasterId;
  String? customerMasterId;
  String? amcMasterId;
  String? amcNumber;
  String? customerMachineId;
  String? transactionMode;
  String? fromPeriodDate;
  String? toPeriodDate;
  String? description;
  int? qty;
  String? unit;
  int? rate;
  double? tax;
  int? status;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  double? discountInPr;
  int? discountInAmount;
  int? productTotal;
  double? totalAmount;
  String? paymentStatus;
  String? transactionId;

  CompanyMaster? companyMaster;
  AmcMaster? amcMaster;
  CustomerMaster? customerMaster;
  CustomerMachine? customerMachine;
  Created? created;
  Updated? updated;

  Rows(
      {this.amcId,
        this.companyMasterId,
        this.customerMasterId,
        this.amcMasterId,
        this.amcNumber,
        this.customerMachineId,
        this.transactionMode,
        this.fromPeriodDate,
        this.toPeriodDate,
        this.description,
        this.qty,
        this.unit,
        this.rate,
        this.tax,
        this.status,
        this.createdBy,
        this.updatedBy,

        this.createdAt,
        this.updatedAt,

        this.discountInPr,
        this.discountInAmount,
        this.productTotal,
        this.totalAmount,
        this.paymentStatus,
        this.transactionId,

        this.companyMaster,
        this.amcMaster,
        this.customerMaster,
        this.customerMachine,
        this.created,
        this.updated});

  Rows.fromJson(Map<String, dynamic> json) {
    amcId = json['amcId'];
    companyMasterId = json['companyMasterId'];
    customerMasterId = json['customerMasterId'];
    amcMasterId = json['amcMasterId'];
    amcNumber = json['amcNumber'];
    customerMachineId = json['customerMachineId'];
    transactionMode = json['transactionMode'];
    fromPeriodDate = json['fromPeriodDate'];
    toPeriodDate = json['toPeriodDate'];
    description = json['description'];
    qty = json['qty'];
    unit = json['unit'];
    rate = json['rate'];
    tax = json['tax'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];

    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];

    discountInPr = json['discountInPr'];
    discountInAmount = json['discountInAmount'];
    productTotal = json['productTotal'];
    totalAmount = json['totalAmount'];
    paymentStatus = json['paymentStatus'];
    transactionId = json['transactionId'];

    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
        : null;
    amcMaster = json['amcMaster'] != null
        ? new AmcMaster.fromJson(json['amcMaster'])
        : null;
    customerMaster = json['customerMaster'] != null
        ? new CustomerMaster.fromJson(json['customerMaster'])
        : null;
    customerMachine = json['customerMachine'] != null
        ? new CustomerMachine.fromJson(json['customerMachine'])
        : null;
    created =
    json['created'] != null ? new Created.fromJson(json['created']) : null;
    updated =
    json['updated'] != null ? new Updated.fromJson(json['updated']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amcId'] = this.amcId;
    data['companyMasterId'] = this.companyMasterId;
    data['customerMasterId'] = this.customerMasterId;
    data['amcMasterId'] = this.amcMasterId;
    data['amcNumber'] = this.amcNumber;
    data['customerMachineId'] = this.customerMachineId;
    data['transactionMode'] = this.transactionMode;
    data['fromPeriodDate'] = this.fromPeriodDate;
    data['toPeriodDate'] = this.toPeriodDate;
    data['description'] = this.description;
    data['qty'] = this.qty;
    data['unit'] = this.unit;
    data['rate'] = this.rate;
    data['tax'] = this.tax;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['discountInPr'] = this.discountInPr;
    data['discountInAmount'] = this.discountInAmount;
    data['productTotal'] = this.productTotal;
    data['totalAmount'] = this.totalAmount;
    data['paymentStatus'] = this.paymentStatus;
    data['transactionId'] = this.transactionId;
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    if (this.amcMaster != null) {
      data['amcMaster'] = this.amcMaster!.toJson();
    }
    if (this.customerMaster != null) {
      data['customerMaster'] = this.customerMaster!.toJson();
    }
    if (this.customerMachine != null) {
      data['customerMachine'] = this.customerMachine!.toJson();
    }
    if (this.created != null) {
      data['created'] = this.created!.toJson();
    }
    if (this.updated != null) {
      data['updated'] = this.updated!.toJson();
    }
    return data;
  }
}

class CompanyMaster {
  int? companyMasterID;
  String? companyName;

  CompanyMaster(
      {this.companyMasterID,
        this.companyName,
 });

  CompanyMaster.fromJson(Map<String, dynamic> json) {
    companyMasterID = json['companyMasterID'];
    companyName = json['companyName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['companyMasterID'] = this.companyMasterID;
    data['companyName'] = this.companyName;
    return data;
  }
}

class AmcMaster {
  String? amcMasterId;
  String? amcName;
  int? price;
  int? duration;
  int? status;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  int? companyMasterId;
  String? productMasterId;
  String? categoryId;

  AmcMaster(
      {this.amcMasterId,
        this.amcName,
        this.price,
        this.duration,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.createdAt,
        this.updatedAt,
        this.companyMasterId,
        this.productMasterId,
        this.categoryId});

  AmcMaster.fromJson(Map<String, dynamic> json) {
    amcMasterId = json['amcMasterId'];
    amcName = json['amcName'];
    price = json['price'];
    duration = json['duration'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    companyMasterId = json['companyMasterId'];
    productMasterId = json['productMasterId'];
    categoryId = json['categoryId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amcMasterId'] = this.amcMasterId;
    data['amcName'] = this.amcName;
    data['price'] = this.price;
    data['duration'] = this.duration;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['companyMasterId'] = this.companyMasterId;
    data['productMasterId'] = this.productMasterId;
    data['categoryId'] = this.categoryId;
    return data;
  }
}

class CustomerMaster {
  String? customerMasterId;
  String? customerName;
  String? address1;
  String? address2;
  int? cityId;
  int? stateId;
  int? countryId;
  String? pinCode;
  String? phone1;
  String? phone2;
  String? email;
  String? whatsAppNumber;
  int? referenceTableMasterId;
  int? companyMasterId;
  String? customerLoginId;
  String? password;
  int? status;
  int? createdBy;
  String? createdAt;
  String? updatedAt;

  CustomerMaster(
      {this.customerMasterId,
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

class CustomerMachine {
  String? customerMachineId;
  String? productMasterId;
  int? companyMasterId;
  String? customerMasterId;
  String? serialNo;
  int? quantity;
  String? uOM;
  double? rate;
  String? manufacturingDate;
  String? expiryDate;
  int? status;
  int? createdBy;

  CustomerMachine(
      {this.customerMachineId,
        this.productMasterId,
        this.companyMasterId,
        this.customerMasterId,
        this.serialNo,
        this.quantity,
        this.uOM,
        this.rate,
        this.manufacturingDate,
        this.expiryDate,
        this.status,
        this.createdBy,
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
    expiryDate = json['expiryDate'];
    status = json['status'];
    createdBy = json['createdBy'];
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
    data['expiryDate'] = this.expiryDate;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    return data;
  }
}

class Created {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;

  Created(
      {this.userMasterID,
        this.firstName,
        this.middleName,
        this.lastName,
        this.displayName,
        this.userNumber,
 });

  Created.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}

class Updated {
  int? userMasterID;
  String? firstName;
  String? middleName;
  String? lastName;
  String? displayName;
  String? userNumber;

  Updated(
      {this.userMasterID,
        this.firstName,
        this.middleName,
        this.lastName,
        this.displayName,
        this.userNumber,
 });

  Updated.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];
    firstName = json['firstName'];
    middleName = json['middleName'];
    lastName = json['lastName'];
    displayName = json['displayName'];
    userNumber = json['userNumber'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;
    data['firstName'] = this.firstName;
    data['middleName'] = this.middleName;
    data['lastName'] = this.lastName;
    data['displayName'] = this.displayName;
    data['userNumber'] = this.userNumber;
    return data;
  }
}
