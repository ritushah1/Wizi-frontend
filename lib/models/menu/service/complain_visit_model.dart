class ComplainVisitDataModel {
  int? status;
  String? message;
  Pagination? pagination;
  List<Data>? data;

  ComplainVisitDataModel(
      {this.status, this.message, this.pagination, this.data});

  ComplainVisitDataModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    pagination = json['pagination'] != null
        ? new Pagination.fromJson(json['pagination'])
        : null;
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
    if (this.pagination != null) {
      data['pagination'] = this.pagination!.toJson();
    }
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Pagination {
  int? page;
  int? pageSize;
  int? totalRecords;
  int? totalPages;

  Pagination({this.page, this.pageSize, this.totalRecords, this.totalPages});

  Pagination.fromJson(Map<String, dynamic> json) {
    page = json['page'];
    pageSize = json['pageSize'];
    totalRecords = json['totalRecords'];
    totalPages = json['totalPages'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['page'] = this.page;
    data['pageSize'] = this.pageSize;
    data['totalRecords'] = this.totalRecords;
    data['totalPages'] = this.totalPages;
    return data;
  }
}

class Data {
  ComplainManagement? complainManagement;
  ComplainInward? complainInward;

  Data({this.complainManagement, this.complainInward});

  Data.fromJson(Map<String, dynamic> json) {
    complainManagement = json['ComplainManagement'] != null
        ? new ComplainManagement.fromJson(json['ComplainManagement'])
        : null;
    complainInward = json['ComplainInward'] != null
        ? new ComplainInward.fromJson(json['ComplainInward'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.complainManagement != null) {
      data['ComplainManagement'] = this.complainManagement!.toJson();
    }
    if (this.complainInward != null) {
      data['ComplainInward'] = this.complainInward!.toJson();
    }
    return data;
  }
}

class ComplainManagement {
  int? complainManagementidpk;
  int? complainManagementid;
  int? complainInwardIdPK;
  int? categoryID;
  int? docNo;
  String? docDate;
  int? authorizationRequired;
  int? employeeAccountMasterId;
  String? expectedScheduleDate;
  String? startDateTime;
  String? endDateTime;

  ComplainManagement(
      {this.complainManagementidpk,
        this.complainManagementid,
        this.complainInwardIdPK,
        this.categoryID,
        this.docNo,
        this.docDate,
        this.authorizationRequired,
        this.employeeAccountMasterId,
        this.expectedScheduleDate,
        this.startDateTime,
        this.endDateTime});

  ComplainManagement.fromJson(Map<String, dynamic> json) {
    complainManagementidpk = json['ComplainManagementidpk'];
    complainManagementid = json['ComplainManagementid'];
    complainInwardIdPK = json['ComplainInwardIdPK'];
    categoryID = json['CategoryID'];
    docNo = json['DocNo'];
    docDate = json['DocDate'];
    authorizationRequired = json['AuthorizationRequired'];
    employeeAccountMasterId = json['EmployeeAccountMasterId'];
    expectedScheduleDate = json['ExpectedScheduleDate'];
    startDateTime = json['StartDateTime'];
    endDateTime = json['EndDateTime'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ComplainManagementidpk'] = this.complainManagementidpk;
    data['ComplainManagementid'] = this.complainManagementid;
    data['ComplainInwardIdPK'] = this.complainInwardIdPK;
    data['CategoryID'] = this.categoryID;
    data['DocNo'] = this.docNo;
    data['DocDate'] = this.docDate;
    data['AuthorizationRequired'] = this.authorizationRequired;
    data['EmployeeAccountMasterId'] = this.employeeAccountMasterId;
    data['ExpectedScheduleDate'] = this.expectedScheduleDate;
    data['StartDateTime'] = this.startDateTime;
    data['EndDateTime'] = this.endDateTime;
    return data;
  }
}

class ComplainInward {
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
  dynamic quantity;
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

  ComplainInward(
      {this.complainInwardIdPK,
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

  ComplainInward.fromJson(Map<String, dynamic> json) {
    complainInwardIdPK = json['complainInwardIdPK'];
    complainInwardId = json['complainInwardId'];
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
    data['complainInwardIdPK'] = this.complainInwardIdPK;
    data['complainInwardId'] = this.complainInwardId;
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
