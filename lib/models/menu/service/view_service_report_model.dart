class ViewServiceReportModel {
  int? status;
  String? messages;
  Data? data;

  ViewServiceReportModel({this.status, this.messages, this.data});

  ViewServiceReportModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    messages = json['messages'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['messages'] = this.messages;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? reportDataId;
  String? reportFormId;
  String? customerComplainId;
  String? customerMasterId;
  String? productMasterId;
  String? customerMachineId;
  int? companyMasterId;
  int? empId;
  int? branchId;
  String? amcId;
  String? ttNo;
  String? installationDate;
  String? ownerDOB;
  String? trainingPeriodFromDate;
  String? trainingPeriodToDate;
  String? customerSignature;
  String? engineerSignature;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  String? createdAt;
  String? updatedAt;
  List<InstallationFormCustomizeValues>? installationFormCustomizeValues;
  ReportForm? reportForm;
  CustomerMaster? customerMaster;
  ProductMaster? productMaster;
  CustomerMachine? customerMachine;
  Amc? amc;

  Data(
      {this.reportDataId,
        this.reportFormId,
        this.customerComplainId,
        this.customerMasterId,
        this.productMasterId,
        this.customerMachineId,
        this.companyMasterId,
        this.empId,
        this.branchId,
        this.amcId,
        this.ttNo,
        this.installationDate,
        this.ownerDOB,
        this.trainingPeriodFromDate,
        this.trainingPeriodToDate,
        this.customerSignature,
        this.engineerSignature,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt,
        this.installationFormCustomizeValues,
        this.reportForm,
        this.customerMaster,
        this.productMaster,
        this.customerMachine,
        this.amc});

  Data.fromJson(Map<String, dynamic> json) {
    reportDataId = json['reportDataId'];
    reportFormId = json['reportFormId'];
    customerComplainId = json['customerComplainId'];
    customerMasterId = json['customerMasterId'];
    productMasterId = json['productMasterId'];
    customerMachineId = json['customerMachineId'];
    companyMasterId = json['companyMasterId'];
    empId = json['empId'];
    branchId = json['branchId'];
    amcId = json['amcId'];
    ttNo = json['ttNo'];
    installationDate = json['installationDate'];
    ownerDOB = json['ownerDOB'];
    trainingPeriodFromDate = json['trainingPeriodFromDate'];
    trainingPeriodToDate = json['trainingPeriodToDate'];
    customerSignature = json['customerSignature'];
    engineerSignature = json['engineerSignature'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    if (json['installationFormCustomizeValues'] != null) {
      installationFormCustomizeValues = <InstallationFormCustomizeValues>[];
      json['installationFormCustomizeValues'].forEach((v) {
        installationFormCustomizeValues!
            .add(new InstallationFormCustomizeValues.fromJson(v));
      });
    }
    reportForm = json['reportForm'] != null
        ? new ReportForm.fromJson(json['reportForm'])
        : null;
    customerMaster = json['customerMaster'] != null
        ? new CustomerMaster.fromJson(json['customerMaster'])
        : null;
    productMaster = json['productMaster'] != null
        ? new ProductMaster.fromJson(json['productMaster'])
        : null;
    customerMachine = json['customerMachine'] != null
        ? new CustomerMachine.fromJson(json['customerMachine'])
        : null;
    amc = json['amc'] != null ? new Amc.fromJson(json['amc']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reportDataId'] = this.reportDataId;
    data['reportFormId'] = this.reportFormId;
    data['customerComplainId'] = this.customerComplainId;
    data['customerMasterId'] = this.customerMasterId;
    data['productMasterId'] = this.productMasterId;
    data['customerMachineId'] = this.customerMachineId;
    data['companyMasterId'] = this.companyMasterId;
    data['empId'] = this.empId;
    data['branchId'] = this.branchId;
    data['amcId'] = this.amcId;
    data['ttNo'] = this.ttNo;
    data['installationDate'] = this.installationDate;
    data['ownerDOB'] = this.ownerDOB;
    data['trainingPeriodFromDate'] = this.trainingPeriodFromDate;
    data['trainingPeriodToDate'] = this.trainingPeriodToDate;
    data['customerSignature'] = this.customerSignature;
    data['engineerSignature'] = this.engineerSignature;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.installationFormCustomizeValues != null) {
      data['installationFormCustomizeValues'] =
          this.installationFormCustomizeValues!.map((v) => v.toJson()).toList();
    }
    if (this.reportForm != null) {
      data['reportForm'] = this.reportForm!.toJson();
    }
    if (this.customerMaster != null) {
      data['customerMaster'] = this.customerMaster!.toJson();
    }
    if (this.productMaster != null) {
      data['productMaster'] = this.productMaster!.toJson();
    }
    if (this.customerMachine != null) {
      data['customerMachine'] = this.customerMachine!.toJson();
    }
    if (this.amc != null) {
      data['amc'] = this.amc!.toJson();
    }
    return data;
  }
}

class InstallationFormCustomizeValues {
  int? installationFormValueID;
  int? customizeInstallationId;
  String? reportDataId;
  String? value;
  CustomizeInstallationForm? customizeInstallationForm;

  InstallationFormCustomizeValues(
      {this.installationFormValueID,
        this.customizeInstallationId,
        this.reportDataId,
        this.value,
        this.customizeInstallationForm});

  InstallationFormCustomizeValues.fromJson(Map<String, dynamic> json) {
    installationFormValueID = json['installationFormValueID'];
    customizeInstallationId = json['customizeInstallationId'];
    reportDataId = json['reportDataId'];
    value = json['value'];
    customizeInstallationForm = json['customizeInstallationForm'] != null
        ? new CustomizeInstallationForm.fromJson(
        json['customizeInstallationForm'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['installationFormValueID'] = this.installationFormValueID;
    data['customizeInstallationId'] = this.customizeInstallationId;
    data['reportDataId'] = this.reportDataId;
    data['value'] = this.value;
    if (this.customizeInstallationForm != null) {
      data['customizeInstallationForm'] =
          this.customizeInstallationForm!.toJson();
    }
    return data;
  }
}

class CustomizeInstallationForm {
  int? custo;
  String? categ;
  String? field;
  String? input;
  List<String>? value;
  bool? isReq;
  int? statu;
  String? creat;
  String? updat;

  CustomizeInstallationForm(
      {this.custo,
        this.categ,
        this.field,
        this.input,
        this.value,
        this.isReq,
        this.statu,
        this.creat,
        this.updat});

  CustomizeInstallationForm.fromJson(Map<String, dynamic> json) {
    custo = json['custo'];
    categ = json['categ'];
    field = json['field'];
    input = json['input'];
    value = json['value']?.cast<String>();
    isReq = json['isReq'];
    statu = json['statu'];
    creat = json['creat'];
    updat = json['updat'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['custo'] = this.custo;
    data['categ'] = this.categ;
    data['field'] = this.field;
    data['input'] = this.input;
    data['value'] = this.value;
    data['isReq'] = this.isReq;
    data['statu'] = this.statu;
    data['creat'] = this.creat;
    data['updat'] = this.updat;
    return data;
  }
}

class ReportForm {
  String? reportFormId;
  String? formName;
  int? companyMasterId;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  String? createdAt;
  String? updatedAt;

  ReportForm(
      {this.reportFormId,
        this.formName,
        this.companyMasterId,
        this.status,
        this.createdBy,
        this.updatedBy,
        this.deletedBy,
        this.createdAt,
        this.updatedAt});

  ReportForm.fromJson(Map<String, dynamic> json) {
    reportFormId = json['reportFormId'];
    formName = json['formName'];
    companyMasterId = json['companyMasterId'];
    status = json['status'];
    createdBy = json['createdBy'];
    updatedBy = json['updatedBy'];
    deletedBy = json['deletedBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['reportFormId'] = this.reportFormId;
    data['formName'] = this.formName;
    data['companyMasterId'] = this.companyMasterId;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['updatedBy'] = this.updatedBy;
    data['deletedBy'] = this.deletedBy;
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
  int? cityId;
  int? stateId;
  int? countryId;
  String? pinCode;
  String? phone1;
  String? phone2;
  String? email;
  String? whatsAppNumber;
  String? gSTNo;
  int? companyMasterId;
  String? customerLoginId;
  String? password;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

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

class ProductMaster {
  String? productMasterId;
  String? productName;
  String? categoryId;
  String? subCategoryId;
  int? companyMasterId;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  ProductMaster(
      {this.productMasterId,
        this.productName,
        this.categoryId,
        this.subCategoryId,
        this.companyMasterId,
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

class CustomerMachine {
  String? customerMachineId;
  String? productMasterId;
  int? companyMasterId;
  String? customerMasterId;
  String? serialNo;
  int? quantity;
  String? uOM;
  int? rate;
  String? manufacturingDate;
  String? expiryDate;
  int? status;
  int? createdBy;
  int? updatedBy;
  int? deletedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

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
        this.deletedAt});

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
    return data;
  }
}

class Amc {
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
  int? discountInPr;
  int? discountInAmount;
  int? tax;
  int? productTotal;
  int? totalAmount;
  String? paymentStatus;
  String? transactionId;
  String? chequeNumber;
  String? amcOfferId;
  int? status;
  String? createdAt;
  String? updatedAt;
  AmcMaster? amcMaster;

  Amc(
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
        this.discountInPr,
        this.discountInAmount,
        this.tax,
        this.productTotal,
        this.totalAmount,
        this.paymentStatus,
        this.transactionId,
        this.chequeNumber,
        this.amcOfferId,
        this.status,
        this.createdAt,
        this.updatedAt,
        this.amcMaster});

  Amc.fromJson(Map<String, dynamic> json) {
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
    discountInPr = json['discountInPr'];
    discountInAmount = json['discountInAmount'];
    tax = json['tax'];
    productTotal = json['productTotal'];
    totalAmount = json['totalAmount'];
    paymentStatus = json['paymentStatus'];
    transactionId = json['transactionId'];
    chequeNumber = json['chequeNumber'];
    amcOfferId = json['amcOfferId'];
    status = json['status'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
    amcMaster = json['amcMaster'] != null
        ? new AmcMaster.fromJson(json['amcMaster'])
        : null;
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
    data['discountInPr'] = this.discountInPr;
    data['discountInAmount'] = this.discountInAmount;
    data['tax'] = this.tax;
    data['productTotal'] = this.productTotal;
    data['totalAmount'] = this.totalAmount;
    data['paymentStatus'] = this.paymentStatus;
    data['transactionId'] = this.transactionId;
    data['chequeNumber'] = this.chequeNumber;
    data['amcOfferId'] = this.amcOfferId;
    data['status'] = this.status;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    if (this.amcMaster != null) {
      data['amcMaster'] = this.amcMaster!.toJson();
    }
    return data;
  }
}

class AmcMaster {
  String? amcMasterId;
  int? companyMasterId;
  String? productMasterId;
  String? categoryId;
  String? amcName;
  int? price;
  int? duration;
  int? status;
  int? createdBy;
  String? createdAt;
  String? updatedAt;

  AmcMaster(
      {this.amcMasterId,
        this.companyMasterId,
        this.productMasterId,
        this.categoryId,
        this.amcName,
        this.price,
        this.duration,
        this.status,
        this.createdBy,
        this.createdAt,
        this.updatedAt});

  AmcMaster.fromJson(Map<String, dynamic> json) {
    amcMasterId = json['amcMasterId'];
    companyMasterId = json['companyMasterId'];
    productMasterId = json['productMasterId'];
    categoryId = json['categoryId'];
    amcName = json['amcName'];
    price = json['price'];
    duration = json['duration'];
    status = json['status'];
    createdBy = json['createdBy'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['amcMasterId'] = this.amcMasterId;
    data['companyMasterId'] = this.companyMasterId;
    data['productMasterId'] = this.productMasterId;
    data['categoryId'] = this.categoryId;
    data['amcName'] = this.amcName;
    data['price'] = this.price;
    data['duration'] = this.duration;
    data['status'] = this.status;
    data['createdBy'] = this.createdBy;
    data['createdAt'] = this.createdAt;
    data['updatedAt'] = this.updatedAt;
    return data;
  }
}
