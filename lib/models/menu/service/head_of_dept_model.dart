class HeadOfDeptModel {
  int? status;
  String? message;
  Data? data;

  HeadOfDeptModel({this.status, this.message, this.data});

  HeadOfDeptModel.fromJson(Map<String, dynamic> json) {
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
  int? companyMasterId;
  String? complainTypeId;
  String? complainNo;
  String? complainDate;
  List<String>? fileName;
  int? status;
  String? complainSource;
  String? remark;
  int? createdBy;
  String? createdAt;
  String? updatedAt;
  dynamic? deletedAt;
  String? customerMasterId;
  String? customerMachineId;
  String? complainStatus;
  List<String>? fileNameWithUrl;
  ComplainType? complainType;
  ComplainMaster? complainMaster;
  Created? created;
  dynamic? updated;
  CustomerMachine? customerMachine;
  ProductMaster? productMaster;
  CustomerMaster? customerMaster;
  CompanyMaster? companyMaster;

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
        this.deletedAt,
        this.customerMasterId,
        this.customerMachineId,
        this.complainStatus,
        this.fileNameWithUrl,
        this.complainType,
        this.complainMaster,
        this.created,
        this.updated,
        this.customerMachine,
        this.productMaster,
        this.customerMaster,
        this.companyMaster});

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
    deletedAt = json['deletedAt'];
    customerMasterId = json['customerMasterId'];
    customerMachineId = json['customerMachineId'];
    complainStatus = json['complainStatus'];
    fileNameWithUrl = json['FileNameWithUrl']?.cast<String>();
    complainType = json['complainType'] != null
        ? new ComplainType.fromJson(json['complainType'])
        : null;
    complainMaster = json['complainMaster'] != null
        ? new ComplainMaster.fromJson(json['complainMaster'])
        : null;
    created =
    json['created'] != null ? new Created.fromJson(json['created']) : null;
    updated = json['updated'];
    customerMachine = json['customerMachine'] != null
        ? new CustomerMachine.fromJson(json['customerMachine'])
        : null;
    productMaster = json['productMaster'] != null
        ? new ProductMaster.fromJson(json['productMaster'])
        : null;
    customerMaster = json['customerMaster'] != null
        ? new CustomerMaster.fromJson(json['customerMaster'])
        : null;
    companyMaster = json['companyMaster'] != null
        ? new CompanyMaster.fromJson(json['companyMaster'])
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
    data['deletedAt'] = this.deletedAt;
    data['customerMasterId'] = this.customerMasterId;
    data['customerMachineId'] = this.customerMachineId;
    data['complainStatus'] = this.complainStatus;
    data['FileNameWithUrl'] = this.fileNameWithUrl;
    if (this.complainType != null) {
      data['complainType'] = this.complainType!.toJson();
    }
    if (this.complainMaster != null) {
      data['complainMaster'] = this.complainMaster!.toJson();
    }
    if (this.created != null) {
      data['created'] = this.created!.toJson();
    }
    data['updated'] = this.updated;
    if (this.customerMachine != null) {
      data['customerMachine'] = this.customerMachine!.toJson();
    }
    if (this.productMaster != null) {
      data['productMaster'] = this.productMaster!.toJson();
    }
    if (this.customerMaster != null) {
      data['customerMaster'] = this.customerMaster!.toJson();
    }
    if (this.companyMaster != null) {
      data['companyMaster'] = this.companyMaster!.toJson();
    }
    return data;
  }
}

class ComplainType {
  String? complainTypeId;
  String? categoryId;
  String? complainType;
  int? status;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;
  int? companyMasterId;

  ComplainType(
      {this.complainTypeId,
        this.categoryId,
        this.complainType,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.companyMasterId});

  ComplainType.fromJson(Map<String, dynamic> json) {
    complainTypeId = json['complainTypeId'];
    categoryId = json['categoryId'];
    complainType = json['complainType'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    companyMasterId = json['companyMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['complainTypeId'] = this.complainTypeId;
    data['categoryId'] = this.categoryId;
    data['complainType'] = this.complainType;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['companyMasterId'] = this.companyMasterId;
    return data;
  }
}

class ComplainMaster {
  String? complainMasterId;
  String? customerComplainId;
  int? priority;
  String? scheduleVisit;
  String? compRemark;
  String? expectedResolveDate;
  String? detailDescription;
  bool? billingRequired;
  String? amcId;
  int? status;
  int? createdBy;
  int? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;
  dynamic? deletedAt;
  int? branchId;
  int? companyMasterId;
  int? assignId;
  String? complainVisitId;

  ComplainMaster(
      {this.complainMasterId,
        this.customerComplainId,
        this.priority,
        this.scheduleVisit,
        this.compRemark,
        this.expectedResolveDate,
        this.detailDescription,
        this.billingRequired,
        this.amcId,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.branchId,
        this.companyMasterId,
        this.assignId,
        this.complainVisitId});

  ComplainMaster.fromJson(Map<String, dynamic> json) {
    complainMasterId = json['complainMasterId'];
    customerComplainId = json['customerComplainId'];
    priority = json['priority'];
    scheduleVisit = json['scheduleVisit'];
    compRemark = json['compRemark'];
    expectedResolveDate = json['expectedResolveDate'];
    detailDescription = json['detailDescription'];
    billingRequired = json['billingRequired'];
    amcId = json['amcId'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    branchId = json['branchId'];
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
    data['detailDescription'] = this.detailDescription;
    data['billingRequired'] = this.billingRequired;
    data['amcId'] = this.amcId;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['branchId'] = this.branchId;
    data['companyMasterId'] = this.companyMasterId;
    data['assignId'] = this.assignId;
    data['complainVisitId'] = this.complainVisitId;
    return data;
  }
}

class Created {
  int? userMasterID;

  String? displayName;


  Created(
      {this.userMasterID,

        this.displayName,
      });

  Created.fromJson(Map<String, dynamic> json) {
    userMasterID = json['userMasterID'];

    displayName = json['displayName'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['userMasterID'] = this.userMasterID;

    data['displayName'] = this.displayName;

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
  dynamic rate;
  String? manufacturingDate;
  String? expiryDate;
  int? status;
  int? createdBy;
  dynamic? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;
  dynamic? deletedAt;
  dynamic? referenceId;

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
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.deletedAt,
        this.referenceId});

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
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
    referenceId = json['referenceId'];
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
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    data['referenceId'] = this.referenceId;
    return data;
  }
}

class ProductMaster {
  String? productMasterId;
  String? productName;
  String? categoryId;
  dynamic? subCategoryId;
  int? companyMasterId;
  dynamic? referenceId;
  int? status;
  dynamic? createdBy;
  dynamic? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;
  dynamic? deletedAt;

  ProductMaster(
      {this.productMasterId,
        this.productName,
        this.categoryId,
        this.subCategoryId,
        this.companyMasterId,
        this.referenceId,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  ProductMaster.fromJson(Map<String, dynamic> json) {
    productMasterId = json['productMasterId'];
    productName = json['productName'];
    categoryId = json['categoryId'];
    subCategoryId = json['subCategoryId'];
    companyMasterId = json['companyMasterId'];
    referenceId = json['referenceId'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['productMasterId'] = this.productMasterId;
    data['productName'] = this.productName;
    data['categoryId'] = this.categoryId;
    data['subCategoryId'] = this.subCategoryId;
    data['companyMasterId'] = this.companyMasterId;
    data['referenceId'] = this.referenceId;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
    return data;
  }
}

class CustomerMaster {
  String? customerMasterId;
  String? customerName;
  String? address1;
  String? address2;
  dynamic? cityId;
  dynamic? stateId;
  dynamic? countryId;
  String? pinCode;
  String? phone1;
  String? phone2;
  String? email;
  String? whatsAppNumber;
  String? gSTNo;
  int? referenceTableMasterId;
  int? companyMasterId;
  String? customerLoginId;
  String? password;
  int? status;
  int? createdBy;
  dynamic? updatedBy;
  dynamic? deletedBy;
  String? createdAt;
  String? updatedAt;
  dynamic? deletedAt;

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
        this.gSTNo,
        this.referenceTableMasterId,
        this.companyMasterId,
        this.customerLoginId,
        this.password,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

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
    gSTNo = json['GSTNo'];
    referenceTableMasterId = json['referenceTableMasterId'];
    companyMasterId = json['companyMasterId'];
    customerLoginId = json['customerLoginId'];
    password = json['password'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    deletedAt = json['deletedAt'];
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
    data['GSTNo'] = this.gSTNo;
    data['referenceTableMasterId'] = this.referenceTableMasterId;
    data['companyMasterId'] = this.companyMasterId;
    data['customerLoginId'] = this.customerLoginId;
    data['password'] = this.password;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    data['deletedAt'] = this.deletedAt;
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
