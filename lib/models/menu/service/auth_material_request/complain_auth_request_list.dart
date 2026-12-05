class AuthMaterialRequestModel {
  int? status;
  String? message;
  List<Data>? data;
  Head? head;

  AuthMaterialRequestModel({this.status, this.message, this.data, this.head});

  AuthMaterialRequestModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    head = json['head'] != null ? new Head.fromJson(json['head']) : null;
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['status'] = this.status;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    if (this.head != null) {
      data['head'] = this.head!.toJson();
    }
    return data;
  }
}

class Data {
  int? complainManagementIdPK;
  int? complainManagementId;
  int? categoryID;
  int? authorizationRequired;
  int? complainInwardIdPK;
  int? complainInwardId;
  int? companyId;
  int? branchId;
  int? categoryId;
  int? customerId;
  int? docNo;
  String? complainNo;
  String? docDate;
  String? itemCode;
  String? itemName;
  String? alternateItemName;
  String? productCode;
  int? quantity;
  String? serialNo;
  String? unit;
  int? unitQuantity;
  String? complainType;
  String? priority;
  String? complainSource;
  String? remark;
  String? detailDescription;
  bool? billingRequired;
  String? title;
  String? machineStatus;
  String? serviceCallType;
  int? referenceId;
  String? tableName;
  String? expectedScheduleDate;
  String? address;
  int? itemMasterId;

  Data(
      {this.complainManagementIdPK,
        this.complainManagementId,
        this.categoryID,
        this.authorizationRequired,
        this.complainInwardIdPK,
        this.complainInwardId,
        this.companyId,
        this.branchId,
        this.categoryId,
        this.customerId,
        this.docNo,
        this.complainNo,
        this.docDate,
        this.itemCode,
        this.itemName,
        this.alternateItemName,
        this.productCode,
        this.quantity,
        this.serialNo,
        this.unit,
        this.unitQuantity,
        this.complainType,
        this.priority,
        this.complainSource,
        this.remark,
        this.detailDescription,
        this.billingRequired,
        this.title,
        this.machineStatus,
        this.serviceCallType,
        this.referenceId,
        this.tableName,
        this.expectedScheduleDate,
        this.address,
        this.itemMasterId});

  Data.fromJson(Map<String, dynamic> json) {
    complainManagementIdPK = json['ComplainManagementIdPK'];
    complainManagementId = json['ComplainManagementId'];
    categoryID = json['CategoryID'];
    authorizationRequired = json['AuthorizationRequired'];
    complainInwardIdPK = json['ComplainInwardIdPK'];
    complainInwardId = json['ComplainInwardId'];
    companyId = json['companyId'];
    branchId = json['branchId'];
    categoryId = json['categoryId'];
    customerId = json['customerId'];
    docNo = json['docNo'];
    complainNo = json['complainNo'];
    docDate = json['docDate'];
    itemCode = json['itemCode'];
    itemName = json['itemName'];
    alternateItemName = json['alternateItemName'];
    productCode = json['productCode'];
    quantity = json['quantity'];
    serialNo = json['serialNo'];
    unit = json['unit'];
    unitQuantity = json['unitQuantity'];
    complainType = json['complainType'];
    priority = json['priority'];
    complainSource = json['complainSource'];
    remark = json['remark'];
    detailDescription = json['detailDescription'];
    billingRequired = json['billingRequired'];
    title = json['title'];
    machineStatus = json['machineStatus'];
    serviceCallType = json['serviceCallType'];
    referenceId = json['ReferenceId'];
    tableName = json['TableName'];
    expectedScheduleDate = json['ExpectedScheduleDate'];
    address = json['Address'];
    itemMasterId = json['ItemMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ComplainManagementIdPK'] = this.complainManagementIdPK;
    data['ComplainManagementId'] = this.complainManagementId;
    data['CategoryID'] = this.categoryID;
    data['AuthorizationRequired'] = this.authorizationRequired;
    data['ComplainInwardIdPK'] = this.complainInwardIdPK;
    data['ComplainInwardId'] = this.complainInwardId;
    data['companyId'] = this.companyId;
    data['branchId'] = this.branchId;
    data['categoryId'] = this.categoryId;
    data['customerId'] = this.customerId;
    data['docNo'] = this.docNo;
    data['complainNo'] = this.complainNo;
    data['docDate'] = this.docDate;
    data['itemCode'] = this.itemCode;
    data['itemName'] = this.itemName;
    data['alternateItemName'] = this.alternateItemName;
    data['productCode'] = this.productCode;
    data['quantity'] = this.quantity;
    data['serialNo'] = this.serialNo;
    data['unit'] = this.unit;
    data['unitQuantity'] = this.unitQuantity;
    data['complainType'] = this.complainType;
    data['priority'] = this.priority;
    data['complainSource'] = this.complainSource;
    data['remark'] = this.remark;
    data['detailDescription'] = this.detailDescription;
    data['billingRequired'] = this.billingRequired;
    data['title'] = this.title;
    data['machineStatus'] = this.machineStatus;
    data['serviceCallType'] = this.serviceCallType;
    data['ReferenceId'] = this.referenceId;
    data['TableName'] = this.tableName;
    data['ExpectedScheduleDate'] = this.expectedScheduleDate;
    data['Address'] = this.address;
    data['ItemMasterId'] = this.itemMasterId;
    return data;
  }
}

class Head {
  int? headMasterId;
  int? accountMasterId;

  Head({this.headMasterId, this.accountMasterId});

  Head.fromJson(Map<String, dynamic> json) {
    headMasterId = json['headMasterId'];
    accountMasterId = json['accountMasterId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['headMasterId'] = this.headMasterId;
    data['accountMasterId'] = this.accountMasterId;
    return data;
  }
}
